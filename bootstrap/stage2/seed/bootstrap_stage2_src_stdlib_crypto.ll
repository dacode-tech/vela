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

declare void @println(ptr)

define internal ptr @_crypto_hex_nibble(i64 %0) !dbg !2 {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 8
  %val1 = load i64, ptr %val, align 8
  %eq = icmp eq i64 %val1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !5
  %eq3 = icmp eq i64 %val2, 1, !dbg !5
  %eq.i644 = zext i1 %eq3 to i64, !dbg !5
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !5
  br i1 %cond5, label %then6, label %else7, !dbg !5

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !6

else7:                                            ; preds = %merge
  br label %merge8, !dbg !6

merge8:                                           ; preds = %else7
  %val9 = load i64, ptr %val, align 8, !dbg !6
  %eq10 = icmp eq i64 %val9, 2, !dbg !6
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !6
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !6
  br i1 %cond12, label %then13, label %else14, !dbg !6

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !7

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !7

merge15:                                          ; preds = %else14
  %val16 = load i64, ptr %val, align 8, !dbg !7
  %eq17 = icmp eq i64 %val16, 3, !dbg !7
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !7
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !7
  br i1 %cond19, label %then20, label %else21, !dbg !7

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !8

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !8

merge22:                                          ; preds = %else21
  %val23 = load i64, ptr %val, align 8, !dbg !8
  %eq24 = icmp eq i64 %val23, 4, !dbg !8
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !8
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !8
  br i1 %cond26, label %then27, label %else28, !dbg !8

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !9

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !9

merge29:                                          ; preds = %else28
  %val30 = load i64, ptr %val, align 8, !dbg !9
  %eq31 = icmp eq i64 %val30, 5, !dbg !9
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !9
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !9
  br i1 %cond33, label %then34, label %else35, !dbg !9

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !10

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !10

merge36:                                          ; preds = %else35
  %val37 = load i64, ptr %val, align 8, !dbg !10
  %eq38 = icmp eq i64 %val37, 6, !dbg !10
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !10
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !10
  br i1 %cond40, label %then41, label %else42, !dbg !10

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !11

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !11

merge43:                                          ; preds = %else42
  %val44 = load i64, ptr %val, align 8, !dbg !11
  %eq45 = icmp eq i64 %val44, 7, !dbg !11
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !11
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !11
  br i1 %cond47, label %then48, label %else49, !dbg !11

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !12

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !12

merge50:                                          ; preds = %else49
  %val51 = load i64, ptr %val, align 8, !dbg !12
  %eq52 = icmp eq i64 %val51, 8, !dbg !12
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !12
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !12
  br i1 %cond54, label %then55, label %else56, !dbg !12

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !13

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !13

merge57:                                          ; preds = %else56
  %val58 = load i64, ptr %val, align 8, !dbg !13
  %eq59 = icmp eq i64 %val58, 9, !dbg !13
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !13
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !13
  br i1 %cond61, label %then62, label %else63, !dbg !13

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !14

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !14

merge64:                                          ; preds = %else63
  %val65 = load i64, ptr %val, align 8, !dbg !14
  %eq66 = icmp eq i64 %val65, 10, !dbg !14
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !14
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !14
  br i1 %cond68, label %then69, label %else70, !dbg !14

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !15

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !15

merge71:                                          ; preds = %else70
  %val72 = load i64, ptr %val, align 8, !dbg !15
  %eq73 = icmp eq i64 %val72, 11, !dbg !15
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !15
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !15
  br i1 %cond75, label %then76, label %else77, !dbg !15

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !16

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !16

merge78:                                          ; preds = %else77
  %val79 = load i64, ptr %val, align 8, !dbg !16
  %eq80 = icmp eq i64 %val79, 12, !dbg !16
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !16
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !16
  br i1 %cond82, label %then83, label %else84, !dbg !16

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !17

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !17

merge85:                                          ; preds = %else84
  %val86 = load i64, ptr %val, align 8, !dbg !17
  %eq87 = icmp eq i64 %val86, 13, !dbg !17
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !17
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !17
  br i1 %cond89, label %then90, label %else91, !dbg !17

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !18

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !18

merge92:                                          ; preds = %else91
  %val93 = load i64, ptr %val, align 8, !dbg !18
  %eq94 = icmp eq i64 %val93, 14, !dbg !18
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !18
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !18
  br i1 %cond96, label %then97, label %else98, !dbg !18

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !19

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !19

merge99:                                          ; preds = %else98
  %val100 = load i64, ptr %val, align 8, !dbg !19
  %eq101 = icmp eq i64 %val100, 15, !dbg !19
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !19
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !19
  br i1 %cond103, label %then104, label %else105, !dbg !19

then104:                                          ; preds = %merge99
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !20

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !20

merge106:                                         ; preds = %else105
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !21
}

define internal i64 @_crypto_hex_val(i64 %0) !dbg !22 {
entry:
  %b = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %b, align 8, !dbg !21
  %b1 = load i64, ptr %b, align 8, !dbg !21
  %ge = icmp sge i64 %b1, 48, !dbg !21
  %ge.i64 = zext i1 %ge to i64, !dbg !21
  %cond = trunc i64 %ge.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !21
  %le = icmp sle i64 %b2, 57, !dbg !21
  %le.i64 = zext i1 %le to i64, !dbg !21
  %cond3 = trunc i64 %le.i64 to i1, !dbg !21
  br i1 %cond3, label %then4, label %else5, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !23
  %b8 = load i64, ptr %b, align 8, !dbg !23
  %ge9 = icmp sge i64 %b8, 97, !dbg !23
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !23
  %cond11 = trunc i64 %ge.i6410 to i1, !dbg !23
  br i1 %cond11, label %then12, label %else13, !dbg !23

then4:                                            ; preds = %then
  %b7 = load i64, ptr %b, align 8, !dbg !23
  %sub = sub i64 %b7, 48, !dbg !23
  ret i64 %sub, !dbg !23

else5:                                            ; preds = %then
  br label %merge6, !dbg !23

merge6:                                           ; preds = %else5
  br label %merge, !dbg !23

then12:                                           ; preds = %merge
  %b15 = load i64, ptr %b, align 8, !dbg !23
  %le16 = icmp sle i64 %b15, 102, !dbg !23
  %le.i6417 = zext i1 %le16 to i64, !dbg !23
  %cond18 = trunc i64 %le.i6417 to i1, !dbg !23
  br i1 %cond18, label %then19, label %else20, !dbg !23

else13:                                           ; preds = %merge
  br label %merge14, !dbg !24

merge14:                                          ; preds = %else13, %merge21
  %ifval24 = phi i64 [ 0, %merge21 ], [ 0, %else13 ], !dbg !24
  %b25 = load i64, ptr %b, align 8, !dbg !24
  %ge26 = icmp sge i64 %b25, 65, !dbg !24
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !24
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !24
  br i1 %cond28, label %then29, label %else30, !dbg !24

then19:                                           ; preds = %then12
  %b22 = load i64, ptr %b, align 8, !dbg !24
  %sub23 = sub i64 %b22, 97, !dbg !24
  %add = add i64 %sub23, 10, !dbg !24
  ret i64 %add, !dbg !24

else20:                                           ; preds = %then12
  br label %merge21, !dbg !24

merge21:                                          ; preds = %else20
  br label %merge14, !dbg !24

then29:                                           ; preds = %merge14
  %b32 = load i64, ptr %b, align 8, !dbg !24
  %le33 = icmp sle i64 %b32, 70, !dbg !24
  %le.i6434 = zext i1 %le33 to i64, !dbg !24
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !24
  br i1 %cond35, label %then36, label %else37, !dbg !24

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !25

merge31:                                          ; preds = %else30, %merge38
  %ifval42 = phi i64 [ 0, %merge38 ], [ 0, %else30 ], !dbg !25
  ret i64 -1, !dbg !26

then36:                                           ; preds = %then29
  %b39 = load i64, ptr %b, align 8, !dbg !25
  %sub40 = sub i64 %b39, 65, !dbg !25
  %add41 = add i64 %sub40, 10, !dbg !25
  ret i64 %add41, !dbg !25

else37:                                           ; preds = %then29
  br label %merge38, !dbg !25

merge38:                                          ; preds = %else37
  br label %merge31, !dbg !25
}

define internal i64 @_crypto_fnv1a(ptr %0, i64 %1) !dbg !27 {
entry:
  %data = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %data, align 8, !dbg !26
  %seed = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %seed, align 8, !dbg !26
  %h = alloca i64, align 8, !dbg !32
  store i64 -3750763034362895579, ptr %h, align 8, !dbg !32
    #dbg_declare(ptr %h, !29, !DIExpression(), !33)
  %h1 = load i64, ptr %h, align 8, !dbg !34
  %seed2 = load i64, ptr %seed, align 8, !dbg !34
  %xor = xor i64 %h1, %seed2, !dbg !34
  store i64 %xor, ptr %h, align 8, !dbg !34
  %data3 = load ptr, ptr %data, align 8, !dbg !35
  %v.i64 = ptrtoint ptr %data3 to i64, !dbg !35
  %call = call i64 @len(i64 %v.i64), !dbg !35
  %i = alloca i64, align 8, !dbg !35
  store i64 0, ptr %i, align 8, !dbg !35
  br label %for.cond, !dbg !35

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !35
  %cmp = icmp slt i64 %i4, %call, !dbg !35
  br i1 %cmp, label %for.body, label %for.end, !dbg !35

for.body:                                         ; preds = %for.cond
  %data5 = load ptr, ptr %data, align 8, !dbg !36
  %v.i646 = ptrtoint ptr %data5 to i64, !dbg !36
  %i7 = load i64, ptr %i, align 8, !dbg !36
  %chr = call i64 @byte_at(i64 %v.i646, i64 %i7), !dbg !36
  %b = alloca i64, align 8, !dbg !36
  store i64 %chr, ptr %b, align 8, !dbg !36
    #dbg_declare(ptr %b, !31, !DIExpression(), !37)
  %h8 = load i64, ptr %h, align 8, !dbg !38
  %xor9 = xor i64 %h8, %chr, !dbg !38
  store i64 %xor9, ptr %h, align 8, !dbg !38
  %h10 = load i64, ptr %h, align 8, !dbg !39
  %mul = mul i64 %h10, 1099511628211, !dbg !39
  store i64 %mul, ptr %h, align 8, !dbg !39
  br label %for.inc, !dbg !39

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !39
  %i.next = add i64 %i.cur, 1, !dbg !39
  store i64 %i.next, ptr %i, align 8, !dbg !39
  br label %for.cond, !dbg !39

for.end:                                          ; preds = %for.cond
  %h11 = load i64, ptr %h, align 8, !dbg !39
  %lt = icmp slt i64 %h11, 0, !dbg !39
  %lt.i64 = zext i1 %lt to i64, !dbg !39
  %cond = trunc i64 %lt.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %for.end
  %h12 = load i64, ptr %h, align 8, !dbg !40
  %sub = sub i64 0, %h12, !dbg !40
  store i64 %sub, ptr %h, align 8, !dbg !40
  br label %merge, !dbg !40

else:                                             ; preds = %for.end
  br label %merge, !dbg !40

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !40
  %h13 = load i64, ptr %h, align 8, !dbg !41
  ret i64 %h13, !dbg !41
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal ptr @_crypto_i64_to_hex(i64 %0) !dbg !42 {
entry:
  %value = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %value, align 8, !dbg !41
  %v = alloca i64, align 8, !dbg !50
  %value1 = load i64, ptr %value, align 8, !dbg !50
  store i64 %value1, ptr %v, align 8, !dbg !50
    #dbg_declare(ptr %v, !44, !DIExpression(), !51)
  %v2 = load i64, ptr %v, align 8, !dbg !50
  %lt = icmp slt i64 %v2, 0, !dbg !50
  %lt.i64 = zext i1 %lt to i64, !dbg !50
  %cond = trunc i64 %lt.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  %v3 = load i64, ptr %v, align 8, !dbg !52
  %sub = sub i64 0, %v3, !dbg !52
  store i64 %sub, ptr %v, align 8, !dbg !52
  br label %merge, !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !52
  %result = alloca ptr, align 8, !dbg !53
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !53
    #dbg_declare(ptr %result, !45, !DIExpression(), !54)
  %divisor = alloca i64, align 8, !dbg !55
  store i64 1152921504606846976, ptr %divisor, align 8, !dbg !55
    #dbg_declare(ptr %divisor, !46, !DIExpression(), !56)
  %i = alloca i64, align 8, !dbg !57
  store i64 0, ptr %i, align 8, !dbg !57
  br label %for.cond, !dbg !57

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !57
  %cmp = icmp slt i64 %i4, 16, !dbg !57
  br i1 %cmp, label %for.body, label %for.end, !dbg !57

for.body:                                         ; preds = %for.cond
  %v5 = load i64, ptr %v, align 8, !dbg !58
  %divisor6 = load i64, ptr %divisor, align 8, !dbg !58
  %div = sdiv i64 %v5, %divisor6, !dbg !58
  %digit = alloca i64, align 8, !dbg !58
  store i64 %div, ptr %digit, align 8, !dbg !58
    #dbg_declare(ptr %digit, !47, !DIExpression(), !59)
  %rem = srem i64 %div, 16, !dbg !60
  %nibble = alloca i64, align 8, !dbg !60
  store i64 %rem, ptr %nibble, align 8, !dbg !60
    #dbg_declare(ptr %nibble, !48, !DIExpression(), !61)
  %call = call ptr @_crypto_hex_nibble(i64 %rem), !dbg !62
  %r.i64 = ptrtoint ptr %call to i64, !dbg !62
  %ch = alloca i64, align 8, !dbg !62
  store i64 %r.i64, ptr %ch, align 8, !dbg !62
    #dbg_declare(ptr %ch, !49, !DIExpression(), !63)
  %result7 = load ptr, ptr %result, align 8, !dbg !64
  %concat = call ptr @__vela_string_concat(ptr %result7, i64 %r.i64), !dbg !64
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !64
  store i64 %concat.i64, ptr %result, align 8, !dbg !64
  %v8 = load i64, ptr %v, align 8, !dbg !65
  %divisor9 = load i64, ptr %divisor, align 8, !dbg !65
  %rem10 = srem i64 %v8, %divisor9, !dbg !65
  store i64 %rem10, ptr %v, align 8, !dbg !65
  %divisor11 = load i64, ptr %divisor, align 8, !dbg !65
  %gt = icmp sgt i64 %divisor11, 1, !dbg !65
  %gt.i64 = zext i1 %gt to i64, !dbg !65
  %cond12 = trunc i64 %gt.i64 to i1, !dbg !65
  br i1 %cond12, label %then13, label %else14, !dbg !65

for.inc:                                          ; preds = %merge15
  %i.cur = load i64, ptr %i, align 8, !dbg !66
  %i.next = add i64 %i.cur, 1, !dbg !66
  store i64 %i.next, ptr %i, align 8, !dbg !66
  br label %for.cond, !dbg !66

for.end:                                          ; preds = %for.cond
  %result19 = load ptr, ptr %result, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %result19 to i64, !dbg !67
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  ret ptr %ret.ptr, !dbg !67

then13:                                           ; preds = %for.body
  %divisor16 = load i64, ptr %divisor, align 8, !dbg !66
  %div17 = sdiv i64 %divisor16, 16, !dbg !66
  store i64 %div17, ptr %divisor, align 8, !dbg !66
  br label %merge15, !dbg !66

else14:                                           ; preds = %for.body
  br label %merge15, !dbg !66

merge15:                                          ; preds = %else14, %then13
  %ifval18 = phi i64 [ %div17, %then13 ], [ 0, %else14 ], !dbg !66
  br label %for.inc, !dbg !66
}

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @crypto_hash256(ptr %0) !dbg !68 {
entry:
  %data = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %data, align 8, !dbg !67
  %data1 = load ptr, ptr %data, align 8, !dbg !78
  %v.i64 = ptrtoint ptr %data1 to i64, !dbg !78
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !78
  %call = call i64 @_crypto_fnv1a(ptr %a.ptr, i64 0), !dbg !78
  %h0 = alloca i64, align 8, !dbg !78
  store i64 %call, ptr %h0, align 8, !dbg !78
    #dbg_declare(ptr %h0, !70, !DIExpression(), !79)
  %data2 = load ptr, ptr %data, align 8, !dbg !80
  %v.i643 = ptrtoint ptr %data2 to i64, !dbg !80
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !80
  %call5 = call i64 @_crypto_fnv1a(ptr %a.ptr4, i64 2654435761), !dbg !80
  %h1 = alloca i64, align 8, !dbg !80
  store i64 %call5, ptr %h1, align 8, !dbg !80
    #dbg_declare(ptr %h1, !71, !DIExpression(), !81)
  %data6 = load ptr, ptr %data, align 8, !dbg !82
  %v.i647 = ptrtoint ptr %data6 to i64, !dbg !82
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !82
  %call9 = call i64 @_crypto_fnv1a(ptr %a.ptr8, i64 40503), !dbg !82
  %h2 = alloca i64, align 8, !dbg !82
  store i64 %call9, ptr %h2, align 8, !dbg !82
    #dbg_declare(ptr %h2, !72, !DIExpression(), !83)
  %data10 = load ptr, ptr %data, align 8, !dbg !84
  %v.i6411 = ptrtoint ptr %data10 to i64, !dbg !84
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !84
  %call13 = call i64 @_crypto_fnv1a(ptr %a.ptr12, i64 3266489917), !dbg !84
  %h3 = alloca i64, align 8, !dbg !84
  store i64 %call13, ptr %h3, align 8, !dbg !84
    #dbg_declare(ptr %h3, !73, !DIExpression(), !85)
  %call14 = call ptr @_crypto_i64_to_hex(i64 %call), !dbg !86
  %r.i64 = ptrtoint ptr %call14 to i64, !dbg !86
  %s0 = alloca i64, align 8, !dbg !86
  store i64 %r.i64, ptr %s0, align 8, !dbg !86
    #dbg_declare(ptr %s0, !74, !DIExpression(), !87)
  %call15 = call ptr @_crypto_i64_to_hex(i64 %call5), !dbg !88
  %r.i6416 = ptrtoint ptr %call15 to i64, !dbg !88
  %s1 = alloca i64, align 8, !dbg !88
  store i64 %r.i6416, ptr %s1, align 8, !dbg !88
    #dbg_declare(ptr %s1, !75, !DIExpression(), !89)
  %call17 = call ptr @_crypto_i64_to_hex(i64 %call9), !dbg !90
  %r.i6418 = ptrtoint ptr %call17 to i64, !dbg !90
  %s2 = alloca i64, align 8, !dbg !90
  store i64 %r.i6418, ptr %s2, align 8, !dbg !90
    #dbg_declare(ptr %s2, !76, !DIExpression(), !91)
  %call19 = call ptr @_crypto_i64_to_hex(i64 %call13), !dbg !92
  %r.i6420 = ptrtoint ptr %call19 to i64, !dbg !92
  %s3 = alloca i64, align 8, !dbg !92
  store i64 %r.i6420, ptr %s3, align 8, !dbg !92
    #dbg_declare(ptr %s3, !77, !DIExpression(), !93)
  %concat = call ptr @__vela_string_concat(i64 %r.i64, i64 %r.i6416), !dbg !94
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !94
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.i6418), !dbg !94
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !94
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 %r.i6420), !dbg !94
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !94
  %ret.ptr = inttoptr i64 %concat.i6424 to ptr, !dbg !94
  ret ptr %ret.ptr, !dbg !94
}

define ptr @crypto_hash_mac(ptr %0, ptr %1) !dbg !95 {
entry:
  %key = alloca ptr, align 8, !dbg !94
  store ptr %0, ptr %key, align 8, !dbg !94
  %message = alloca ptr, align 8, !dbg !94
  store ptr %1, ptr %message, align 8, !dbg !94
  %key1 = load ptr, ptr %key, align 8, !dbg !100
  %concat = call ptr @__vela_string_concat(ptr %key1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !100
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !100
  %message2 = load ptr, ptr %message, align 8, !dbg !100
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %message2), !dbg !100
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !100
  %inner_in = alloca i64, align 8, !dbg !100
  store i64 %concat.i644, ptr %inner_in, align 8, !dbg !100
    #dbg_declare(ptr %inner_in, !97, !DIExpression(), !101)
  %a.ptr = inttoptr i64 %concat.i644 to ptr, !dbg !102
  %call = call ptr @crypto_hash256(ptr %a.ptr), !dbg !102
  %r.i64 = ptrtoint ptr %call to i64, !dbg !102
  %inner_hash = alloca i64, align 8, !dbg !102
  store i64 %r.i64, ptr %inner_hash, align 8, !dbg !102
    #dbg_declare(ptr %inner_hash, !98, !DIExpression(), !103)
  %key5 = load ptr, ptr %key, align 8, !dbg !104
  %concat6 = call ptr @__vela_string_concat(ptr %key5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !104
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !104
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 %r.i64), !dbg !104
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !104
  %outer_in = alloca i64, align 8, !dbg !104
  store i64 %concat.i649, ptr %outer_in, align 8, !dbg !104
    #dbg_declare(ptr %outer_in, !99, !DIExpression(), !105)
  %a.ptr10 = inttoptr i64 %concat.i649 to ptr, !dbg !106
  %call11 = call ptr @crypto_hash256(ptr %a.ptr10), !dbg !106
  %r.i6412 = ptrtoint ptr %call11 to i64, !dbg !106
  %ret.ptr = inttoptr i64 %r.i6412 to ptr, !dbg !106
  ret ptr %ret.ptr, !dbg !106
}

define i64 @crypto_checksum(ptr %0) !dbg !107 {
entry:
  %data = alloca ptr, align 8, !dbg !106
  store ptr %0, ptr %data, align 8, !dbg !106
  %sum = alloca i64, align 8, !dbg !110
  store i64 0, ptr %sum, align 8, !dbg !110
    #dbg_declare(ptr %sum, !109, !DIExpression(), !111)
  %data1 = load ptr, ptr %data, align 8, !dbg !112
  %v.i64 = ptrtoint ptr %data1 to i64, !dbg !112
  %call = call i64 @len(i64 %v.i64), !dbg !112
  %i = alloca i64, align 8, !dbg !112
  store i64 0, ptr %i, align 8, !dbg !112
  br label %for.cond, !dbg !112

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !112
  %cmp = icmp slt i64 %i2, %call, !dbg !112
  br i1 %cmp, label %for.body, label %for.end, !dbg !112

for.body:                                         ; preds = %for.cond
  %sum3 = load i64, ptr %sum, align 8, !dbg !113
  %data4 = load ptr, ptr %data, align 8, !dbg !113
  %v.i645 = ptrtoint ptr %data4 to i64, !dbg !113
  %i6 = load i64, ptr %i, align 8, !dbg !113
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !113
  %add = add i64 %sum3, %chr, !dbg !113
  store i64 %add, ptr %sum, align 8, !dbg !113
  br label %for.inc, !dbg !113

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !113
  %i.next = add i64 %i.cur, 1, !dbg !113
  store i64 %i.next, ptr %i, align 8, !dbg !113
  br label %for.cond, !dbg !113

for.end:                                          ; preds = %for.cond
  %sum7 = load i64, ptr %sum, align 8, !dbg !114
  ret i64 %sum7, !dbg !114
}

define i64 @crypto_verify_checksum(ptr %0, i64 %1) !dbg !115 {
entry:
  %data = alloca ptr, align 8, !dbg !114
  store ptr %0, ptr %data, align 8, !dbg !114
  %expected = alloca i64, align 8, !dbg !114
  store i64 %1, ptr %expected, align 8, !dbg !114
  %data1 = load ptr, ptr %data, align 8, !dbg !118
  %v.i64 = ptrtoint ptr %data1 to i64, !dbg !118
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !118
  %call = call i64 @crypto_checksum(ptr %a.ptr), !dbg !118
  %actual = alloca i64, align 8, !dbg !118
  store i64 %call, ptr %actual, align 8, !dbg !118
    #dbg_declare(ptr %actual, !117, !DIExpression(), !119)
  %expected2 = load i64, ptr %expected, align 8, !dbg !118
  %eq = icmp eq i64 %call, %expected2, !dbg !118
  %eq.i64 = zext i1 %eq to i64, !dbg !118
  %cond = trunc i64 %eq.i64 to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

then:                                             ; preds = %entry
  ret i64 1, !dbg !120

else:                                             ; preds = %entry
  br label %merge, !dbg !120

merge:                                            ; preds = %else
  ret i64 0, !dbg !121
}

define i64 @crypto_hash_combine(i64 %0, i64 %1) !dbg !122 {
entry:
  %h1 = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %h1, align 8, !dbg !121
  %h2 = alloca i64, align 8, !dbg !121
  store i64 %1, ptr %h2, align 8, !dbg !121
  %result = alloca i64, align 8, !dbg !125
  %h11 = load i64, ptr %h1, align 8, !dbg !125
  %mul = mul i64 %h11, 1099511628211, !dbg !125
  store i64 %mul, ptr %result, align 8, !dbg !125
    #dbg_declare(ptr %result, !124, !DIExpression(), !126)
  %result2 = load i64, ptr %result, align 8, !dbg !127
  %h23 = load i64, ptr %h2, align 8, !dbg !127
  %xor = xor i64 %result2, %h23, !dbg !127
  store i64 %xor, ptr %result, align 8, !dbg !127
  %result4 = load i64, ptr %result, align 8, !dbg !127
  %lt = icmp slt i64 %result4, 0, !dbg !127
  %lt.i64 = zext i1 %lt to i64, !dbg !127
  %cond = trunc i64 %lt.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  %result5 = load i64, ptr %result, align 8, !dbg !128
  %sub = sub i64 0, %result5, !dbg !128
  store i64 %sub, ptr %result, align 8, !dbg !128
  br label %merge, !dbg !128

else:                                             ; preds = %entry
  br label %merge, !dbg !128

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !128
  %result6 = load i64, ptr %result, align 8, !dbg !129
  ret i64 %result6, !dbg !129
}

define i64 @crypto_constant_time_eq(ptr %0, ptr %1) !dbg !130 {
entry:
  %a = alloca ptr, align 8, !dbg !129
  store ptr %0, ptr %a, align 8, !dbg !129
  %b = alloca ptr, align 8, !dbg !129
  store ptr %1, ptr %b, align 8, !dbg !129
  %diff = alloca i64, align 8, !dbg !139
  store i64 0, ptr %diff, align 8, !dbg !139
    #dbg_declare(ptr %diff, !132, !DIExpression(), !140)
  %a1 = load ptr, ptr %a, align 8, !dbg !141
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !141
  %call = call i64 @len(i64 %v.i64), !dbg !141
  %alen = alloca i64, align 8, !dbg !141
  store i64 %call, ptr %alen, align 8, !dbg !141
    #dbg_declare(ptr %alen, !133, !DIExpression(), !142)
  %b2 = load ptr, ptr %b, align 8, !dbg !143
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !143
  %call4 = call i64 @len(i64 %v.i643), !dbg !143
  %blen = alloca i64, align 8, !dbg !143
  store i64 %call4, ptr %blen, align 8, !dbg !143
    #dbg_declare(ptr %blen, !134, !DIExpression(), !144)
  %ne = icmp ne i64 %call, %call4, !dbg !143
  %ne.i64 = zext i1 %ne to i64, !dbg !143
  %cond = trunc i64 %ne.i64 to i1, !dbg !143
  br i1 %cond, label %then, label %else, !dbg !143

then:                                             ; preds = %entry
  store i64 1, ptr %diff, align 8, !dbg !145
  br label %merge, !dbg !145

else:                                             ; preds = %entry
  br label %merge, !dbg !145

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !145
  %cmp_len = alloca i64, align 8, !dbg !146
  store i64 %call, ptr %cmp_len, align 8, !dbg !146
    #dbg_declare(ptr %cmp_len, !135, !DIExpression(), !147)
  %cmp_len5 = load i64, ptr %cmp_len, align 8, !dbg !146
  %lt = icmp slt i64 %call4, %cmp_len5, !dbg !146
  %lt.i64 = zext i1 %lt to i64, !dbg !146
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !146
  br i1 %cond6, label %then7, label %else8, !dbg !146

then7:                                            ; preds = %merge
  store i64 %call4, ptr %cmp_len, align 8, !dbg !148
  br label %merge9, !dbg !148

else8:                                            ; preds = %merge
  br label %merge9, !dbg !148

merge9:                                           ; preds = %else8, %then7
  %ifval10 = phi i64 [ %call4, %then7 ], [ 0, %else8 ], !dbg !148
  %cmp_len11 = load i64, ptr %cmp_len, align 8, !dbg !149
  %i = alloca i64, align 8, !dbg !149
  store i64 0, ptr %i, align 8, !dbg !149
  br label %for.cond, !dbg !149

for.cond:                                         ; preds = %for.inc, %merge9
  %i12 = load i64, ptr %i, align 8, !dbg !149
  %cmp = icmp slt i64 %i12, %cmp_len11, !dbg !149
  br i1 %cmp, label %for.body, label %for.end, !dbg !149

for.body:                                         ; preds = %for.cond
  %a13 = load ptr, ptr %a, align 8, !dbg !150
  %v.i6414 = ptrtoint ptr %a13 to i64, !dbg !150
  %i15 = load i64, ptr %i, align 8, !dbg !150
  %chr = call i64 @byte_at(i64 %v.i6414, i64 %i15), !dbg !150
  %ab = alloca i64, align 8, !dbg !150
  store i64 %chr, ptr %ab, align 8, !dbg !150
    #dbg_declare(ptr %ab, !136, !DIExpression(), !151)
  %b16 = load ptr, ptr %b, align 8, !dbg !152
  %v.i6417 = ptrtoint ptr %b16 to i64, !dbg !152
  %i18 = load i64, ptr %i, align 8, !dbg !152
  %chr19 = call i64 @byte_at(i64 %v.i6417, i64 %i18), !dbg !152
  %bb = alloca i64, align 8, !dbg !152
  store i64 %chr19, ptr %bb, align 8, !dbg !152
    #dbg_declare(ptr %bb, !137, !DIExpression(), !153)
  %xor = xor i64 %chr, %chr19, !dbg !154
  %xor_val = alloca i64, align 8, !dbg !154
  store i64 %xor, ptr %xor_val, align 8, !dbg !154
    #dbg_declare(ptr %xor_val, !138, !DIExpression(), !155)
  %diff20 = load i64, ptr %diff, align 8, !dbg !156
  %or = or i64 %diff20, %xor, !dbg !156
  store i64 %or, ptr %diff, align 8, !dbg !156
  br label %for.inc, !dbg !156

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !156
  %i.next = add i64 %i.cur, 1, !dbg !156
  store i64 %i.next, ptr %i, align 8, !dbg !156
  br label %for.cond, !dbg !156

for.end:                                          ; preds = %for.cond
  %diff21 = load i64, ptr %diff, align 8, !dbg !156
  %eq = icmp eq i64 %diff21, 0, !dbg !156
  %eq.i64 = zext i1 %eq to i64, !dbg !156
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !156
  br i1 %cond22, label %then23, label %else24, !dbg !156

then23:                                           ; preds = %for.end
  ret i64 1, !dbg !157

else24:                                           ; preds = %for.end
  br label %merge25, !dbg !157

merge25:                                          ; preds = %else24
  ret i64 0, !dbg !158
}

define i64 @crypto_constant_time_select(i64 %0, i64 %1, i64 %2) !dbg !159 {
entry:
  %cond = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %cond, align 8, !dbg !158
  %a = alloca i64, align 8, !dbg !158
  store i64 %1, ptr %a, align 8, !dbg !158
  %b = alloca i64, align 8, !dbg !158
  store i64 %2, ptr %b, align 8, !dbg !158
  %cond1 = load i64, ptr %cond, align 8, !dbg !160
  %a2 = load i64, ptr %a, align 8, !dbg !160
  %mul = mul i64 %cond1, %a2, !dbg !160
  %cond3 = load i64, ptr %cond, align 8, !dbg !160
  %sub = sub i64 1, %cond3, !dbg !160
  %b4 = load i64, ptr %b, align 8, !dbg !160
  %mul5 = mul i64 %sub, %b4, !dbg !160
  %add = add i64 %mul, %mul5, !dbg !160
  ret i64 %add, !dbg !160
}

define ptr @crypto_hex_encode(i64 %0) !dbg !161 {
entry:
  %value = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %value, align 8, !dbg !160
  %value1 = load i64, ptr %value, align 8, !dbg !162
  %call = call ptr @_crypto_i64_to_hex(i64 %value1), !dbg !162
  %r.i64 = ptrtoint ptr %call to i64, !dbg !162
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !162
  ret ptr %ret.ptr, !dbg !162
}

define i64 @crypto_hex_decode(ptr %0) !dbg !163 {
entry:
  %hex = alloca ptr, align 8, !dbg !162
  store ptr %0, ptr %hex, align 8, !dbg !162
  %result = alloca i64, align 8, !dbg !168
  store i64 0, ptr %result, align 8, !dbg !168
    #dbg_declare(ptr %result, !165, !DIExpression(), !169)
  %hex1 = load ptr, ptr %hex, align 8, !dbg !170
  %v.i64 = ptrtoint ptr %hex1 to i64, !dbg !170
  %call = call i64 @len(i64 %v.i64), !dbg !170
  %i = alloca i64, align 8, !dbg !170
  store i64 0, ptr %i, align 8, !dbg !170
  br label %for.cond, !dbg !170

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !170
  %cmp = icmp slt i64 %i2, %call, !dbg !170
  br i1 %cmp, label %for.body, label %for.end, !dbg !170

for.body:                                         ; preds = %for.cond
  %hex3 = load ptr, ptr %hex, align 8, !dbg !171
  %v.i644 = ptrtoint ptr %hex3 to i64, !dbg !171
  %i5 = load i64, ptr %i, align 8, !dbg !171
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !171
  %b = alloca i64, align 8, !dbg !171
  store i64 %chr, ptr %b, align 8, !dbg !171
    #dbg_declare(ptr %b, !166, !DIExpression(), !172)
  %call6 = call i64 @_crypto_hex_val(i64 %chr), !dbg !173
  %nibble = alloca i64, align 8, !dbg !173
  store i64 %call6, ptr %nibble, align 8, !dbg !173
    #dbg_declare(ptr %nibble, !167, !DIExpression(), !174)
  %ge = icmp sge i64 %call6, 0, !dbg !173
  %ge.i64 = zext i1 %ge to i64, !dbg !173
  %cond = trunc i64 %ge.i64 to i1, !dbg !173
  br i1 %cond, label %then, label %else, !dbg !173

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !175
  %i.next = add i64 %i.cur, 1, !dbg !175
  store i64 %i.next, ptr %i, align 8, !dbg !175
  br label %for.cond, !dbg !175

for.end:                                          ; preds = %for.cond
  %result8 = load i64, ptr %result, align 8, !dbg !176
  ret i64 %result8, !dbg !176

then:                                             ; preds = %for.body
  %result7 = load i64, ptr %result, align 8, !dbg !175
  %mul = mul i64 %result7, 16, !dbg !175
  %add = add i64 %mul, %call6, !dbg !175
  store i64 %add, ptr %result, align 8, !dbg !175
  br label %merge, !dbg !175

else:                                             ; preds = %for.body
  br label %merge, !dbg !175

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !175
  br label %for.inc, !dbg !175
}

define ptr @crypto_xor_bytes(ptr %0, ptr %1) !dbg !177 {
entry:
  %a = alloca ptr, align 8, !dbg !176
  store ptr %0, ptr %a, align 8, !dbg !176
  %b = alloca ptr, align 8, !dbg !176
  store ptr %1, ptr %b, align 8, !dbg !176
  %result = alloca ptr, align 8, !dbg !185
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !185
    #dbg_declare(ptr %result, !179, !DIExpression(), !186)
  %cmp_len = alloca i64, align 8, !dbg !187
  %a1 = load ptr, ptr %a, align 8, !dbg !187
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !187
  %call = call i64 @len(i64 %v.i64), !dbg !187
  store i64 %call, ptr %cmp_len, align 8, !dbg !187
    #dbg_declare(ptr %cmp_len, !180, !DIExpression(), !188)
  %b2 = load ptr, ptr %b, align 8, !dbg !187
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !187
  %call4 = call i64 @len(i64 %v.i643), !dbg !187
  %cmp_len5 = load i64, ptr %cmp_len, align 8, !dbg !187
  %lt = icmp slt i64 %call4, %cmp_len5, !dbg !187
  %lt.i64 = zext i1 %lt to i64, !dbg !187
  %cond = trunc i64 %lt.i64 to i1, !dbg !187
  br i1 %cond, label %then, label %else, !dbg !187

then:                                             ; preds = %entry
  %b6 = load ptr, ptr %b, align 8, !dbg !189
  %v.i647 = ptrtoint ptr %b6 to i64, !dbg !189
  %call8 = call i64 @len(i64 %v.i647), !dbg !189
  store i64 %call8, ptr %cmp_len, align 8, !dbg !189
  br label %merge, !dbg !189

else:                                             ; preds = %entry
  br label %merge, !dbg !189

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ 0, %else ], !dbg !189
  %cmp_len9 = load i64, ptr %cmp_len, align 8, !dbg !190
  %i = alloca i64, align 8, !dbg !190
  store i64 0, ptr %i, align 8, !dbg !190
  br label %for.cond, !dbg !190

for.cond:                                         ; preds = %for.inc, %merge
  %i10 = load i64, ptr %i, align 8, !dbg !190
  %cmp = icmp slt i64 %i10, %cmp_len9, !dbg !190
  br i1 %cmp, label %for.body, label %for.end, !dbg !190

for.body:                                         ; preds = %for.cond
  %a11 = load ptr, ptr %a, align 8, !dbg !191
  %v.i6412 = ptrtoint ptr %a11 to i64, !dbg !191
  %i13 = load i64, ptr %i, align 8, !dbg !191
  %chr = call i64 @byte_at(i64 %v.i6412, i64 %i13), !dbg !191
  %call14 = call i64 @_crypto_hex_val(i64 %chr), !dbg !191
  %av = alloca i64, align 8, !dbg !191
  store i64 %call14, ptr %av, align 8, !dbg !191
    #dbg_declare(ptr %av, !181, !DIExpression(), !192)
  %b15 = load ptr, ptr %b, align 8, !dbg !193
  %v.i6416 = ptrtoint ptr %b15 to i64, !dbg !193
  %i17 = load i64, ptr %i, align 8, !dbg !193
  %chr18 = call i64 @byte_at(i64 %v.i6416, i64 %i17), !dbg !193
  %call19 = call i64 @_crypto_hex_val(i64 %chr18), !dbg !193
  %bv = alloca i64, align 8, !dbg !193
  store i64 %call19, ptr %bv, align 8, !dbg !193
    #dbg_declare(ptr %bv, !182, !DIExpression(), !194)
  %ge = icmp sge i64 %call14, 0, !dbg !193
  %ge.i64 = zext i1 %ge to i64, !dbg !193
  %cond20 = trunc i64 %ge.i64 to i1, !dbg !193
  br i1 %cond20, label %then21, label %else22, !dbg !193

for.inc:                                          ; preds = %merge23
  %i.cur = load i64, ptr %i, align 8, !dbg !195
  %i.next = add i64 %i.cur, 1, !dbg !195
  store i64 %i.next, ptr %i, align 8, !dbg !195
  br label %for.cond, !dbg !195

for.end:                                          ; preds = %for.cond
  %result34 = load ptr, ptr %result, align 8, !dbg !196
  %v.i6435 = ptrtoint ptr %result34 to i64, !dbg !196
  %ret.ptr = inttoptr i64 %v.i6435 to ptr, !dbg !196
  ret ptr %ret.ptr, !dbg !196

then21:                                           ; preds = %for.body
  %ge24 = icmp sge i64 %call19, 0, !dbg !193
  %ge.i6425 = zext i1 %ge24 to i64, !dbg !193
  %cond26 = trunc i64 %ge.i6425 to i1, !dbg !193
  br i1 %cond26, label %then27, label %else28, !dbg !193

else22:                                           ; preds = %for.body
  br label %merge23, !dbg !195

merge23:                                          ; preds = %else22, %merge29
  %ifval33 = phi i64 [ %ifval32, %merge29 ], [ 0, %else22 ], !dbg !195
  br label %for.inc, !dbg !195

then27:                                           ; preds = %then21
  %xor = xor i64 %call14, %call19, !dbg !197
  %xor_val = alloca i64, align 8, !dbg !197
  store i64 %xor, ptr %xor_val, align 8, !dbg !197
    #dbg_declare(ptr %xor_val, !183, !DIExpression(), !198)
  %rem = srem i64 %xor, 16, !dbg !199
  %call30 = call ptr @_crypto_hex_nibble(i64 %rem), !dbg !199
  %r.i64 = ptrtoint ptr %call30 to i64, !dbg !199
  %ch = alloca i64, align 8, !dbg !199
  store i64 %r.i64, ptr %ch, align 8, !dbg !199
    #dbg_declare(ptr %ch, !184, !DIExpression(), !200)
  %result31 = load ptr, ptr %result, align 8, !dbg !195
  %concat = call ptr @__vela_string_concat(ptr %result31, i64 %r.i64), !dbg !195
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !195
  store i64 %concat.i64, ptr %result, align 8, !dbg !195
  br label %merge29, !dbg !195

else28:                                           ; preds = %then21
  br label %merge29, !dbg !195

merge29:                                          ; preds = %else28, %then27
  %ifval32 = phi i64 [ %concat.i64, %then27 ], [ 0, %else28 ], !dbg !195
  br label %merge23, !dbg !195
}

define i64 @crypto_random_seed(i64 %0) !dbg !201 {
entry:
  %input = alloca i64, align 8, !dbg !196
  store i64 %0, ptr %input, align 8, !dbg !196
  %seed = alloca i64, align 8, !dbg !204
  %input1 = load i64, ptr %input, align 8, !dbg !204
  %mul = mul i64 %input1, 2654435761, !dbg !204
  store i64 %mul, ptr %seed, align 8, !dbg !204
    #dbg_declare(ptr %seed, !203, !DIExpression(), !205)
  %seed2 = load i64, ptr %seed, align 8, !dbg !206
  %input3 = load i64, ptr %input, align 8, !dbg !206
  %add = add i64 %input3, 7046029254386353131, !dbg !206
  %xor = xor i64 %seed2, %add, !dbg !206
  store i64 %xor, ptr %seed, align 8, !dbg !206
  %seed4 = load i64, ptr %seed, align 8, !dbg !206
  %lt = icmp slt i64 %seed4, 0, !dbg !206
  %lt.i64 = zext i1 %lt to i64, !dbg !206
  %cond = trunc i64 %lt.i64 to i1, !dbg !206
  br i1 %cond, label %then, label %else, !dbg !206

then:                                             ; preds = %entry
  %seed5 = load i64, ptr %seed, align 8, !dbg !207
  %sub = sub i64 0, %seed5, !dbg !207
  store i64 %sub, ptr %seed, align 8, !dbg !207
  br label %merge, !dbg !207

else:                                             ; preds = %entry
  br label %merge, !dbg !207

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !207
  %seed6 = load i64, ptr %seed, align 8, !dbg !207
  %eq = icmp eq i64 %seed6, 0, !dbg !207
  %eq.i64 = zext i1 %eq to i64, !dbg !207
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !207
  br i1 %cond7, label %then8, label %else9, !dbg !207

then8:                                            ; preds = %merge
  store i64 1, ptr %seed, align 8, !dbg !208
  br label %merge10, !dbg !208

else9:                                            ; preds = %merge
  br label %merge10, !dbg !208

merge10:                                          ; preds = %else9, %then8
  %ifval11 = phi i64 [ 1, %then8 ], [ 0, %else9 ], !dbg !208
  %seed12 = load i64, ptr %seed, align 8, !dbg !209
  ret i64 %seed12, !dbg !209
}

define i64 @crypto_random_next(i64 %0) !dbg !210 {
entry:
  %state = alloca i64, align 8, !dbg !209
  store i64 %0, ptr %state, align 8, !dbg !209
  %next = alloca i64, align 8, !dbg !213
  %state1 = load i64, ptr %state, align 8, !dbg !213
  %mul = mul i64 %state1, 6364136223846793005, !dbg !213
  %add = add i64 %mul, 1442695040888963407, !dbg !213
  store i64 %add, ptr %next, align 8, !dbg !213
    #dbg_declare(ptr %next, !212, !DIExpression(), !214)
  %next2 = load i64, ptr %next, align 8, !dbg !213
  %lt = icmp slt i64 %next2, 0, !dbg !213
  %lt.i64 = zext i1 %lt to i64, !dbg !213
  %cond = trunc i64 %lt.i64 to i1, !dbg !213
  br i1 %cond, label %then, label %else, !dbg !213

then:                                             ; preds = %entry
  %next3 = load i64, ptr %next, align 8, !dbg !215
  %sub = sub i64 0, %next3, !dbg !215
  store i64 %sub, ptr %next, align 8, !dbg !215
  br label %merge, !dbg !215

else:                                             ; preds = %entry
  br label %merge, !dbg !215

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !215
  %next4 = load i64, ptr %next, align 8, !dbg !215
  %eq = icmp eq i64 %next4, 0, !dbg !215
  %eq.i64 = zext i1 %eq to i64, !dbg !215
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !215
  br i1 %cond5, label %then6, label %else7, !dbg !215

then6:                                            ; preds = %merge
  store i64 1, ptr %next, align 8, !dbg !216
  br label %merge8, !dbg !216

else7:                                            ; preds = %merge
  br label %merge8, !dbg !216

merge8:                                           ; preds = %else7, %then6
  %ifval9 = phi i64 [ 1, %then6 ], [ 0, %else7 ], !dbg !216
  %next10 = load i64, ptr %next, align 8, !dbg !217
  ret i64 %next10, !dbg !217
}

define i64 @crypto_random_range(i64 %0, i64 %1, i64 %2) !dbg !218 {
entry:
  %state = alloca i64, align 8, !dbg !217
  store i64 %0, ptr %state, align 8, !dbg !217
  %min = alloca i64, align 8, !dbg !217
  store i64 %1, ptr %min, align 8, !dbg !217
  %max = alloca i64, align 8, !dbg !217
  store i64 %2, ptr %max, align 8, !dbg !217
  %max1 = load i64, ptr %max, align 8, !dbg !217
  %min2 = load i64, ptr %min, align 8, !dbg !217
  %le = icmp sle i64 %max1, %min2, !dbg !217
  %le.i64 = zext i1 %le to i64, !dbg !217
  %cond = trunc i64 %le.i64 to i1, !dbg !217
  br i1 %cond, label %then, label %else, !dbg !217

then:                                             ; preds = %entry
  %min3 = load i64, ptr %min, align 8, !dbg !222
  ret i64 %min3, !dbg !222

else:                                             ; preds = %entry
  br label %merge, !dbg !222

merge:                                            ; preds = %else
  %max4 = load i64, ptr %max, align 8, !dbg !223
  %min5 = load i64, ptr %min, align 8, !dbg !223
  %sub = sub i64 %max4, %min5, !dbg !223
  %range = alloca i64, align 8, !dbg !223
  store i64 %sub, ptr %range, align 8, !dbg !223
    #dbg_declare(ptr %range, !220, !DIExpression(), !224)
  %state6 = load i64, ptr %state, align 8, !dbg !225
  %call = call i64 @crypto_random_next(i64 %state6), !dbg !225
  %next = alloca i64, align 8, !dbg !225
  store i64 %call, ptr %next, align 8, !dbg !225
    #dbg_declare(ptr %next, !221, !DIExpression(), !226)
  %min7 = load i64, ptr %min, align 8, !dbg !227
  %rem = srem i64 %call, %sub, !dbg !227
  %add = add i64 %min7, %rem, !dbg !227
  ret i64 %add, !dbg !227
}

define ptr @crypto_token_generate(i64 %0, i64 %1) !dbg !228 {
entry:
  %seed = alloca i64, align 8, !dbg !227
  store i64 %0, ptr %seed, align 8, !dbg !227
  %length = alloca i64, align 8, !dbg !227
  store i64 %1, ptr %length, align 8, !dbg !227
  %result = alloca ptr, align 8, !dbg !234
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !234
    #dbg_declare(ptr %result, !230, !DIExpression(), !235)
  %state = alloca i64, align 8, !dbg !236
  %seed1 = load i64, ptr %seed, align 8, !dbg !236
  %call = call i64 @crypto_random_seed(i64 %seed1), !dbg !236
  store i64 %call, ptr %state, align 8, !dbg !236
    #dbg_declare(ptr %state, !231, !DIExpression(), !237)
  %length2 = load i64, ptr %length, align 8, !dbg !238
  %i = alloca i64, align 8, !dbg !238
  store i64 0, ptr %i, align 8, !dbg !238
  br label %for.cond, !dbg !238

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !238
  %cmp = icmp slt i64 %i3, %length2, !dbg !238
  br i1 %cmp, label %for.body, label %for.end, !dbg !238

for.body:                                         ; preds = %for.cond
  %state4 = load i64, ptr %state, align 8, !dbg !239
  %call5 = call i64 @crypto_random_next(i64 %state4), !dbg !239
  store i64 %call5, ptr %state, align 8, !dbg !239
  %state6 = load i64, ptr %state, align 8, !dbg !240
  %rem = srem i64 %state6, 16, !dbg !240
  %nibble = alloca i64, align 8, !dbg !240
  store i64 %rem, ptr %nibble, align 8, !dbg !240
    #dbg_declare(ptr %nibble, !232, !DIExpression(), !241)
  %call7 = call ptr @_crypto_hex_nibble(i64 %rem), !dbg !242
  %r.i64 = ptrtoint ptr %call7 to i64, !dbg !242
  %ch = alloca i64, align 8, !dbg !242
  store i64 %r.i64, ptr %ch, align 8, !dbg !242
    #dbg_declare(ptr %ch, !233, !DIExpression(), !243)
  %result8 = load ptr, ptr %result, align 8, !dbg !244
  %concat = call ptr @__vela_string_concat(ptr %result8, i64 %r.i64), !dbg !244
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !244
  store i64 %concat.i64, ptr %result, align 8, !dbg !244
  br label %for.inc, !dbg !244

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !244
  %i.next = add i64 %i.cur, 1, !dbg !244
  store i64 %i.next, ptr %i, align 8, !dbg !244
  br label %for.cond, !dbg !244

for.end:                                          ; preds = %for.cond
  %result9 = load ptr, ptr %result, align 8, !dbg !245
  %v.i64 = ptrtoint ptr %result9 to i64, !dbg !245
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !245
  ret ptr %ret.ptr, !dbg !245
}

define ptr @crypto_derive_key(ptr %0, ptr %1, i64 %2) !dbg !246 {
entry:
  %password = alloca ptr, align 8, !dbg !245
  store ptr %0, ptr %password, align 8, !dbg !245
  %salt = alloca ptr, align 8, !dbg !245
  store ptr %1, ptr %salt, align 8, !dbg !245
  %iterations = alloca i64, align 8, !dbg !245
  store i64 %2, ptr %iterations, align 8, !dbg !245
  %password1 = load ptr, ptr %password, align 8, !dbg !252
  %salt2 = load ptr, ptr %salt, align 8, !dbg !252
  %concat = call ptr @__vela_string_concat(ptr %password1, ptr %salt2), !dbg !252
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !252
  %first_in = alloca i64, align 8, !dbg !252
  store i64 %concat.i64, ptr %first_in, align 8, !dbg !252
    #dbg_declare(ptr %first_in, !248, !DIExpression(), !253)
  %current = alloca ptr, align 8, !dbg !254
  %a.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !254
  %call = call ptr @crypto_hash256(ptr %a.ptr), !dbg !254
  %r.i64 = ptrtoint ptr %call to i64, !dbg !254
  store i64 %r.i64, ptr %current, align 8, !dbg !254
    #dbg_declare(ptr %current, !249, !DIExpression(), !255)
  %remaining = alloca i64, align 8, !dbg !256
  %iterations3 = load i64, ptr %iterations, align 8, !dbg !256
  %sub = sub i64 %iterations3, 1, !dbg !256
  store i64 %sub, ptr %remaining, align 8, !dbg !256
    #dbg_declare(ptr %remaining, !250, !DIExpression(), !257)
  %remaining4 = load i64, ptr %remaining, align 8, !dbg !256
  %lt = icmp slt i64 %remaining4, 0, !dbg !256
  %lt.i64 = zext i1 %lt to i64, !dbg !256
  %cond = trunc i64 %lt.i64 to i1, !dbg !256
  br i1 %cond, label %then, label %else, !dbg !256

then:                                             ; preds = %entry
  store i64 0, ptr %remaining, align 8, !dbg !258
  br label %merge, !dbg !258

else:                                             ; preds = %entry
  br label %merge, !dbg !258

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !258
  %remaining5 = load i64, ptr %remaining, align 8, !dbg !259
  %i = alloca i64, align 8, !dbg !259
  store i64 0, ptr %i, align 8, !dbg !259
  br label %for.cond, !dbg !259

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !259
  %cmp = icmp slt i64 %i6, %remaining5, !dbg !259
  br i1 %cmp, label %for.body, label %for.end, !dbg !259

for.body:                                         ; preds = %for.cond
  %current7 = load ptr, ptr %current, align 8, !dbg !260
  %salt8 = load ptr, ptr %salt, align 8, !dbg !260
  %concat9 = call ptr @__vela_string_concat(ptr %current7, ptr %salt8), !dbg !260
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !260
  %next_in = alloca i64, align 8, !dbg !260
  store i64 %concat.i6410, ptr %next_in, align 8, !dbg !260
    #dbg_declare(ptr %next_in, !251, !DIExpression(), !261)
  %a.ptr11 = inttoptr i64 %concat.i6410 to ptr, !dbg !262
  %call12 = call ptr @crypto_hash256(ptr %a.ptr11), !dbg !262
  %r.i6413 = ptrtoint ptr %call12 to i64, !dbg !262
  store i64 %r.i6413, ptr %current, align 8, !dbg !262
  br label %for.inc, !dbg !262

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !262
  %i.next = add i64 %i.cur, 1, !dbg !262
  store i64 %i.next, ptr %i, align 8, !dbg !262
  br label %for.cond, !dbg !262

for.end:                                          ; preds = %for.cond
  %current14 = load ptr, ptr %current, align 8, !dbg !263
  %v.i64 = ptrtoint ptr %current14 to i64, !dbg !263
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !263
  ret ptr %ret.ptr, !dbg !263
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/crypto.vl", directory: ".")
!2 = distinct !DISubprogram(name: "_crypto_hex_nibble", linkageName: "_crypto_hex_nibble", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 13, column: 19, scope: !2)
!6 = !DILocation(line: 14, column: 19, scope: !2)
!7 = !DILocation(line: 15, column: 19, scope: !2)
!8 = !DILocation(line: 16, column: 19, scope: !2)
!9 = !DILocation(line: 17, column: 19, scope: !2)
!10 = !DILocation(line: 18, column: 19, scope: !2)
!11 = !DILocation(line: 19, column: 19, scope: !2)
!12 = !DILocation(line: 20, column: 19, scope: !2)
!13 = !DILocation(line: 21, column: 19, scope: !2)
!14 = !DILocation(line: 22, column: 19, scope: !2)
!15 = !DILocation(line: 23, column: 20, scope: !2)
!16 = !DILocation(line: 24, column: 20, scope: !2)
!17 = !DILocation(line: 25, column: 20, scope: !2)
!18 = !DILocation(line: 26, column: 20, scope: !2)
!19 = !DILocation(line: 27, column: 20, scope: !2)
!20 = !DILocation(line: 28, column: 20, scope: !2)
!21 = !DILocation(line: 29, column: 5, scope: !2)
!22 = distinct !DISubprogram(name: "_crypto_hex_val", linkageName: "_crypto_hex_val", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 37, column: 22, scope: !22)
!24 = !DILocation(line: 41, column: 23, scope: !22)
!25 = !DILocation(line: 45, column: 22, scope: !22)
!26 = !DILocation(line: 47, column: 5, scope: !22)
!27 = distinct !DISubprogram(name: "_crypto_fnv1a", linkageName: "_crypto_fnv1a", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29, !31}
!29 = !DILocalVariable(name: "h", scope: !27, file: !1, line: 55, type: !30)
!30 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!31 = !DILocalVariable(name: "b", scope: !27, file: !1, line: 58, type: !30)
!32 = !DILocation(line: 55, column: 5, scope: !27)
!33 = !DILocation(line: 55, scope: !27)
!34 = !DILocation(line: 56, column: 7, scope: !27)
!35 = !DILocation(line: 57, column: 5, scope: !27)
!36 = !DILocation(line: 58, column: 9, scope: !27)
!37 = !DILocation(line: 58, scope: !27)
!38 = !DILocation(line: 59, column: 11, scope: !27)
!39 = !DILocation(line: 60, column: 11, scope: !27)
!40 = !DILocation(line: 63, column: 11, scope: !27)
!41 = !DILocation(line: 65, column: 5, scope: !27)
!42 = distinct !DISubprogram(name: "_crypto_i64_to_hex", linkageName: "_crypto_i64_to_hex", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45, !46, !47, !48, !49}
!44 = !DILocalVariable(name: "v", scope: !42, file: !1, line: 72, type: !30)
!45 = !DILocalVariable(name: "result", scope: !42, file: !1, line: 74, type: !30)
!46 = !DILocalVariable(name: "divisor", scope: !42, file: !1, line: 76, type: !30)
!47 = !DILocalVariable(name: "digit", scope: !42, file: !1, line: 78, type: !30)
!48 = !DILocalVariable(name: "nibble", scope: !42, file: !1, line: 79, type: !30)
!49 = !DILocalVariable(name: "ch", scope: !42, file: !1, line: 80, type: !30)
!50 = !DILocation(line: 72, column: 5, scope: !42)
!51 = !DILocation(line: 72, scope: !42)
!52 = !DILocation(line: 73, column: 18, scope: !42)
!53 = !DILocation(line: 74, column: 5, scope: !42)
!54 = !DILocation(line: 74, scope: !42)
!55 = !DILocation(line: 76, column: 5, scope: !42)
!56 = !DILocation(line: 76, scope: !42)
!57 = !DILocation(line: 77, column: 5, scope: !42)
!58 = !DILocation(line: 78, column: 9, scope: !42)
!59 = !DILocation(line: 78, scope: !42)
!60 = !DILocation(line: 79, column: 9, scope: !42)
!61 = !DILocation(line: 79, scope: !42)
!62 = !DILocation(line: 80, column: 9, scope: !42)
!63 = !DILocation(line: 80, scope: !42)
!64 = !DILocation(line: 81, column: 16, scope: !42)
!65 = !DILocation(line: 82, column: 11, scope: !42)
!66 = !DILocation(line: 84, column: 21, scope: !42)
!67 = !DILocation(line: 87, column: 5, scope: !42)
!68 = distinct !DISubprogram(name: "crypto_hash256", linkageName: "crypto_hash256", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70, !71, !72, !73, !74, !75, !76, !77}
!70 = !DILocalVariable(name: "h0", scope: !68, file: !1, line: 98, type: !30)
!71 = !DILocalVariable(name: "h1", scope: !68, file: !1, line: 99, type: !30)
!72 = !DILocalVariable(name: "h2", scope: !68, file: !1, line: 100, type: !30)
!73 = !DILocalVariable(name: "h3", scope: !68, file: !1, line: 101, type: !30)
!74 = !DILocalVariable(name: "s0", scope: !68, file: !1, line: 102, type: !30)
!75 = !DILocalVariable(name: "s1", scope: !68, file: !1, line: 103, type: !30)
!76 = !DILocalVariable(name: "s2", scope: !68, file: !1, line: 104, type: !30)
!77 = !DILocalVariable(name: "s3", scope: !68, file: !1, line: 105, type: !30)
!78 = !DILocation(line: 98, column: 5, scope: !68)
!79 = !DILocation(line: 98, scope: !68)
!80 = !DILocation(line: 99, column: 5, scope: !68)
!81 = !DILocation(line: 99, scope: !68)
!82 = !DILocation(line: 100, column: 5, scope: !68)
!83 = !DILocation(line: 100, scope: !68)
!84 = !DILocation(line: 101, column: 5, scope: !68)
!85 = !DILocation(line: 101, scope: !68)
!86 = !DILocation(line: 102, column: 5, scope: !68)
!87 = !DILocation(line: 102, scope: !68)
!88 = !DILocation(line: 103, column: 5, scope: !68)
!89 = !DILocation(line: 103, scope: !68)
!90 = !DILocation(line: 104, column: 5, scope: !68)
!91 = !DILocation(line: 104, scope: !68)
!92 = !DILocation(line: 105, column: 5, scope: !68)
!93 = !DILocation(line: 105, scope: !68)
!94 = !DILocation(line: 106, column: 5, scope: !68)
!95 = distinct !DISubprogram(name: "crypto_hash_mac", linkageName: "crypto_hash_mac", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97, !98, !99}
!97 = !DILocalVariable(name: "inner_in", scope: !95, file: !1, line: 112, type: !30)
!98 = !DILocalVariable(name: "inner_hash", scope: !95, file: !1, line: 113, type: !30)
!99 = !DILocalVariable(name: "outer_in", scope: !95, file: !1, line: 114, type: !30)
!100 = !DILocation(line: 112, column: 5, scope: !95)
!101 = !DILocation(line: 112, scope: !95)
!102 = !DILocation(line: 113, column: 5, scope: !95)
!103 = !DILocation(line: 113, scope: !95)
!104 = !DILocation(line: 114, column: 5, scope: !95)
!105 = !DILocation(line: 114, scope: !95)
!106 = !DILocation(line: 115, column: 5, scope: !95)
!107 = distinct !DISubprogram(name: "crypto_checksum", linkageName: "crypto_checksum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109}
!109 = !DILocalVariable(name: "sum", scope: !107, file: !1, line: 121, type: !30)
!110 = !DILocation(line: 121, column: 5, scope: !107)
!111 = !DILocation(line: 121, scope: !107)
!112 = !DILocation(line: 122, column: 5, scope: !107)
!113 = !DILocation(line: 123, column: 13, scope: !107)
!114 = !DILocation(line: 125, column: 5, scope: !107)
!115 = distinct !DISubprogram(name: "crypto_verify_checksum", linkageName: "crypto_verify_checksum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117}
!117 = !DILocalVariable(name: "actual", scope: !115, file: !1, line: 131, type: !30)
!118 = !DILocation(line: 131, column: 5, scope: !115)
!119 = !DILocation(line: 131, scope: !115)
!120 = !DILocation(line: 133, column: 9, scope: !115)
!121 = !DILocation(line: 135, column: 5, scope: !115)
!122 = distinct !DISubprogram(name: "crypto_hash_combine", linkageName: "crypto_hash_combine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124}
!124 = !DILocalVariable(name: "result", scope: !122, file: !1, line: 142, type: !30)
!125 = !DILocation(line: 142, column: 5, scope: !122)
!126 = !DILocation(line: 142, scope: !122)
!127 = !DILocation(line: 143, column: 12, scope: !122)
!128 = !DILocation(line: 145, column: 16, scope: !122)
!129 = !DILocation(line: 147, column: 5, scope: !122)
!130 = distinct !DISubprogram(name: "crypto_constant_time_eq", linkageName: "crypto_constant_time_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133, !134, !135, !136, !137, !138}
!132 = !DILocalVariable(name: "diff", scope: !130, file: !1, line: 158, type: !30)
!133 = !DILocalVariable(name: "alen", scope: !130, file: !1, line: 159, type: !30)
!134 = !DILocalVariable(name: "blen", scope: !130, file: !1, line: 160, type: !30)
!135 = !DILocalVariable(name: "cmp_len", scope: !130, file: !1, line: 166, type: !30)
!136 = !DILocalVariable(name: "ab", scope: !130, file: !1, line: 171, type: !30)
!137 = !DILocalVariable(name: "bb", scope: !130, file: !1, line: 172, type: !30)
!138 = !DILocalVariable(name: "xor_val", scope: !130, file: !1, line: 173, type: !30)
!139 = !DILocation(line: 158, column: 5, scope: !130)
!140 = !DILocation(line: 158, scope: !130)
!141 = !DILocation(line: 159, column: 5, scope: !130)
!142 = !DILocation(line: 159, scope: !130)
!143 = !DILocation(line: 160, column: 5, scope: !130)
!144 = !DILocation(line: 160, scope: !130)
!145 = !DILocation(line: 163, column: 14, scope: !130)
!146 = !DILocation(line: 166, column: 5, scope: !130)
!147 = !DILocation(line: 166, scope: !130)
!148 = !DILocation(line: 168, column: 17, scope: !130)
!149 = !DILocation(line: 170, column: 5, scope: !130)
!150 = !DILocation(line: 171, column: 9, scope: !130)
!151 = !DILocation(line: 171, scope: !130)
!152 = !DILocation(line: 172, column: 9, scope: !130)
!153 = !DILocation(line: 172, scope: !130)
!154 = !DILocation(line: 173, column: 9, scope: !130)
!155 = !DILocation(line: 173, scope: !130)
!156 = !DILocation(line: 174, column: 14, scope: !130)
!157 = !DILocation(line: 177, column: 9, scope: !130)
!158 = !DILocation(line: 179, column: 5, scope: !130)
!159 = distinct !DISubprogram(name: "crypto_constant_time_select", linkageName: "crypto_constant_time_select", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!160 = !DILocation(line: 186, column: 5, scope: !159)
!161 = distinct !DISubprogram(name: "crypto_hex_encode", linkageName: "crypto_hex_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!162 = !DILocation(line: 196, column: 5, scope: !161)
!163 = distinct !DISubprogram(name: "crypto_hex_decode", linkageName: "crypto_hex_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !164)
!164 = !{!165, !166, !167}
!165 = !DILocalVariable(name: "result", scope: !163, file: !1, line: 202, type: !30)
!166 = !DILocalVariable(name: "b", scope: !163, file: !1, line: 204, type: !30)
!167 = !DILocalVariable(name: "nibble", scope: !163, file: !1, line: 205, type: !30)
!168 = !DILocation(line: 202, column: 5, scope: !163)
!169 = !DILocation(line: 202, scope: !163)
!170 = !DILocation(line: 203, column: 5, scope: !163)
!171 = !DILocation(line: 204, column: 9, scope: !163)
!172 = !DILocation(line: 204, scope: !163)
!173 = !DILocation(line: 205, column: 9, scope: !163)
!174 = !DILocation(line: 205, scope: !163)
!175 = !DILocation(line: 207, column: 20, scope: !163)
!176 = !DILocation(line: 210, column: 5, scope: !163)
!177 = distinct !DISubprogram(name: "crypto_xor_bytes", linkageName: "crypto_xor_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !178)
!178 = !{!179, !180, !181, !182, !183, !184}
!179 = !DILocalVariable(name: "result", scope: !177, file: !1, line: 217, type: !30)
!180 = !DILocalVariable(name: "cmp_len", scope: !177, file: !1, line: 218, type: !30)
!181 = !DILocalVariable(name: "av", scope: !177, file: !1, line: 223, type: !30)
!182 = !DILocalVariable(name: "bv", scope: !177, file: !1, line: 224, type: !30)
!183 = !DILocalVariable(name: "xor_val", scope: !177, file: !1, line: 227, type: !30)
!184 = !DILocalVariable(name: "ch", scope: !177, file: !1, line: 228, type: !30)
!185 = !DILocation(line: 217, column: 5, scope: !177)
!186 = !DILocation(line: 217, scope: !177)
!187 = !DILocation(line: 218, column: 5, scope: !177)
!188 = !DILocation(line: 218, scope: !177)
!189 = !DILocation(line: 220, column: 17, scope: !177)
!190 = !DILocation(line: 222, column: 5, scope: !177)
!191 = !DILocation(line: 223, column: 9, scope: !177)
!192 = !DILocation(line: 223, scope: !177)
!193 = !DILocation(line: 224, column: 9, scope: !177)
!194 = !DILocation(line: 224, scope: !177)
!195 = !DILocation(line: 229, column: 24, scope: !177)
!196 = !DILocation(line: 233, column: 5, scope: !177)
!197 = !DILocation(line: 227, column: 17, scope: !177)
!198 = !DILocation(line: 227, scope: !177)
!199 = !DILocation(line: 228, column: 17, scope: !177)
!200 = !DILocation(line: 228, scope: !177)
!201 = distinct !DISubprogram(name: "crypto_random_seed", linkageName: "crypto_random_seed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !202)
!202 = !{!203}
!203 = !DILocalVariable(name: "seed", scope: !201, file: !1, line: 245, type: !30)
!204 = !DILocation(line: 245, column: 5, scope: !201)
!205 = !DILocation(line: 245, scope: !201)
!206 = !DILocation(line: 246, column: 10, scope: !201)
!207 = !DILocation(line: 248, column: 14, scope: !201)
!208 = !DILocation(line: 251, column: 14, scope: !201)
!209 = !DILocation(line: 253, column: 5, scope: !201)
!210 = distinct !DISubprogram(name: "crypto_random_next", linkageName: "crypto_random_next", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !211)
!211 = !{!212}
!212 = !DILocalVariable(name: "next", scope: !210, file: !1, line: 261, type: !30)
!213 = !DILocation(line: 261, column: 5, scope: !210)
!214 = !DILocation(line: 261, scope: !210)
!215 = !DILocation(line: 263, column: 14, scope: !210)
!216 = !DILocation(line: 266, column: 14, scope: !210)
!217 = !DILocation(line: 268, column: 5, scope: !210)
!218 = distinct !DISubprogram(name: "crypto_random_range", linkageName: "crypto_random_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220, !221}
!220 = !DILocalVariable(name: "range", scope: !218, file: !1, line: 278, type: !30)
!221 = !DILocalVariable(name: "next", scope: !218, file: !1, line: 279, type: !30)
!222 = !DILocation(line: 276, column: 9, scope: !218)
!223 = !DILocation(line: 278, column: 5, scope: !218)
!224 = !DILocation(line: 278, scope: !218)
!225 = !DILocation(line: 279, column: 5, scope: !218)
!226 = !DILocation(line: 279, scope: !218)
!227 = !DILocation(line: 280, column: 5, scope: !218)
!228 = distinct !DISubprogram(name: "crypto_token_generate", linkageName: "crypto_token_generate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !229)
!229 = !{!230, !231, !232, !233}
!230 = !DILocalVariable(name: "result", scope: !228, file: !1, line: 287, type: !30)
!231 = !DILocalVariable(name: "state", scope: !228, file: !1, line: 288, type: !30)
!232 = !DILocalVariable(name: "nibble", scope: !228, file: !1, line: 291, type: !30)
!233 = !DILocalVariable(name: "ch", scope: !228, file: !1, line: 292, type: !30)
!234 = !DILocation(line: 287, column: 5, scope: !228)
!235 = !DILocation(line: 287, scope: !228)
!236 = !DILocation(line: 288, column: 5, scope: !228)
!237 = !DILocation(line: 288, scope: !228)
!238 = !DILocation(line: 289, column: 5, scope: !228)
!239 = !DILocation(line: 290, column: 15, scope: !228)
!240 = !DILocation(line: 291, column: 9, scope: !228)
!241 = !DILocation(line: 291, scope: !228)
!242 = !DILocation(line: 292, column: 9, scope: !228)
!243 = !DILocation(line: 292, scope: !228)
!244 = !DILocation(line: 293, column: 16, scope: !228)
!245 = !DILocation(line: 295, column: 5, scope: !228)
!246 = distinct !DISubprogram(name: "crypto_derive_key", linkageName: "crypto_derive_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !247)
!247 = !{!248, !249, !250, !251}
!248 = !DILocalVariable(name: "first_in", scope: !246, file: !1, line: 307, type: !30)
!249 = !DILocalVariable(name: "current", scope: !246, file: !1, line: 308, type: !30)
!250 = !DILocalVariable(name: "remaining", scope: !246, file: !1, line: 309, type: !30)
!251 = !DILocalVariable(name: "next_in", scope: !246, file: !1, line: 314, type: !30)
!252 = !DILocation(line: 307, column: 5, scope: !246)
!253 = !DILocation(line: 307, scope: !246)
!254 = !DILocation(line: 308, column: 5, scope: !246)
!255 = !DILocation(line: 308, scope: !246)
!256 = !DILocation(line: 309, column: 5, scope: !246)
!257 = !DILocation(line: 309, scope: !246)
!258 = !DILocation(line: 311, column: 19, scope: !246)
!259 = !DILocation(line: 313, column: 5, scope: !246)
!260 = !DILocation(line: 314, column: 9, scope: !246)
!261 = !DILocation(line: 314, scope: !246)
!262 = !DILocation(line: 315, column: 17, scope: !246)
!263 = !DILocation(line: 317, column: 5, scope: !246)
