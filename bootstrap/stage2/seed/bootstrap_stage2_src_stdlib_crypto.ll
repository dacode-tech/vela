; ModuleID = 'bootstrap/stage2/src/stdlib/crypto.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"a\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"b\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"c\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"d\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"e\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"f\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"INNER\00" }>
@.vstr.19 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"OUTER\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

define internal i64 @_crypto_hex_nibble(i64 %0) !dbg !2 {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 8
  %val1 = load i64, ptr %val, align 8, !tbaa !5
  %eq = icmp eq i64 %val1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !9, !tbaa !5
  %eq3 = icmp eq i64 %val2, 1, !dbg !9
  %eq.i644 = zext i1 %eq3 to i64, !dbg !9
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !9
  br i1 %cond5, label %then6, label %else7, !dbg !9

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !10

else7:                                            ; preds = %merge
  br label %merge8, !dbg !10

merge8:                                           ; preds = %else7
  %val9 = load i64, ptr %val, align 8, !dbg !10, !tbaa !5
  %eq10 = icmp eq i64 %val9, 2, !dbg !10
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !10
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !10
  br i1 %cond12, label %then13, label %else14, !dbg !10

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !11

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !11

merge15:                                          ; preds = %else14
  %val16 = load i64, ptr %val, align 8, !dbg !11, !tbaa !5
  %eq17 = icmp eq i64 %val16, 3, !dbg !11
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !11
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !11
  br i1 %cond19, label %then20, label %else21, !dbg !11

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !12

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !12

merge22:                                          ; preds = %else21
  %val23 = load i64, ptr %val, align 8, !dbg !12, !tbaa !5
  %eq24 = icmp eq i64 %val23, 4, !dbg !12
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !12
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !12
  br i1 %cond26, label %then27, label %else28, !dbg !12

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !13

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !13

merge29:                                          ; preds = %else28
  %val30 = load i64, ptr %val, align 8, !dbg !13, !tbaa !5
  %eq31 = icmp eq i64 %val30, 5, !dbg !13
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !13
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !13
  br i1 %cond33, label %then34, label %else35, !dbg !13

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !14

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !14

merge36:                                          ; preds = %else35
  %val37 = load i64, ptr %val, align 8, !dbg !14, !tbaa !5
  %eq38 = icmp eq i64 %val37, 6, !dbg !14
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !14
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !14
  br i1 %cond40, label %then41, label %else42, !dbg !14

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !15

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !15

merge43:                                          ; preds = %else42
  %val44 = load i64, ptr %val, align 8, !dbg !15, !tbaa !5
  %eq45 = icmp eq i64 %val44, 7, !dbg !15
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !15
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !15
  br i1 %cond47, label %then48, label %else49, !dbg !15

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !16

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !16

merge50:                                          ; preds = %else49
  %val51 = load i64, ptr %val, align 8, !dbg !16, !tbaa !5
  %eq52 = icmp eq i64 %val51, 8, !dbg !16
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !16
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !16
  br i1 %cond54, label %then55, label %else56, !dbg !16

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !17

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !17

merge57:                                          ; preds = %else56
  %val58 = load i64, ptr %val, align 8, !dbg !17, !tbaa !5
  %eq59 = icmp eq i64 %val58, 9, !dbg !17
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !17
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !17
  br i1 %cond61, label %then62, label %else63, !dbg !17

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !18

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !18

merge64:                                          ; preds = %else63
  %val65 = load i64, ptr %val, align 8, !dbg !18, !tbaa !5
  %eq66 = icmp eq i64 %val65, 10, !dbg !18
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !18
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !18
  br i1 %cond68, label %then69, label %else70, !dbg !18

then69:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !19

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !19

merge71:                                          ; preds = %else70
  %val72 = load i64, ptr %val, align 8, !dbg !19, !tbaa !5
  %eq73 = icmp eq i64 %val72, 11, !dbg !19
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !19
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !19
  br i1 %cond75, label %then76, label %else77, !dbg !19

then76:                                           ; preds = %merge71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !20

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !20

merge78:                                          ; preds = %else77
  %val79 = load i64, ptr %val, align 8, !dbg !20, !tbaa !5
  %eq80 = icmp eq i64 %val79, 12, !dbg !20
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !20
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !20
  br i1 %cond82, label %then83, label %else84, !dbg !20

then83:                                           ; preds = %merge78
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !21

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !21

merge85:                                          ; preds = %else84
  %val86 = load i64, ptr %val, align 8, !dbg !21, !tbaa !5
  %eq87 = icmp eq i64 %val86, 13, !dbg !21
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !21
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !21
  br i1 %cond89, label %then90, label %else91, !dbg !21

then90:                                           ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !22

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !22

merge92:                                          ; preds = %else91
  %val93 = load i64, ptr %val, align 8, !dbg !22, !tbaa !5
  %eq94 = icmp eq i64 %val93, 14, !dbg !22
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !22
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !22
  br i1 %cond96, label %then97, label %else98, !dbg !22

then97:                                           ; preds = %merge92
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !23

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !23

merge99:                                          ; preds = %else98
  %val100 = load i64, ptr %val, align 8, !dbg !23, !tbaa !5
  %eq101 = icmp eq i64 %val100, 15, !dbg !23
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !23
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !23
  br i1 %cond103, label %then104, label %else105, !dbg !23

then104:                                          ; preds = %merge99
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !24

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !24

merge106:                                         ; preds = %else105
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !25
}

define internal i64 @_crypto_hex_val(i64 %0) !dbg !26 {
entry:
  %b = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %b, align 8, !dbg !25
  %b1 = load i64, ptr %b, align 8, !dbg !25, !tbaa !5
  %ge = icmp sge i64 %b1, 48, !dbg !25
  %ge.i64 = zext i1 %ge to i64, !dbg !25
  %cond = trunc i64 %ge.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !25, !tbaa !5
  %le = icmp sle i64 %b2, 57, !dbg !25
  %le.i64 = zext i1 %le to i64, !dbg !25
  %cond3 = trunc i64 %le.i64 to i1, !dbg !25
  br i1 %cond3, label %then4, label %else5, !dbg !25

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !27
  %b8 = load i64, ptr %b, align 8, !dbg !27, !tbaa !5
  %ge9 = icmp sge i64 %b8, 97, !dbg !27
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !27
  %cond11 = trunc i64 %ge.i6410 to i1, !dbg !27
  br i1 %cond11, label %then12, label %else13, !dbg !27

then4:                                            ; preds = %then
  %b7 = load i64, ptr %b, align 8, !dbg !27, !tbaa !5
  %sub = sub i64 %b7, 48, !dbg !27
  ret i64 %sub, !dbg !27

else5:                                            ; preds = %then
  br label %merge6, !dbg !27

merge6:                                           ; preds = %else5
  br label %merge, !dbg !27

then12:                                           ; preds = %merge
  %b15 = load i64, ptr %b, align 8, !dbg !27, !tbaa !5
  %le16 = icmp sle i64 %b15, 102, !dbg !27
  %le.i6417 = zext i1 %le16 to i64, !dbg !27
  %cond18 = trunc i64 %le.i6417 to i1, !dbg !27
  br i1 %cond18, label %then19, label %else20, !dbg !27

else13:                                           ; preds = %merge
  br label %merge14, !dbg !28

merge14:                                          ; preds = %else13, %merge21
  %ifval24 = phi i64 [ 0, %merge21 ], [ 0, %else13 ], !dbg !28
  %b25 = load i64, ptr %b, align 8, !dbg !28, !tbaa !5
  %ge26 = icmp sge i64 %b25, 65, !dbg !28
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !28
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !28
  br i1 %cond28, label %then29, label %else30, !dbg !28

then19:                                           ; preds = %then12
  %b22 = load i64, ptr %b, align 8, !dbg !28, !tbaa !5
  %sub23 = sub i64 %b22, 97, !dbg !28
  %add = add i64 %sub23, 10, !dbg !28
  ret i64 %add, !dbg !28

else20:                                           ; preds = %then12
  br label %merge21, !dbg !28

merge21:                                          ; preds = %else20
  br label %merge14, !dbg !28

then29:                                           ; preds = %merge14
  %b32 = load i64, ptr %b, align 8, !dbg !28, !tbaa !5
  %le33 = icmp sle i64 %b32, 70, !dbg !28
  %le.i6434 = zext i1 %le33 to i64, !dbg !28
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !28
  br i1 %cond35, label %then36, label %else37, !dbg !28

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !29

merge31:                                          ; preds = %else30, %merge38
  %ifval42 = phi i64 [ 0, %merge38 ], [ 0, %else30 ], !dbg !29
  ret i64 -1, !dbg !30

then36:                                           ; preds = %then29
  %b39 = load i64, ptr %b, align 8, !dbg !29, !tbaa !5
  %sub40 = sub i64 %b39, 65, !dbg !29
  %add41 = add i64 %sub40, 10, !dbg !29
  ret i64 %add41, !dbg !29

else37:                                           ; preds = %then29
  br label %merge38, !dbg !29

merge38:                                          ; preds = %else37
  br label %merge31, !dbg !29
}

define internal i64 @_crypto_fnv1a(i64 %0, i64 %1) !dbg !31 {
entry:
  %data = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %data, align 8, !dbg !30
  %seed = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %seed, align 8, !dbg !30
  %h = alloca i64, align 8, !dbg !36
  store i64 -3750763034362895579, ptr %h, align 8, !dbg !36, !tbaa !5
    #dbg_declare(ptr %h, !33, !DIExpression(), !37)
  %h1 = load i64, ptr %h, align 8, !dbg !38, !tbaa !5
  %seed2 = load i64, ptr %seed, align 8, !dbg !38, !tbaa !5
  %xor = xor i64 %h1, %seed2, !dbg !38
  store i64 %xor, ptr %h, align 8, !dbg !38, !tbaa !5
  %data3 = load i64, ptr %data, align 8, !dbg !39, !tbaa !5
  %call = call i64 @len(i64 %data3), !dbg !39
  %i = alloca i64, align 8, !dbg !39
  store i64 0, ptr %i, align 8, !dbg !39
  br label %for.cond, !dbg !39

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !39
  %cmp = icmp slt i64 %i4, %call, !dbg !39
  br i1 %cmp, label %for.body, label %for.end, !dbg !39

for.body:                                         ; preds = %for.cond
  %data5 = load i64, ptr %data, align 8, !dbg !40, !tbaa !5
  %i6 = load i64, ptr %i, align 8, !dbg !40, !tbaa !5
  %chr = call i64 @byte_at(i64 %data5, i64 %i6), !dbg !40
  %b = alloca i64, align 8, !dbg !40
  store i64 %chr, ptr %b, align 8, !dbg !40
    #dbg_declare(ptr %b, !35, !DIExpression(), !41)
  %h7 = load i64, ptr %h, align 8, !dbg !42, !tbaa !5
  %xor8 = xor i64 %h7, %chr, !dbg !42
  store i64 %xor8, ptr %h, align 8, !dbg !42, !tbaa !5
  %h9 = load i64, ptr %h, align 8, !dbg !43, !tbaa !5
  %mul = mul i64 %h9, 1099511628211, !dbg !43
  store i64 %mul, ptr %h, align 8, !dbg !43, !tbaa !5
  br label %for.inc, !dbg !43

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !43
  %i.next = add i64 %i.cur, 1, !dbg !43
  store i64 %i.next, ptr %i, align 8, !dbg !43
  br label %for.cond, !dbg !43

for.end:                                          ; preds = %for.cond
  %h10 = load i64, ptr %h, align 8, !dbg !43, !tbaa !5
  %lt = icmp slt i64 %h10, 0, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %for.end
  %h11 = load i64, ptr %h, align 8, !dbg !44, !tbaa !5
  %sub = sub i64 0, %h11, !dbg !44
  store i64 %sub, ptr %h, align 8, !dbg !44, !tbaa !5
  br label %merge, !dbg !44

else:                                             ; preds = %for.end
  br label %merge, !dbg !44

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !44
  %h12 = load i64, ptr %h, align 8, !dbg !45, !tbaa !5
  ret i64 %h12, !dbg !45
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @_crypto_i64_to_hex(i64 %0) !dbg !46 {
entry:
  %value = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %value, align 8, !dbg !45
  %v = alloca i64, align 8, !dbg !54
  %value1 = load i64, ptr %value, align 8, !dbg !54, !tbaa !5
  store i64 %value1, ptr %v, align 8, !dbg !54, !tbaa !5
    #dbg_declare(ptr %v, !48, !DIExpression(), !55)
  %v2 = load i64, ptr %v, align 8, !dbg !54, !tbaa !5
  %lt = icmp slt i64 %v2, 0, !dbg !54
  %lt.i64 = zext i1 %lt to i64, !dbg !54
  %cond = trunc i64 %lt.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  %v3 = load i64, ptr %v, align 8, !dbg !56, !tbaa !5
  %sub = sub i64 0, %v3, !dbg !56
  store i64 %sub, ptr %v, align 8, !dbg !56, !tbaa !5
  br label %merge, !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !56
  %result = alloca i64, align 8, !dbg !57
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !57, !tbaa !5
    #dbg_declare(ptr %result, !49, !DIExpression(), !58)
  %divisor = alloca i64, align 8, !dbg !59
  store i64 1152921504606846976, ptr %divisor, align 8, !dbg !59, !tbaa !5
    #dbg_declare(ptr %divisor, !50, !DIExpression(), !60)
  %i = alloca i64, align 8, !dbg !61
  store i64 0, ptr %i, align 8, !dbg !61
  br label %for.cond, !dbg !61

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !61
  %cmp = icmp slt i64 %i4, 16, !dbg !61
  br i1 %cmp, label %for.body, label %for.end, !dbg !61

for.body:                                         ; preds = %for.cond
  %v5 = load i64, ptr %v, align 8, !dbg !62, !tbaa !5
  %divisor6 = load i64, ptr %divisor, align 8, !dbg !62, !tbaa !5
  %div = sdiv i64 %v5, %divisor6, !dbg !62
  %digit = alloca i64, align 8, !dbg !62
  store i64 %div, ptr %digit, align 8, !dbg !62
    #dbg_declare(ptr %digit, !51, !DIExpression(), !63)
  %rem = srem i64 %div, 16, !dbg !64
  %nibble = alloca i64, align 8, !dbg !64
  store i64 %rem, ptr %nibble, align 8, !dbg !64
    #dbg_declare(ptr %nibble, !52, !DIExpression(), !65)
  %call = call i64 @_crypto_hex_nibble(i64 %rem), !dbg !66
  %ch = alloca i64, align 8, !dbg !66
  store i64 %call, ptr %ch, align 8, !dbg !66
    #dbg_declare(ptr %ch, !53, !DIExpression(), !67)
  %result7 = load i64, ptr %result, align 8, !dbg !68, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %result7, i64 %call), !dbg !68
  store i64 %concat, ptr %result, align 8, !dbg !68, !tbaa !5
  %v8 = load i64, ptr %v, align 8, !dbg !69, !tbaa !5
  %divisor9 = load i64, ptr %divisor, align 8, !dbg !69, !tbaa !5
  %rem10 = srem i64 %v8, %divisor9, !dbg !69
  store i64 %rem10, ptr %v, align 8, !dbg !69, !tbaa !5
  %divisor11 = load i64, ptr %divisor, align 8, !dbg !69, !tbaa !5
  %gt = icmp sgt i64 %divisor11, 1, !dbg !69
  %gt.i64 = zext i1 %gt to i64, !dbg !69
  %cond12 = trunc i64 %gt.i64 to i1, !dbg !69
  br i1 %cond12, label %then13, label %else14, !dbg !69

for.inc:                                          ; preds = %merge15
  %i.cur = load i64, ptr %i, align 8, !dbg !70
  %i.next = add i64 %i.cur, 1, !dbg !70
  store i64 %i.next, ptr %i, align 8, !dbg !70
  br label %for.cond, !dbg !70

for.end:                                          ; preds = %for.cond
  %result19 = load i64, ptr %result, align 8, !dbg !71, !tbaa !5
  ret i64 %result19, !dbg !71

then13:                                           ; preds = %for.body
  %divisor16 = load i64, ptr %divisor, align 8, !dbg !70, !tbaa !5
  %div17 = sdiv i64 %divisor16, 16, !dbg !70
  store i64 %div17, ptr %divisor, align 8, !dbg !70, !tbaa !5
  br label %merge15, !dbg !70

else14:                                           ; preds = %for.body
  br label %merge15, !dbg !70

merge15:                                          ; preds = %else14, %then13
  %ifval18 = phi i64 [ %div17, %then13 ], [ 0, %else14 ], !dbg !70
  br label %for.inc, !dbg !70
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @crypto_hash256(i64 %0) !dbg !72 {
entry:
  %data = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %data, align 8, !dbg !71
  %data1 = load i64, ptr %data, align 8, !dbg !82, !tbaa !5
  %call = call i64 @_crypto_fnv1a(i64 %data1, i64 0), !dbg !82
  %h0 = alloca i64, align 8, !dbg !82
  store i64 %call, ptr %h0, align 8, !dbg !82
    #dbg_declare(ptr %h0, !74, !DIExpression(), !83)
  %data2 = load i64, ptr %data, align 8, !dbg !84, !tbaa !5
  %call3 = call i64 @_crypto_fnv1a(i64 %data2, i64 2654435761), !dbg !84
  %h1 = alloca i64, align 8, !dbg !84
  store i64 %call3, ptr %h1, align 8, !dbg !84
    #dbg_declare(ptr %h1, !75, !DIExpression(), !85)
  %data4 = load i64, ptr %data, align 8, !dbg !86, !tbaa !5
  %call5 = call i64 @_crypto_fnv1a(i64 %data4, i64 40503), !dbg !86
  %h2 = alloca i64, align 8, !dbg !86
  store i64 %call5, ptr %h2, align 8, !dbg !86
    #dbg_declare(ptr %h2, !76, !DIExpression(), !87)
  %data6 = load i64, ptr %data, align 8, !dbg !88, !tbaa !5
  %call7 = call i64 @_crypto_fnv1a(i64 %data6, i64 3266489917), !dbg !88
  %h3 = alloca i64, align 8, !dbg !88
  store i64 %call7, ptr %h3, align 8, !dbg !88
    #dbg_declare(ptr %h3, !77, !DIExpression(), !89)
  %call8 = call i64 @_crypto_i64_to_hex(i64 %call), !dbg !90
  %s0 = alloca i64, align 8, !dbg !90
  store i64 %call8, ptr %s0, align 8, !dbg !90
    #dbg_declare(ptr %s0, !78, !DIExpression(), !91)
  %call9 = call i64 @_crypto_i64_to_hex(i64 %call3), !dbg !92
  %s1 = alloca i64, align 8, !dbg !92
  store i64 %call9, ptr %s1, align 8, !dbg !92
    #dbg_declare(ptr %s1, !79, !DIExpression(), !93)
  %call10 = call i64 @_crypto_i64_to_hex(i64 %call5), !dbg !94
  %s2 = alloca i64, align 8, !dbg !94
  store i64 %call10, ptr %s2, align 8, !dbg !94
    #dbg_declare(ptr %s2, !80, !DIExpression(), !95)
  %call11 = call i64 @_crypto_i64_to_hex(i64 %call7), !dbg !96
  %s3 = alloca i64, align 8, !dbg !96
  store i64 %call11, ptr %s3, align 8, !dbg !96
    #dbg_declare(ptr %s3, !81, !DIExpression(), !97)
  %concat = call i64 @__vela_string_concat(i64 %call8, i64 %call9), !dbg !98
  %concat12 = call i64 @__vela_string_concat(i64 %concat, i64 %call10), !dbg !98
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 %call11), !dbg !98
  ret i64 %concat13, !dbg !98
}

define i64 @crypto_hash_mac(i64 %0, i64 %1) !dbg !99 {
entry:
  %key = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %key, align 8, !dbg !98
  %message = alloca i64, align 8, !dbg !98
  store i64 %1, ptr %message, align 8, !dbg !98
  %key1 = load i64, ptr %key, align 8, !dbg !104, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %key1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !104
  %message2 = load i64, ptr %message, align 8, !dbg !104, !tbaa !5
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %message2), !dbg !104
  %inner_in = alloca i64, align 8, !dbg !104
  store i64 %concat3, ptr %inner_in, align 8, !dbg !104
    #dbg_declare(ptr %inner_in, !101, !DIExpression(), !105)
  %call = call i64 @crypto_hash256(i64 %concat3), !dbg !106
  %inner_hash = alloca i64, align 8, !dbg !106
  store i64 %call, ptr %inner_hash, align 8, !dbg !106
    #dbg_declare(ptr %inner_hash, !102, !DIExpression(), !107)
  %key4 = load i64, ptr %key, align 8, !dbg !108, !tbaa !5
  %concat5 = call i64 @__vela_string_concat(i64 %key4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !108
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 %call), !dbg !108
  %outer_in = alloca i64, align 8, !dbg !108
  store i64 %concat6, ptr %outer_in, align 8, !dbg !108
    #dbg_declare(ptr %outer_in, !103, !DIExpression(), !109)
  %call7 = call i64 @crypto_hash256(i64 %concat6), !dbg !110
  ret i64 %call7, !dbg !110
}

define i64 @crypto_checksum(i64 %0) !dbg !111 {
entry:
  %data = alloca i64, align 8, !dbg !110
  store i64 %0, ptr %data, align 8, !dbg !110
  %sum = alloca i64, align 8, !dbg !114
  store i64 0, ptr %sum, align 8, !dbg !114, !tbaa !5
    #dbg_declare(ptr %sum, !113, !DIExpression(), !115)
  %data1 = load i64, ptr %data, align 8, !dbg !116, !tbaa !5
  %call = call i64 @len(i64 %data1), !dbg !116
  %i = alloca i64, align 8, !dbg !116
  store i64 0, ptr %i, align 8, !dbg !116
  br label %for.cond, !dbg !116

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !116
  %cmp = icmp slt i64 %i2, %call, !dbg !116
  br i1 %cmp, label %for.body, label %for.end, !dbg !116

for.body:                                         ; preds = %for.cond
  %sum3 = load i64, ptr %sum, align 8, !dbg !117, !tbaa !5
  %data4 = load i64, ptr %data, align 8, !dbg !117, !tbaa !5
  %i5 = load i64, ptr %i, align 8, !dbg !117, !tbaa !5
  %chr = call i64 @byte_at(i64 %data4, i64 %i5), !dbg !117
  %add = add i64 %sum3, %chr, !dbg !117
  store i64 %add, ptr %sum, align 8, !dbg !117, !tbaa !5
  br label %for.inc, !dbg !117

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !117
  %i.next = add i64 %i.cur, 1, !dbg !117
  store i64 %i.next, ptr %i, align 8, !dbg !117
  br label %for.cond, !dbg !117

for.end:                                          ; preds = %for.cond
  %sum6 = load i64, ptr %sum, align 8, !dbg !118, !tbaa !5
  ret i64 %sum6, !dbg !118
}

define i64 @crypto_verify_checksum(i64 %0, i64 %1) !dbg !119 {
entry:
  %data = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %data, align 8, !dbg !118
  %expected = alloca i64, align 8, !dbg !118
  store i64 %1, ptr %expected, align 8, !dbg !118
  %data1 = load i64, ptr %data, align 8, !dbg !122, !tbaa !5
  %call = call i64 @crypto_checksum(i64 %data1), !dbg !122
  %actual = alloca i64, align 8, !dbg !122
  store i64 %call, ptr %actual, align 8, !dbg !122
    #dbg_declare(ptr %actual, !121, !DIExpression(), !123)
  %expected2 = load i64, ptr %expected, align 8, !dbg !122, !tbaa !5
  %eq = icmp eq i64 %call, %expected2, !dbg !122
  %eq.i64 = zext i1 %eq to i64, !dbg !122
  %cond = trunc i64 %eq.i64 to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

then:                                             ; preds = %entry
  ret i64 1, !dbg !124

else:                                             ; preds = %entry
  br label %merge, !dbg !124

merge:                                            ; preds = %else
  ret i64 0, !dbg !125
}

define i64 @crypto_hash_combine(i64 %0, i64 %1) !dbg !126 {
entry:
  %h1 = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %h1, align 8, !dbg !125
  %h2 = alloca i64, align 8, !dbg !125
  store i64 %1, ptr %h2, align 8, !dbg !125
  %result = alloca i64, align 8, !dbg !129
  %h11 = load i64, ptr %h1, align 8, !dbg !129, !tbaa !5
  %mul = mul i64 %h11, 1099511628211, !dbg !129
  store i64 %mul, ptr %result, align 8, !dbg !129, !tbaa !5
    #dbg_declare(ptr %result, !128, !DIExpression(), !130)
  %result2 = load i64, ptr %result, align 8, !dbg !131, !tbaa !5
  %h23 = load i64, ptr %h2, align 8, !dbg !131, !tbaa !5
  %xor = xor i64 %result2, %h23, !dbg !131
  store i64 %xor, ptr %result, align 8, !dbg !131, !tbaa !5
  %result4 = load i64, ptr %result, align 8, !dbg !131, !tbaa !5
  %lt = icmp slt i64 %result4, 0, !dbg !131
  %lt.i64 = zext i1 %lt to i64, !dbg !131
  %cond = trunc i64 %lt.i64 to i1, !dbg !131
  br i1 %cond, label %then, label %else, !dbg !131

then:                                             ; preds = %entry
  %result5 = load i64, ptr %result, align 8, !dbg !132, !tbaa !5
  %sub = sub i64 0, %result5, !dbg !132
  store i64 %sub, ptr %result, align 8, !dbg !132, !tbaa !5
  br label %merge, !dbg !132

else:                                             ; preds = %entry
  br label %merge, !dbg !132

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !132
  %result6 = load i64, ptr %result, align 8, !dbg !133, !tbaa !5
  ret i64 %result6, !dbg !133
}

define i64 @crypto_constant_time_eq(i64 %0, i64 %1) !dbg !134 {
entry:
  %a = alloca i64, align 8, !dbg !133
  store i64 %0, ptr %a, align 8, !dbg !133
  %b = alloca i64, align 8, !dbg !133
  store i64 %1, ptr %b, align 8, !dbg !133
  %diff = alloca i64, align 8, !dbg !143
  store i64 0, ptr %diff, align 8, !dbg !143, !tbaa !5
    #dbg_declare(ptr %diff, !136, !DIExpression(), !144)
  %a1 = load i64, ptr %a, align 8, !dbg !145, !tbaa !5
  %call = call i64 @len(i64 %a1), !dbg !145
  %alen = alloca i64, align 8, !dbg !145
  store i64 %call, ptr %alen, align 8, !dbg !145
    #dbg_declare(ptr %alen, !137, !DIExpression(), !146)
  %b2 = load i64, ptr %b, align 8, !dbg !147, !tbaa !5
  %call3 = call i64 @len(i64 %b2), !dbg !147
  %blen = alloca i64, align 8, !dbg !147
  store i64 %call3, ptr %blen, align 8, !dbg !147
    #dbg_declare(ptr %blen, !138, !DIExpression(), !148)
  %ne = icmp ne i64 %call, %call3, !dbg !147
  %ne.i64 = zext i1 %ne to i64, !dbg !147
  %cond = trunc i64 %ne.i64 to i1, !dbg !147
  br i1 %cond, label %then, label %else, !dbg !147

then:                                             ; preds = %entry
  store i64 1, ptr %diff, align 8, !dbg !149, !tbaa !5
  br label %merge, !dbg !149

else:                                             ; preds = %entry
  br label %merge, !dbg !149

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !149
  %cmp_len = alloca i64, align 8, !dbg !150
  store i64 %call, ptr %cmp_len, align 8, !dbg !150, !tbaa !5
    #dbg_declare(ptr %cmp_len, !139, !DIExpression(), !151)
  %cmp_len4 = load i64, ptr %cmp_len, align 8, !dbg !150, !tbaa !5
  %lt = icmp slt i64 %call3, %cmp_len4, !dbg !150
  %lt.i64 = zext i1 %lt to i64, !dbg !150
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !150
  br i1 %cond5, label %then6, label %else7, !dbg !150

then6:                                            ; preds = %merge
  store i64 %call3, ptr %cmp_len, align 8, !dbg !152, !tbaa !5
  br label %merge8, !dbg !152

else7:                                            ; preds = %merge
  br label %merge8, !dbg !152

merge8:                                           ; preds = %else7, %then6
  %ifval9 = phi i64 [ %call3, %then6 ], [ 0, %else7 ], !dbg !152
  %cmp_len10 = load i64, ptr %cmp_len, align 8, !dbg !153, !tbaa !5
  %i = alloca i64, align 8, !dbg !153
  store i64 0, ptr %i, align 8, !dbg !153
  br label %for.cond, !dbg !153

for.cond:                                         ; preds = %for.inc, %merge8
  %i11 = load i64, ptr %i, align 8, !dbg !153
  %cmp = icmp slt i64 %i11, %cmp_len10, !dbg !153
  br i1 %cmp, label %for.body, label %for.end, !dbg !153

for.body:                                         ; preds = %for.cond
  %a12 = load i64, ptr %a, align 8, !dbg !154, !tbaa !5
  %i13 = load i64, ptr %i, align 8, !dbg !154, !tbaa !5
  %chr = call i64 @byte_at(i64 %a12, i64 %i13), !dbg !154
  %ab = alloca i64, align 8, !dbg !154
  store i64 %chr, ptr %ab, align 8, !dbg !154
    #dbg_declare(ptr %ab, !140, !DIExpression(), !155)
  %b14 = load i64, ptr %b, align 8, !dbg !156, !tbaa !5
  %i15 = load i64, ptr %i, align 8, !dbg !156, !tbaa !5
  %chr16 = call i64 @byte_at(i64 %b14, i64 %i15), !dbg !156
  %bb = alloca i64, align 8, !dbg !156
  store i64 %chr16, ptr %bb, align 8, !dbg !156
    #dbg_declare(ptr %bb, !141, !DIExpression(), !157)
  %xor = xor i64 %chr, %chr16, !dbg !158
  %xor_val = alloca i64, align 8, !dbg !158
  store i64 %xor, ptr %xor_val, align 8, !dbg !158
    #dbg_declare(ptr %xor_val, !142, !DIExpression(), !159)
  %diff17 = load i64, ptr %diff, align 8, !dbg !160, !tbaa !5
  %or = or i64 %diff17, %xor, !dbg !160
  store i64 %or, ptr %diff, align 8, !dbg !160, !tbaa !5
  br label %for.inc, !dbg !160

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !160
  %i.next = add i64 %i.cur, 1, !dbg !160
  store i64 %i.next, ptr %i, align 8, !dbg !160
  br label %for.cond, !dbg !160

for.end:                                          ; preds = %for.cond
  %diff18 = load i64, ptr %diff, align 8, !dbg !160, !tbaa !5
  %eq = icmp eq i64 %diff18, 0, !dbg !160
  %eq.i64 = zext i1 %eq to i64, !dbg !160
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !160
  br i1 %cond19, label %then20, label %else21, !dbg !160

then20:                                           ; preds = %for.end
  ret i64 1, !dbg !161

else21:                                           ; preds = %for.end
  br label %merge22, !dbg !161

merge22:                                          ; preds = %else21
  ret i64 0, !dbg !162
}

define i64 @crypto_constant_time_select(i64 %0, i64 %1, i64 %2) !dbg !163 {
entry:
  %cond = alloca i64, align 8, !dbg !162
  store i64 %0, ptr %cond, align 8, !dbg !162
  %a = alloca i64, align 8, !dbg !162
  store i64 %1, ptr %a, align 8, !dbg !162
  %b = alloca i64, align 8, !dbg !162
  store i64 %2, ptr %b, align 8, !dbg !162
  %cond1 = load i64, ptr %cond, align 8, !dbg !164, !tbaa !5
  %a2 = load i64, ptr %a, align 8, !dbg !164, !tbaa !5
  %mul = mul i64 %cond1, %a2, !dbg !164
  %cond3 = load i64, ptr %cond, align 8, !dbg !164, !tbaa !5
  %sub = sub i64 1, %cond3, !dbg !164
  %b4 = load i64, ptr %b, align 8, !dbg !164, !tbaa !5
  %mul5 = mul i64 %sub, %b4, !dbg !164
  %add = add i64 %mul, %mul5, !dbg !164
  ret i64 %add, !dbg !164
}

define i64 @crypto_hex_encode(i64 %0) !dbg !165 {
entry:
  %value = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %value, align 8, !dbg !164
  %value1 = load i64, ptr %value, align 8, !dbg !166, !tbaa !5
  %call = call i64 @_crypto_i64_to_hex(i64 %value1), !dbg !166
  ret i64 %call, !dbg !166
}

define i64 @crypto_hex_decode(i64 %0) !dbg !167 {
entry:
  %hex = alloca i64, align 8, !dbg !166
  store i64 %0, ptr %hex, align 8, !dbg !166
  %result = alloca i64, align 8, !dbg !172
  store i64 0, ptr %result, align 8, !dbg !172, !tbaa !5
    #dbg_declare(ptr %result, !169, !DIExpression(), !173)
  %hex1 = load i64, ptr %hex, align 8, !dbg !174, !tbaa !5
  %call = call i64 @len(i64 %hex1), !dbg !174
  %i = alloca i64, align 8, !dbg !174
  store i64 0, ptr %i, align 8, !dbg !174
  br label %for.cond, !dbg !174

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !174
  %cmp = icmp slt i64 %i2, %call, !dbg !174
  br i1 %cmp, label %for.body, label %for.end, !dbg !174

for.body:                                         ; preds = %for.cond
  %hex3 = load i64, ptr %hex, align 8, !dbg !175, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !175, !tbaa !5
  %chr = call i64 @byte_at(i64 %hex3, i64 %i4), !dbg !175
  %b = alloca i64, align 8, !dbg !175
  store i64 %chr, ptr %b, align 8, !dbg !175
    #dbg_declare(ptr %b, !170, !DIExpression(), !176)
  %call5 = call i64 @_crypto_hex_val(i64 %chr), !dbg !177
  %nibble = alloca i64, align 8, !dbg !177
  store i64 %call5, ptr %nibble, align 8, !dbg !177
    #dbg_declare(ptr %nibble, !171, !DIExpression(), !178)
  %ge = icmp sge i64 %call5, 0, !dbg !177
  %ge.i64 = zext i1 %ge to i64, !dbg !177
  %cond = trunc i64 %ge.i64 to i1, !dbg !177
  br i1 %cond, label %then, label %else, !dbg !177

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !179
  %i.next = add i64 %i.cur, 1, !dbg !179
  store i64 %i.next, ptr %i, align 8, !dbg !179
  br label %for.cond, !dbg !179

for.end:                                          ; preds = %for.cond
  %result7 = load i64, ptr %result, align 8, !dbg !180, !tbaa !5
  ret i64 %result7, !dbg !180

then:                                             ; preds = %for.body
  %result6 = load i64, ptr %result, align 8, !dbg !179, !tbaa !5
  %mul = mul i64 %result6, 16, !dbg !179
  %add = add i64 %mul, %call5, !dbg !179
  store i64 %add, ptr %result, align 8, !dbg !179, !tbaa !5
  br label %merge, !dbg !179

else:                                             ; preds = %for.body
  br label %merge, !dbg !179

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !179
  br label %for.inc, !dbg !179
}

define i64 @crypto_xor_bytes(i64 %0, i64 %1) !dbg !181 {
entry:
  %a = alloca i64, align 8, !dbg !180
  store i64 %0, ptr %a, align 8, !dbg !180
  %b = alloca i64, align 8, !dbg !180
  store i64 %1, ptr %b, align 8, !dbg !180
  %result = alloca i64, align 8, !dbg !189
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !189, !tbaa !5
    #dbg_declare(ptr %result, !183, !DIExpression(), !190)
  %cmp_len = alloca i64, align 8, !dbg !191
  %a1 = load i64, ptr %a, align 8, !dbg !191, !tbaa !5
  %call = call i64 @len(i64 %a1), !dbg !191
  store i64 %call, ptr %cmp_len, align 8, !dbg !191, !tbaa !5
    #dbg_declare(ptr %cmp_len, !184, !DIExpression(), !192)
  %b2 = load i64, ptr %b, align 8, !dbg !191, !tbaa !5
  %call3 = call i64 @len(i64 %b2), !dbg !191
  %cmp_len4 = load i64, ptr %cmp_len, align 8, !dbg !191, !tbaa !5
  %lt = icmp slt i64 %call3, %cmp_len4, !dbg !191
  %lt.i64 = zext i1 %lt to i64, !dbg !191
  %cond = trunc i64 %lt.i64 to i1, !dbg !191
  br i1 %cond, label %then, label %else, !dbg !191

then:                                             ; preds = %entry
  %b5 = load i64, ptr %b, align 8, !dbg !193, !tbaa !5
  %call6 = call i64 @len(i64 %b5), !dbg !193
  store i64 %call6, ptr %cmp_len, align 8, !dbg !193, !tbaa !5
  br label %merge, !dbg !193

else:                                             ; preds = %entry
  br label %merge, !dbg !193

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !193
  %cmp_len7 = load i64, ptr %cmp_len, align 8, !dbg !194, !tbaa !5
  %i = alloca i64, align 8, !dbg !194
  store i64 0, ptr %i, align 8, !dbg !194
  br label %for.cond, !dbg !194

for.cond:                                         ; preds = %for.inc, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !194
  %cmp = icmp slt i64 %i8, %cmp_len7, !dbg !194
  br i1 %cmp, label %for.body, label %for.end, !dbg !194

for.body:                                         ; preds = %for.cond
  %a9 = load i64, ptr %a, align 8, !dbg !195, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !195, !tbaa !5
  %chr = call i64 @byte_at(i64 %a9, i64 %i10), !dbg !195
  %call11 = call i64 @_crypto_hex_val(i64 %chr), !dbg !195
  %av = alloca i64, align 8, !dbg !195
  store i64 %call11, ptr %av, align 8, !dbg !195
    #dbg_declare(ptr %av, !185, !DIExpression(), !196)
  %b12 = load i64, ptr %b, align 8, !dbg !197, !tbaa !5
  %i13 = load i64, ptr %i, align 8, !dbg !197, !tbaa !5
  %chr14 = call i64 @byte_at(i64 %b12, i64 %i13), !dbg !197
  %call15 = call i64 @_crypto_hex_val(i64 %chr14), !dbg !197
  %bv = alloca i64, align 8, !dbg !197
  store i64 %call15, ptr %bv, align 8, !dbg !197
    #dbg_declare(ptr %bv, !186, !DIExpression(), !198)
  %ge = icmp sge i64 %call11, 0, !dbg !197
  %ge.i64 = zext i1 %ge to i64, !dbg !197
  %cond16 = trunc i64 %ge.i64 to i1, !dbg !197
  br i1 %cond16, label %then17, label %else18, !dbg !197

for.inc:                                          ; preds = %merge19
  %i.cur = load i64, ptr %i, align 8, !dbg !199
  %i.next = add i64 %i.cur, 1, !dbg !199
  store i64 %i.next, ptr %i, align 8, !dbg !199
  br label %for.cond, !dbg !199

for.end:                                          ; preds = %for.cond
  %result30 = load i64, ptr %result, align 8, !dbg !200, !tbaa !5
  ret i64 %result30, !dbg !200

then17:                                           ; preds = %for.body
  %ge20 = icmp sge i64 %call15, 0, !dbg !197
  %ge.i6421 = zext i1 %ge20 to i64, !dbg !197
  %cond22 = trunc i64 %ge.i6421 to i1, !dbg !197
  br i1 %cond22, label %then23, label %else24, !dbg !197

else18:                                           ; preds = %for.body
  br label %merge19, !dbg !199

merge19:                                          ; preds = %else18, %merge25
  %ifval29 = phi i64 [ %ifval28, %merge25 ], [ 0, %else18 ], !dbg !199
  br label %for.inc, !dbg !199

then23:                                           ; preds = %then17
  %xor = xor i64 %call11, %call15, !dbg !201
  %xor_val = alloca i64, align 8, !dbg !201
  store i64 %xor, ptr %xor_val, align 8, !dbg !201
    #dbg_declare(ptr %xor_val, !187, !DIExpression(), !202)
  %rem = srem i64 %xor, 16, !dbg !203
  %call26 = call i64 @_crypto_hex_nibble(i64 %rem), !dbg !203
  %ch = alloca i64, align 8, !dbg !203
  store i64 %call26, ptr %ch, align 8, !dbg !203
    #dbg_declare(ptr %ch, !188, !DIExpression(), !204)
  %result27 = load i64, ptr %result, align 8, !dbg !199, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %result27, i64 %call26), !dbg !199
  store i64 %concat, ptr %result, align 8, !dbg !199, !tbaa !5
  br label %merge25, !dbg !199

else24:                                           ; preds = %then17
  br label %merge25, !dbg !199

merge25:                                          ; preds = %else24, %then23
  %ifval28 = phi i64 [ %concat, %then23 ], [ 0, %else24 ], !dbg !199
  br label %merge19, !dbg !199
}

define i64 @crypto_random_seed(i64 %0) !dbg !205 {
entry:
  %input = alloca i64, align 8, !dbg !200
  store i64 %0, ptr %input, align 8, !dbg !200
  %seed = alloca i64, align 8, !dbg !208
  %input1 = load i64, ptr %input, align 8, !dbg !208, !tbaa !5
  %mul = mul i64 %input1, 2654435761, !dbg !208
  store i64 %mul, ptr %seed, align 8, !dbg !208, !tbaa !5
    #dbg_declare(ptr %seed, !207, !DIExpression(), !209)
  %seed2 = load i64, ptr %seed, align 8, !dbg !210, !tbaa !5
  %input3 = load i64, ptr %input, align 8, !dbg !210, !tbaa !5
  %add = add i64 %input3, 7046029254386353131, !dbg !210
  %xor = xor i64 %seed2, %add, !dbg !210
  store i64 %xor, ptr %seed, align 8, !dbg !210, !tbaa !5
  %seed4 = load i64, ptr %seed, align 8, !dbg !210, !tbaa !5
  %lt = icmp slt i64 %seed4, 0, !dbg !210
  %lt.i64 = zext i1 %lt to i64, !dbg !210
  %cond = trunc i64 %lt.i64 to i1, !dbg !210
  br i1 %cond, label %then, label %else, !dbg !210

then:                                             ; preds = %entry
  %seed5 = load i64, ptr %seed, align 8, !dbg !211, !tbaa !5
  %sub = sub i64 0, %seed5, !dbg !211
  store i64 %sub, ptr %seed, align 8, !dbg !211, !tbaa !5
  br label %merge, !dbg !211

else:                                             ; preds = %entry
  br label %merge, !dbg !211

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !211
  %seed6 = load i64, ptr %seed, align 8, !dbg !211, !tbaa !5
  %eq = icmp eq i64 %seed6, 0, !dbg !211
  %eq.i64 = zext i1 %eq to i64, !dbg !211
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !211
  br i1 %cond7, label %then8, label %else9, !dbg !211

then8:                                            ; preds = %merge
  store i64 1, ptr %seed, align 8, !dbg !212, !tbaa !5
  br label %merge10, !dbg !212

else9:                                            ; preds = %merge
  br label %merge10, !dbg !212

merge10:                                          ; preds = %else9, %then8
  %ifval11 = phi i64 [ 1, %then8 ], [ 0, %else9 ], !dbg !212
  %seed12 = load i64, ptr %seed, align 8, !dbg !213, !tbaa !5
  ret i64 %seed12, !dbg !213
}

define i64 @crypto_random_next(i64 %0) !dbg !214 {
entry:
  %state = alloca i64, align 8, !dbg !213
  store i64 %0, ptr %state, align 8, !dbg !213
  %next = alloca i64, align 8, !dbg !217
  %state1 = load i64, ptr %state, align 8, !dbg !217, !tbaa !5
  %mul = mul i64 %state1, 6364136223846793005, !dbg !217
  %add = add i64 %mul, 1442695040888963407, !dbg !217
  store i64 %add, ptr %next, align 8, !dbg !217, !tbaa !5
    #dbg_declare(ptr %next, !216, !DIExpression(), !218)
  %next2 = load i64, ptr %next, align 8, !dbg !217, !tbaa !5
  %lt = icmp slt i64 %next2, 0, !dbg !217
  %lt.i64 = zext i1 %lt to i64, !dbg !217
  %cond = trunc i64 %lt.i64 to i1, !dbg !217
  br i1 %cond, label %then, label %else, !dbg !217

then:                                             ; preds = %entry
  %next3 = load i64, ptr %next, align 8, !dbg !219, !tbaa !5
  %sub = sub i64 0, %next3, !dbg !219
  store i64 %sub, ptr %next, align 8, !dbg !219, !tbaa !5
  br label %merge, !dbg !219

else:                                             ; preds = %entry
  br label %merge, !dbg !219

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !219
  %next4 = load i64, ptr %next, align 8, !dbg !219, !tbaa !5
  %eq = icmp eq i64 %next4, 0, !dbg !219
  %eq.i64 = zext i1 %eq to i64, !dbg !219
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !219
  br i1 %cond5, label %then6, label %else7, !dbg !219

then6:                                            ; preds = %merge
  store i64 1, ptr %next, align 8, !dbg !220, !tbaa !5
  br label %merge8, !dbg !220

else7:                                            ; preds = %merge
  br label %merge8, !dbg !220

merge8:                                           ; preds = %else7, %then6
  %ifval9 = phi i64 [ 1, %then6 ], [ 0, %else7 ], !dbg !220
  %next10 = load i64, ptr %next, align 8, !dbg !221, !tbaa !5
  ret i64 %next10, !dbg !221
}

define i64 @crypto_random_range(i64 %0, i64 %1, i64 %2) !dbg !222 {
entry:
  %state = alloca i64, align 8, !dbg !221
  store i64 %0, ptr %state, align 8, !dbg !221
  %min = alloca i64, align 8, !dbg !221
  store i64 %1, ptr %min, align 8, !dbg !221
  %max = alloca i64, align 8, !dbg !221
  store i64 %2, ptr %max, align 8, !dbg !221
  %max1 = load i64, ptr %max, align 8, !dbg !221, !tbaa !5
  %min2 = load i64, ptr %min, align 8, !dbg !221, !tbaa !5
  %le = icmp sle i64 %max1, %min2, !dbg !221
  %le.i64 = zext i1 %le to i64, !dbg !221
  %cond = trunc i64 %le.i64 to i1, !dbg !221
  br i1 %cond, label %then, label %else, !dbg !221

then:                                             ; preds = %entry
  %min3 = load i64, ptr %min, align 8, !dbg !226, !tbaa !5
  ret i64 %min3, !dbg !226

else:                                             ; preds = %entry
  br label %merge, !dbg !226

merge:                                            ; preds = %else
  %max4 = load i64, ptr %max, align 8, !dbg !227, !tbaa !5
  %min5 = load i64, ptr %min, align 8, !dbg !227, !tbaa !5
  %sub = sub i64 %max4, %min5, !dbg !227
  %range = alloca i64, align 8, !dbg !227
  store i64 %sub, ptr %range, align 8, !dbg !227
    #dbg_declare(ptr %range, !224, !DIExpression(), !228)
  %state6 = load i64, ptr %state, align 8, !dbg !229, !tbaa !5
  %call = call i64 @crypto_random_next(i64 %state6), !dbg !229
  %next = alloca i64, align 8, !dbg !229
  store i64 %call, ptr %next, align 8, !dbg !229
    #dbg_declare(ptr %next, !225, !DIExpression(), !230)
  %min7 = load i64, ptr %min, align 8, !dbg !231, !tbaa !5
  %rem = srem i64 %call, %sub, !dbg !231
  %add = add i64 %min7, %rem, !dbg !231
  ret i64 %add, !dbg !231
}

define i64 @crypto_token_generate(i64 %0, i64 %1) !dbg !232 {
entry:
  %seed = alloca i64, align 8, !dbg !231
  store i64 %0, ptr %seed, align 8, !dbg !231
  %length = alloca i64, align 8, !dbg !231
  store i64 %1, ptr %length, align 8, !dbg !231
  %result = alloca i64, align 8, !dbg !238
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !238, !tbaa !5
    #dbg_declare(ptr %result, !234, !DIExpression(), !239)
  %state = alloca i64, align 8, !dbg !240
  %seed1 = load i64, ptr %seed, align 8, !dbg !240, !tbaa !5
  %call = call i64 @crypto_random_seed(i64 %seed1), !dbg !240
  store i64 %call, ptr %state, align 8, !dbg !240, !tbaa !5
    #dbg_declare(ptr %state, !235, !DIExpression(), !241)
  %length2 = load i64, ptr %length, align 8, !dbg !242, !tbaa !5
  %i = alloca i64, align 8, !dbg !242
  store i64 0, ptr %i, align 8, !dbg !242
  br label %for.cond, !dbg !242

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !242
  %cmp = icmp slt i64 %i3, %length2, !dbg !242
  br i1 %cmp, label %for.body, label %for.end, !dbg !242

for.body:                                         ; preds = %for.cond
  %state4 = load i64, ptr %state, align 8, !dbg !243, !tbaa !5
  %call5 = call i64 @crypto_random_next(i64 %state4), !dbg !243
  store i64 %call5, ptr %state, align 8, !dbg !243, !tbaa !5
  %state6 = load i64, ptr %state, align 8, !dbg !244, !tbaa !5
  %rem = srem i64 %state6, 16, !dbg !244
  %nibble = alloca i64, align 8, !dbg !244
  store i64 %rem, ptr %nibble, align 8, !dbg !244
    #dbg_declare(ptr %nibble, !236, !DIExpression(), !245)
  %call7 = call i64 @_crypto_hex_nibble(i64 %rem), !dbg !246
  %ch = alloca i64, align 8, !dbg !246
  store i64 %call7, ptr %ch, align 8, !dbg !246
    #dbg_declare(ptr %ch, !237, !DIExpression(), !247)
  %result8 = load i64, ptr %result, align 8, !dbg !248, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %result8, i64 %call7), !dbg !248
  store i64 %concat, ptr %result, align 8, !dbg !248, !tbaa !5
  br label %for.inc, !dbg !248

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !248
  %i.next = add i64 %i.cur, 1, !dbg !248
  store i64 %i.next, ptr %i, align 8, !dbg !248
  br label %for.cond, !dbg !248

for.end:                                          ; preds = %for.cond
  %result9 = load i64, ptr %result, align 8, !dbg !249, !tbaa !5
  ret i64 %result9, !dbg !249
}

define i64 @crypto_derive_key(i64 %0, i64 %1, i64 %2) !dbg !250 {
entry:
  %password = alloca i64, align 8, !dbg !249
  store i64 %0, ptr %password, align 8, !dbg !249
  %salt = alloca i64, align 8, !dbg !249
  store i64 %1, ptr %salt, align 8, !dbg !249
  %iterations = alloca i64, align 8, !dbg !249
  store i64 %2, ptr %iterations, align 8, !dbg !249
  %password1 = load i64, ptr %password, align 8, !dbg !256, !tbaa !5
  %salt2 = load i64, ptr %salt, align 8, !dbg !256, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %password1, i64 %salt2), !dbg !256
  %first_in = alloca i64, align 8, !dbg !256
  store i64 %concat, ptr %first_in, align 8, !dbg !256
    #dbg_declare(ptr %first_in, !252, !DIExpression(), !257)
  %current = alloca i64, align 8, !dbg !258
  %call = call i64 @crypto_hash256(i64 %concat), !dbg !258
  store i64 %call, ptr %current, align 8, !dbg !258, !tbaa !5
    #dbg_declare(ptr %current, !253, !DIExpression(), !259)
  %remaining = alloca i64, align 8, !dbg !260
  %iterations3 = load i64, ptr %iterations, align 8, !dbg !260, !tbaa !5
  %sub = sub i64 %iterations3, 1, !dbg !260
  store i64 %sub, ptr %remaining, align 8, !dbg !260, !tbaa !5
    #dbg_declare(ptr %remaining, !254, !DIExpression(), !261)
  %remaining4 = load i64, ptr %remaining, align 8, !dbg !260, !tbaa !5
  %lt = icmp slt i64 %remaining4, 0, !dbg !260
  %lt.i64 = zext i1 %lt to i64, !dbg !260
  %cond = trunc i64 %lt.i64 to i1, !dbg !260
  br i1 %cond, label %then, label %else, !dbg !260

then:                                             ; preds = %entry
  store i64 0, ptr %remaining, align 8, !dbg !262, !tbaa !5
  br label %merge, !dbg !262

else:                                             ; preds = %entry
  br label %merge, !dbg !262

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !262
  %remaining5 = load i64, ptr %remaining, align 8, !dbg !263, !tbaa !5
  %i = alloca i64, align 8, !dbg !263
  store i64 0, ptr %i, align 8, !dbg !263
  br label %for.cond, !dbg !263

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !263
  %cmp = icmp slt i64 %i6, %remaining5, !dbg !263
  br i1 %cmp, label %for.body, label %for.end, !dbg !263

for.body:                                         ; preds = %for.cond
  %current7 = load i64, ptr %current, align 8, !dbg !264, !tbaa !5
  %salt8 = load i64, ptr %salt, align 8, !dbg !264, !tbaa !5
  %concat9 = call i64 @__vela_string_concat(i64 %current7, i64 %salt8), !dbg !264
  %next_in = alloca i64, align 8, !dbg !264
  store i64 %concat9, ptr %next_in, align 8, !dbg !264
    #dbg_declare(ptr %next_in, !255, !DIExpression(), !265)
  %call10 = call i64 @crypto_hash256(i64 %concat9), !dbg !266
  store i64 %call10, ptr %current, align 8, !dbg !266, !tbaa !5
  br label %for.inc, !dbg !266

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !266
  %i.next = add i64 %i.cur, 1, !dbg !266
  store i64 %i.next, ptr %i, align 8, !dbg !266
  br label %for.cond, !dbg !266

for.end:                                          ; preds = %for.cond
  %current11 = load i64, ptr %current, align 8, !dbg !267, !tbaa !5
  ret i64 %current11, !dbg !267
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/crypto.vl", directory: ".")
!2 = distinct !DISubprogram(name: "_crypto_hex_nibble", linkageName: "_crypto_hex_nibble", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 13, column: 19, scope: !2)
!10 = !DILocation(line: 14, column: 19, scope: !2)
!11 = !DILocation(line: 15, column: 19, scope: !2)
!12 = !DILocation(line: 16, column: 19, scope: !2)
!13 = !DILocation(line: 17, column: 19, scope: !2)
!14 = !DILocation(line: 18, column: 19, scope: !2)
!15 = !DILocation(line: 19, column: 19, scope: !2)
!16 = !DILocation(line: 20, column: 19, scope: !2)
!17 = !DILocation(line: 21, column: 19, scope: !2)
!18 = !DILocation(line: 22, column: 19, scope: !2)
!19 = !DILocation(line: 23, column: 20, scope: !2)
!20 = !DILocation(line: 24, column: 20, scope: !2)
!21 = !DILocation(line: 25, column: 20, scope: !2)
!22 = !DILocation(line: 26, column: 20, scope: !2)
!23 = !DILocation(line: 27, column: 20, scope: !2)
!24 = !DILocation(line: 28, column: 20, scope: !2)
!25 = !DILocation(line: 29, column: 5, scope: !2)
!26 = distinct !DISubprogram(name: "_crypto_hex_val", linkageName: "_crypto_hex_val", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 37, column: 22, scope: !26)
!28 = !DILocation(line: 41, column: 23, scope: !26)
!29 = !DILocation(line: 45, column: 22, scope: !26)
!30 = !DILocation(line: 47, column: 5, scope: !26)
!31 = distinct !DISubprogram(name: "_crypto_fnv1a", linkageName: "_crypto_fnv1a", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33, !35}
!33 = !DILocalVariable(name: "h", scope: !31, file: !1, line: 55, type: !34)
!34 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!35 = !DILocalVariable(name: "b", scope: !31, file: !1, line: 58, type: !34)
!36 = !DILocation(line: 55, column: 5, scope: !31)
!37 = !DILocation(line: 55, scope: !31)
!38 = !DILocation(line: 56, column: 7, scope: !31)
!39 = !DILocation(line: 57, column: 5, scope: !31)
!40 = !DILocation(line: 58, column: 9, scope: !31)
!41 = !DILocation(line: 58, scope: !31)
!42 = !DILocation(line: 59, column: 11, scope: !31)
!43 = !DILocation(line: 60, column: 11, scope: !31)
!44 = !DILocation(line: 63, column: 11, scope: !31)
!45 = !DILocation(line: 65, column: 5, scope: !31)
!46 = distinct !DISubprogram(name: "_crypto_i64_to_hex", linkageName: "_crypto_i64_to_hex", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48, !49, !50, !51, !52, !53}
!48 = !DILocalVariable(name: "v", scope: !46, file: !1, line: 72, type: !34)
!49 = !DILocalVariable(name: "result", scope: !46, file: !1, line: 74, type: !34)
!50 = !DILocalVariable(name: "divisor", scope: !46, file: !1, line: 76, type: !34)
!51 = !DILocalVariable(name: "digit", scope: !46, file: !1, line: 78, type: !34)
!52 = !DILocalVariable(name: "nibble", scope: !46, file: !1, line: 79, type: !34)
!53 = !DILocalVariable(name: "ch", scope: !46, file: !1, line: 80, type: !34)
!54 = !DILocation(line: 72, column: 5, scope: !46)
!55 = !DILocation(line: 72, scope: !46)
!56 = !DILocation(line: 73, column: 18, scope: !46)
!57 = !DILocation(line: 74, column: 5, scope: !46)
!58 = !DILocation(line: 74, scope: !46)
!59 = !DILocation(line: 76, column: 5, scope: !46)
!60 = !DILocation(line: 76, scope: !46)
!61 = !DILocation(line: 77, column: 5, scope: !46)
!62 = !DILocation(line: 78, column: 9, scope: !46)
!63 = !DILocation(line: 78, scope: !46)
!64 = !DILocation(line: 79, column: 9, scope: !46)
!65 = !DILocation(line: 79, scope: !46)
!66 = !DILocation(line: 80, column: 9, scope: !46)
!67 = !DILocation(line: 80, scope: !46)
!68 = !DILocation(line: 81, column: 16, scope: !46)
!69 = !DILocation(line: 82, column: 11, scope: !46)
!70 = !DILocation(line: 84, column: 21, scope: !46)
!71 = !DILocation(line: 87, column: 5, scope: !46)
!72 = distinct !DISubprogram(name: "crypto_hash256", linkageName: "crypto_hash256", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !73)
!73 = !{!74, !75, !76, !77, !78, !79, !80, !81}
!74 = !DILocalVariable(name: "h0", scope: !72, file: !1, line: 98, type: !34)
!75 = !DILocalVariable(name: "h1", scope: !72, file: !1, line: 99, type: !34)
!76 = !DILocalVariable(name: "h2", scope: !72, file: !1, line: 100, type: !34)
!77 = !DILocalVariable(name: "h3", scope: !72, file: !1, line: 101, type: !34)
!78 = !DILocalVariable(name: "s0", scope: !72, file: !1, line: 102, type: !34)
!79 = !DILocalVariable(name: "s1", scope: !72, file: !1, line: 103, type: !34)
!80 = !DILocalVariable(name: "s2", scope: !72, file: !1, line: 104, type: !34)
!81 = !DILocalVariable(name: "s3", scope: !72, file: !1, line: 105, type: !34)
!82 = !DILocation(line: 98, column: 5, scope: !72)
!83 = !DILocation(line: 98, scope: !72)
!84 = !DILocation(line: 99, column: 5, scope: !72)
!85 = !DILocation(line: 99, scope: !72)
!86 = !DILocation(line: 100, column: 5, scope: !72)
!87 = !DILocation(line: 100, scope: !72)
!88 = !DILocation(line: 101, column: 5, scope: !72)
!89 = !DILocation(line: 101, scope: !72)
!90 = !DILocation(line: 102, column: 5, scope: !72)
!91 = !DILocation(line: 102, scope: !72)
!92 = !DILocation(line: 103, column: 5, scope: !72)
!93 = !DILocation(line: 103, scope: !72)
!94 = !DILocation(line: 104, column: 5, scope: !72)
!95 = !DILocation(line: 104, scope: !72)
!96 = !DILocation(line: 105, column: 5, scope: !72)
!97 = !DILocation(line: 105, scope: !72)
!98 = !DILocation(line: 106, column: 5, scope: !72)
!99 = distinct !DISubprogram(name: "crypto_hash_mac", linkageName: "crypto_hash_mac", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102, !103}
!101 = !DILocalVariable(name: "inner_in", scope: !99, file: !1, line: 112, type: !34)
!102 = !DILocalVariable(name: "inner_hash", scope: !99, file: !1, line: 113, type: !34)
!103 = !DILocalVariable(name: "outer_in", scope: !99, file: !1, line: 114, type: !34)
!104 = !DILocation(line: 112, column: 5, scope: !99)
!105 = !DILocation(line: 112, scope: !99)
!106 = !DILocation(line: 113, column: 5, scope: !99)
!107 = !DILocation(line: 113, scope: !99)
!108 = !DILocation(line: 114, column: 5, scope: !99)
!109 = !DILocation(line: 114, scope: !99)
!110 = !DILocation(line: 115, column: 5, scope: !99)
!111 = distinct !DISubprogram(name: "crypto_checksum", linkageName: "crypto_checksum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113}
!113 = !DILocalVariable(name: "sum", scope: !111, file: !1, line: 121, type: !34)
!114 = !DILocation(line: 121, column: 5, scope: !111)
!115 = !DILocation(line: 121, scope: !111)
!116 = !DILocation(line: 122, column: 5, scope: !111)
!117 = !DILocation(line: 123, column: 13, scope: !111)
!118 = !DILocation(line: 125, column: 5, scope: !111)
!119 = distinct !DISubprogram(name: "crypto_verify_checksum", linkageName: "crypto_verify_checksum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121}
!121 = !DILocalVariable(name: "actual", scope: !119, file: !1, line: 131, type: !34)
!122 = !DILocation(line: 131, column: 5, scope: !119)
!123 = !DILocation(line: 131, scope: !119)
!124 = !DILocation(line: 133, column: 9, scope: !119)
!125 = !DILocation(line: 135, column: 5, scope: !119)
!126 = distinct !DISubprogram(name: "crypto_hash_combine", linkageName: "crypto_hash_combine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128}
!128 = !DILocalVariable(name: "result", scope: !126, file: !1, line: 142, type: !34)
!129 = !DILocation(line: 142, column: 5, scope: !126)
!130 = !DILocation(line: 142, scope: !126)
!131 = !DILocation(line: 143, column: 12, scope: !126)
!132 = !DILocation(line: 145, column: 16, scope: !126)
!133 = !DILocation(line: 147, column: 5, scope: !126)
!134 = distinct !DISubprogram(name: "crypto_constant_time_eq", linkageName: "crypto_constant_time_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !135)
!135 = !{!136, !137, !138, !139, !140, !141, !142}
!136 = !DILocalVariable(name: "diff", scope: !134, file: !1, line: 158, type: !34)
!137 = !DILocalVariable(name: "alen", scope: !134, file: !1, line: 159, type: !34)
!138 = !DILocalVariable(name: "blen", scope: !134, file: !1, line: 160, type: !34)
!139 = !DILocalVariable(name: "cmp_len", scope: !134, file: !1, line: 166, type: !34)
!140 = !DILocalVariable(name: "ab", scope: !134, file: !1, line: 171, type: !34)
!141 = !DILocalVariable(name: "bb", scope: !134, file: !1, line: 172, type: !34)
!142 = !DILocalVariable(name: "xor_val", scope: !134, file: !1, line: 173, type: !34)
!143 = !DILocation(line: 158, column: 5, scope: !134)
!144 = !DILocation(line: 158, scope: !134)
!145 = !DILocation(line: 159, column: 5, scope: !134)
!146 = !DILocation(line: 159, scope: !134)
!147 = !DILocation(line: 160, column: 5, scope: !134)
!148 = !DILocation(line: 160, scope: !134)
!149 = !DILocation(line: 163, column: 14, scope: !134)
!150 = !DILocation(line: 166, column: 5, scope: !134)
!151 = !DILocation(line: 166, scope: !134)
!152 = !DILocation(line: 168, column: 17, scope: !134)
!153 = !DILocation(line: 170, column: 5, scope: !134)
!154 = !DILocation(line: 171, column: 9, scope: !134)
!155 = !DILocation(line: 171, scope: !134)
!156 = !DILocation(line: 172, column: 9, scope: !134)
!157 = !DILocation(line: 172, scope: !134)
!158 = !DILocation(line: 173, column: 9, scope: !134)
!159 = !DILocation(line: 173, scope: !134)
!160 = !DILocation(line: 174, column: 14, scope: !134)
!161 = !DILocation(line: 177, column: 9, scope: !134)
!162 = !DILocation(line: 179, column: 5, scope: !134)
!163 = distinct !DISubprogram(name: "crypto_constant_time_select", linkageName: "crypto_constant_time_select", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!164 = !DILocation(line: 186, column: 5, scope: !163)
!165 = distinct !DISubprogram(name: "crypto_hex_encode", linkageName: "crypto_hex_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!166 = !DILocation(line: 196, column: 5, scope: !165)
!167 = distinct !DISubprogram(name: "crypto_hex_decode", linkageName: "crypto_hex_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !168)
!168 = !{!169, !170, !171}
!169 = !DILocalVariable(name: "result", scope: !167, file: !1, line: 202, type: !34)
!170 = !DILocalVariable(name: "b", scope: !167, file: !1, line: 204, type: !34)
!171 = !DILocalVariable(name: "nibble", scope: !167, file: !1, line: 205, type: !34)
!172 = !DILocation(line: 202, column: 5, scope: !167)
!173 = !DILocation(line: 202, scope: !167)
!174 = !DILocation(line: 203, column: 5, scope: !167)
!175 = !DILocation(line: 204, column: 9, scope: !167)
!176 = !DILocation(line: 204, scope: !167)
!177 = !DILocation(line: 205, column: 9, scope: !167)
!178 = !DILocation(line: 205, scope: !167)
!179 = !DILocation(line: 207, column: 20, scope: !167)
!180 = !DILocation(line: 210, column: 5, scope: !167)
!181 = distinct !DISubprogram(name: "crypto_xor_bytes", linkageName: "crypto_xor_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183, !184, !185, !186, !187, !188}
!183 = !DILocalVariable(name: "result", scope: !181, file: !1, line: 217, type: !34)
!184 = !DILocalVariable(name: "cmp_len", scope: !181, file: !1, line: 218, type: !34)
!185 = !DILocalVariable(name: "av", scope: !181, file: !1, line: 223, type: !34)
!186 = !DILocalVariable(name: "bv", scope: !181, file: !1, line: 224, type: !34)
!187 = !DILocalVariable(name: "xor_val", scope: !181, file: !1, line: 227, type: !34)
!188 = !DILocalVariable(name: "ch", scope: !181, file: !1, line: 228, type: !34)
!189 = !DILocation(line: 217, column: 5, scope: !181)
!190 = !DILocation(line: 217, scope: !181)
!191 = !DILocation(line: 218, column: 5, scope: !181)
!192 = !DILocation(line: 218, scope: !181)
!193 = !DILocation(line: 220, column: 17, scope: !181)
!194 = !DILocation(line: 222, column: 5, scope: !181)
!195 = !DILocation(line: 223, column: 9, scope: !181)
!196 = !DILocation(line: 223, scope: !181)
!197 = !DILocation(line: 224, column: 9, scope: !181)
!198 = !DILocation(line: 224, scope: !181)
!199 = !DILocation(line: 229, column: 24, scope: !181)
!200 = !DILocation(line: 233, column: 5, scope: !181)
!201 = !DILocation(line: 227, column: 17, scope: !181)
!202 = !DILocation(line: 227, scope: !181)
!203 = !DILocation(line: 228, column: 17, scope: !181)
!204 = !DILocation(line: 228, scope: !181)
!205 = distinct !DISubprogram(name: "crypto_random_seed", linkageName: "crypto_random_seed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !206)
!206 = !{!207}
!207 = !DILocalVariable(name: "seed", scope: !205, file: !1, line: 245, type: !34)
!208 = !DILocation(line: 245, column: 5, scope: !205)
!209 = !DILocation(line: 245, scope: !205)
!210 = !DILocation(line: 246, column: 10, scope: !205)
!211 = !DILocation(line: 248, column: 14, scope: !205)
!212 = !DILocation(line: 251, column: 14, scope: !205)
!213 = !DILocation(line: 253, column: 5, scope: !205)
!214 = distinct !DISubprogram(name: "crypto_random_next", linkageName: "crypto_random_next", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !215)
!215 = !{!216}
!216 = !DILocalVariable(name: "next", scope: !214, file: !1, line: 261, type: !34)
!217 = !DILocation(line: 261, column: 5, scope: !214)
!218 = !DILocation(line: 261, scope: !214)
!219 = !DILocation(line: 263, column: 14, scope: !214)
!220 = !DILocation(line: 266, column: 14, scope: !214)
!221 = !DILocation(line: 268, column: 5, scope: !214)
!222 = distinct !DISubprogram(name: "crypto_random_range", linkageName: "crypto_random_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !223)
!223 = !{!224, !225}
!224 = !DILocalVariable(name: "range", scope: !222, file: !1, line: 278, type: !34)
!225 = !DILocalVariable(name: "next", scope: !222, file: !1, line: 279, type: !34)
!226 = !DILocation(line: 276, column: 9, scope: !222)
!227 = !DILocation(line: 278, column: 5, scope: !222)
!228 = !DILocation(line: 278, scope: !222)
!229 = !DILocation(line: 279, column: 5, scope: !222)
!230 = !DILocation(line: 279, scope: !222)
!231 = !DILocation(line: 280, column: 5, scope: !222)
!232 = distinct !DISubprogram(name: "crypto_token_generate", linkageName: "crypto_token_generate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !233)
!233 = !{!234, !235, !236, !237}
!234 = !DILocalVariable(name: "result", scope: !232, file: !1, line: 287, type: !34)
!235 = !DILocalVariable(name: "state", scope: !232, file: !1, line: 288, type: !34)
!236 = !DILocalVariable(name: "nibble", scope: !232, file: !1, line: 291, type: !34)
!237 = !DILocalVariable(name: "ch", scope: !232, file: !1, line: 292, type: !34)
!238 = !DILocation(line: 287, column: 5, scope: !232)
!239 = !DILocation(line: 287, scope: !232)
!240 = !DILocation(line: 288, column: 5, scope: !232)
!241 = !DILocation(line: 288, scope: !232)
!242 = !DILocation(line: 289, column: 5, scope: !232)
!243 = !DILocation(line: 290, column: 15, scope: !232)
!244 = !DILocation(line: 291, column: 9, scope: !232)
!245 = !DILocation(line: 291, scope: !232)
!246 = !DILocation(line: 292, column: 9, scope: !232)
!247 = !DILocation(line: 292, scope: !232)
!248 = !DILocation(line: 293, column: 16, scope: !232)
!249 = !DILocation(line: 295, column: 5, scope: !232)
!250 = distinct !DISubprogram(name: "crypto_derive_key", linkageName: "crypto_derive_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !251)
!251 = !{!252, !253, !254, !255}
!252 = !DILocalVariable(name: "first_in", scope: !250, file: !1, line: 307, type: !34)
!253 = !DILocalVariable(name: "current", scope: !250, file: !1, line: 308, type: !34)
!254 = !DILocalVariable(name: "remaining", scope: !250, file: !1, line: 309, type: !34)
!255 = !DILocalVariable(name: "next_in", scope: !250, file: !1, line: 314, type: !34)
!256 = !DILocation(line: 307, column: 5, scope: !250)
!257 = !DILocation(line: 307, scope: !250)
!258 = !DILocation(line: 308, column: 5, scope: !250)
!259 = !DILocation(line: 308, scope: !250)
!260 = !DILocation(line: 309, column: 5, scope: !250)
!261 = !DILocation(line: 309, scope: !250)
!262 = !DILocation(line: 311, column: 19, scope: !250)
!263 = !DILocation(line: 313, column: 5, scope: !250)
!264 = !DILocation(line: 314, column: 9, scope: !250)
!265 = !DILocation(line: 314, scope: !250)
!266 = !DILocation(line: 315, column: 17, scope: !250)
!267 = !DILocation(line: 317, column: 5, scope: !250)
