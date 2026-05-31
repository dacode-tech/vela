; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/protobuf.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/protobuf.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"0123456789abcdef\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"00\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"01\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"varint\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>

declare i64 @println(i64)

define internal i64 @pb_nibble_char(i64 %0) !dbg !2 {
entry:
  %n = alloca i64, align 8
  store i64 %0, ptr %n, align 8
  %hex = alloca i64, align 8, !dbg !8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %hex, align 8, !dbg !8
    #dbg_declare(ptr %hex, !6, !DIExpression(), !9)
  %n1 = load i64, ptr %n, align 8, !dbg !8, !tbaa !10
  %lt = icmp slt i64 %n1, 0, !dbg !8
  %lt.i64 = zext i1 %lt to i64, !dbg !8
  %cond = trunc i64 %lt.i64 to i1, !dbg !8
  br i1 %cond, label %then, label %else, !dbg !8

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !14, !tbaa !10
  %gt = icmp sgt i64 %n2, 15, !dbg !14
  %gt.i64 = zext i1 %gt to i64, !dbg !14
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !14
  br i1 %cond3, label %then4, label %else5, !dbg !14

then4:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !15

else5:                                            ; preds = %merge
  br label %merge6, !dbg !15

merge6:                                           ; preds = %else5
  %n7 = load i64, ptr %n, align 8, !dbg !16, !tbaa !10
  %n8 = load i64, ptr %n, align 8, !dbg !16, !tbaa !10
  %add = add i64 %n8, 1, !dbg !16
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %n7, i64 %add), !dbg !16
  ret i64 %call, !dbg !16
}

declare i64 @slice(i64, i64, i64)

define internal i64 @pb_nibble_val(i64 %0) !dbg !17 {
entry:
  %b = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %b, align 8, !dbg !16
  %b1 = load i64, ptr %b, align 8, !dbg !16, !tbaa !10
  %ge = icmp sge i64 %b1, 48, !dbg !16
  %ge.i64 = zext i1 %ge to i64, !dbg !16
  %cond = trunc i64 %ge.i64 to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !16, !tbaa !10
  %le = icmp sle i64 %b2, 57, !dbg !16
  %le.i64 = zext i1 %le to i64, !dbg !16
  %cond3 = trunc i64 %le.i64 to i1, !dbg !16
  br i1 %cond3, label %then4, label %else5, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !18
  %b8 = load i64, ptr %b, align 8, !dbg !18, !tbaa !10
  %ge9 = icmp sge i64 %b8, 97, !dbg !18
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !18
  %cond11 = trunc i64 %ge.i6410 to i1, !dbg !18
  br i1 %cond11, label %then12, label %else13, !dbg !18

then4:                                            ; preds = %then
  %b7 = load i64, ptr %b, align 8, !dbg !18, !tbaa !10
  %sub = sub i64 %b7, 48, !dbg !18
  ret i64 %sub, !dbg !18

else5:                                            ; preds = %then
  br label %merge6, !dbg !18

merge6:                                           ; preds = %else5
  br label %merge, !dbg !18

then12:                                           ; preds = %merge
  %b15 = load i64, ptr %b, align 8, !dbg !18, !tbaa !10
  %le16 = icmp sle i64 %b15, 102, !dbg !18
  %le.i6417 = zext i1 %le16 to i64, !dbg !18
  %cond18 = trunc i64 %le.i6417 to i1, !dbg !18
  br i1 %cond18, label %then19, label %else20, !dbg !18

else13:                                           ; preds = %merge
  br label %merge14, !dbg !19

merge14:                                          ; preds = %else13, %merge21
  %ifval24 = phi i64 [ 0, %merge21 ], [ 0, %else13 ], !dbg !19
  %b25 = load i64, ptr %b, align 8, !dbg !19, !tbaa !10
  %ge26 = icmp sge i64 %b25, 65, !dbg !19
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !19
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !19
  br i1 %cond28, label %then29, label %else30, !dbg !19

then19:                                           ; preds = %then12
  %b22 = load i64, ptr %b, align 8, !dbg !19, !tbaa !10
  %sub23 = sub i64 %b22, 97, !dbg !19
  %add = add i64 %sub23, 10, !dbg !19
  ret i64 %add, !dbg !19

else20:                                           ; preds = %then12
  br label %merge21, !dbg !19

merge21:                                          ; preds = %else20
  br label %merge14, !dbg !19

then29:                                           ; preds = %merge14
  %b32 = load i64, ptr %b, align 8, !dbg !19, !tbaa !10
  %le33 = icmp sle i64 %b32, 70, !dbg !19
  %le.i6434 = zext i1 %le33 to i64, !dbg !19
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !19
  br i1 %cond35, label %then36, label %else37, !dbg !19

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !20

merge31:                                          ; preds = %else30, %merge38
  %ifval42 = phi i64 [ 0, %merge38 ], [ 0, %else30 ], !dbg !20
  ret i64 -1, !dbg !21

then36:                                           ; preds = %then29
  %b39 = load i64, ptr %b, align 8, !dbg !20, !tbaa !10
  %sub40 = sub i64 %b39, 65, !dbg !20
  %add41 = add i64 %sub40, 10, !dbg !20
  ret i64 %add41, !dbg !20

else37:                                           ; preds = %then29
  br label %merge38, !dbg !20

merge38:                                          ; preds = %else37
  br label %merge31, !dbg !20
}

define internal i64 @pb_hex_byte(i64 %0) !dbg !22 {
entry:
  %val = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %val, align 8, !dbg !21
  %val1 = load i64, ptr %val, align 8, !dbg !28, !tbaa !10
  %shr = ashr i64 %val1, 4, !dbg !28
  %and = and i64 %shr, 15, !dbg !28
  %hi = alloca i64, align 8, !dbg !28
  store i64 %and, ptr %hi, align 8, !dbg !28
    #dbg_declare(ptr %hi, !24, !DIExpression(), !29)
  %val2 = load i64, ptr %val, align 8, !dbg !30, !tbaa !10
  %and3 = and i64 %val2, 15, !dbg !30
  %lo = alloca i64, align 8, !dbg !30
  store i64 %and3, ptr %lo, align 8, !dbg !30
    #dbg_declare(ptr %lo, !25, !DIExpression(), !31)
  %call = call i64 @pb_nibble_char(i64 %and), !dbg !32
  %h = alloca i64, align 8, !dbg !32
  store i64 %call, ptr %h, align 8, !dbg !32
    #dbg_declare(ptr %h, !26, !DIExpression(), !33)
  %call4 = call i64 @pb_nibble_char(i64 %and3), !dbg !34
  %l = alloca i64, align 8, !dbg !34
  store i64 %call4, ptr %l, align 8, !dbg !34
    #dbg_declare(ptr %l, !27, !DIExpression(), !35)
  %concat = call i64 @__vela_string_concat(i64 %call, i64 %call4), !dbg !36
  ret i64 %concat, !dbg !36
}

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @pb_read_byte(i64 %0, i64 %1) !dbg !37 {
entry:
  %data = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %data, align 8, !dbg !36
  %byte_pos = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %byte_pos, align 8, !dbg !36
  %byte_pos1 = load i64, ptr %byte_pos, align 8, !dbg !42, !tbaa !10
  %mul = mul i64 %byte_pos1, 2, !dbg !42
  %hex_pos = alloca i64, align 8, !dbg !42
  store i64 %mul, ptr %hex_pos, align 8, !dbg !42
    #dbg_declare(ptr %hex_pos, !39, !DIExpression(), !43)
  %add = add i64 %mul, 1, !dbg !42
  %data2 = load i64, ptr %data, align 8, !dbg !42, !tbaa !10
  %call = call i64 @len(i64 %data2), !dbg !42
  %ge = icmp sge i64 %add, %call, !dbg !42
  %ge.i64 = zext i1 %ge to i64, !dbg !42
  %cond = trunc i64 %ge.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  ret i64 0, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %data3 = load i64, ptr %data, align 8, !dbg !45, !tbaa !10
  %chr = call i64 @byte_at(i64 %data3, i64 %mul), !dbg !45
  %call4 = call i64 @pb_nibble_val(i64 %chr), !dbg !45
  %hi = alloca i64, align 8, !dbg !45
  store i64 %call4, ptr %hi, align 8, !dbg !45
    #dbg_declare(ptr %hi, !40, !DIExpression(), !46)
  %data5 = load i64, ptr %data, align 8, !dbg !47, !tbaa !10
  %add6 = add i64 %mul, 1, !dbg !47
  %chr7 = call i64 @byte_at(i64 %data5, i64 %add6), !dbg !47
  %call8 = call i64 @pb_nibble_val(i64 %chr7), !dbg !47
  %lo = alloca i64, align 8, !dbg !47
  store i64 %call8, ptr %lo, align 8, !dbg !47
    #dbg_declare(ptr %lo, !41, !DIExpression(), !48)
  %lt = icmp slt i64 %call4, 0, !dbg !47
  %lt.i64 = zext i1 %lt to i64, !dbg !47
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !47
  br i1 %cond9, label %then10, label %else11, !dbg !47

then10:                                           ; preds = %merge
  ret i64 0, !dbg !49

else11:                                           ; preds = %merge
  br label %merge12, !dbg !49

merge12:                                          ; preds = %else11
  %lt13 = icmp slt i64 %call8, 0, !dbg !49
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !49
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !49
  br i1 %cond15, label %then16, label %else17, !dbg !49

then16:                                           ; preds = %merge12
  ret i64 0, !dbg !50

else17:                                           ; preds = %merge12
  br label %merge18, !dbg !50

merge18:                                          ; preds = %else17
  %shl = shl i64 %call4, 4, !dbg !51
  %or = or i64 %shl, %call8, !dbg !51
  ret i64 %or, !dbg !51
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @pb_hex_byte_count(i64 %0) !dbg !52 {
entry:
  %data = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %data, align 8, !dbg !51
  %data1 = load i64, ptr %data, align 8, !dbg !53, !tbaa !10
  %call = call i64 @len(i64 %data1), !dbg !53
  %div = sdiv i64 %call, 2, !dbg !53
  ret i64 %div, !dbg !53
}

define i64 @pb_encode_varint(i64 %0) !dbg !54 {
entry:
  %val = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %val, align 8, !dbg !53
  %val1 = load i64, ptr %val, align 8, !dbg !53, !tbaa !10
  %eq = icmp eq i64 %val1, 0, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  %cond = trunc i64 %eq.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !62, !tbaa !10
  %lt = icmp slt i64 %val2, 0, !dbg !62
  %lt.i64 = zext i1 %lt to i64, !dbg !62
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !62
  br i1 %cond3, label %then4, label %else5, !dbg !62

then4:                                            ; preds = %merge
  %result = alloca i64, align 8, !dbg !63
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !63, !tbaa !10
    #dbg_declare(ptr %result, !56, !DIExpression(), !64)
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65
  br label %for.cond, !dbg !65

else5:                                            ; preds = %merge
  br label %merge6, !dbg !66

merge6:                                           ; preds = %else5
  %result14 = alloca i64, align 8, !dbg !67
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %result14, align 8, !dbg !67, !tbaa !10
    #dbg_declare(ptr %result14, !59, !DIExpression(), !68)
  %v = alloca i64, align 8, !dbg !69
  %val15 = load i64, ptr %val, align 8, !dbg !69, !tbaa !10
  store i64 %val15, ptr %v, align 8, !dbg !69, !tbaa !10
    #dbg_declare(ptr %v, !60, !DIExpression(), !70)
  br label %while.cond, !dbg !71

for.cond:                                         ; preds = %for.inc, %then4
  %i7 = load i64, ptr %i, align 8, !dbg !65
  %cmp = icmp slt i64 %i7, 9, !dbg !65
  br i1 %cmp, label %for.body, label %for.end, !dbg !65

for.body:                                         ; preds = %for.cond
  %val8 = load i64, ptr %val, align 8, !dbg !72, !tbaa !10
  %i9 = load i64, ptr %i, align 8, !dbg !72, !tbaa !10
  %mul = mul i64 %i9, 7, !dbg !72
  %shr = ashr i64 %val8, %mul, !dbg !72
  %and = and i64 %shr, 127, !dbg !72
  %bits = alloca i64, align 8, !dbg !72
  store i64 %and, ptr %bits, align 8, !dbg !72
    #dbg_declare(ptr %bits, !57, !DIExpression(), !73)
  %or = or i64 %and, 128, !dbg !74
  %with_cont = alloca i64, align 8, !dbg !74
  store i64 %or, ptr %with_cont, align 8, !dbg !74
    #dbg_declare(ptr %with_cont, !58, !DIExpression(), !75)
  %result10 = load i64, ptr %result, align 8, !dbg !76, !tbaa !10
  %call = call i64 @pb_hex_byte(i64 %or), !dbg !76
  %concat = call i64 @__vela_string_concat(i64 %result10, i64 %call), !dbg !76
  store i64 %concat, ptr %result, align 8, !dbg !76, !tbaa !10
  br label %for.inc, !dbg !76

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !76
  %i.next = add i64 %i.cur, 1, !dbg !76
  store i64 %i.next, ptr %i, align 8, !dbg !76
  br label %for.cond, !dbg !76

for.end:                                          ; preds = %for.cond
  %result11 = load i64, ptr %result, align 8, !dbg !77, !tbaa !10
  %concat12 = call i64 @__vela_string_concat(i64 %result11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !77
  store i64 %concat12, ptr %result, align 8, !dbg !77, !tbaa !10
  %result13 = load i64, ptr %result, align 8, !dbg !66, !tbaa !10
  ret i64 %result13, !dbg !66

while.cond:                                       ; preds = %merge28, %merge6
  %v16 = load i64, ptr %v, align 8, !dbg !71, !tbaa !10
  %gt = icmp sgt i64 %v16, 0, !dbg !71
  %gt.i64 = zext i1 %gt to i64, !dbg !71
  %cond17 = trunc i64 %gt.i64 to i1, !dbg !71
  br i1 %cond17, label %while.body, label %while.end, !dbg !71

while.body:                                       ; preds = %while.cond
  %b = alloca i64, align 8, !dbg !78
  %v18 = load i64, ptr %v, align 8, !dbg !78, !tbaa !10
  %and19 = and i64 %v18, 127, !dbg !78
  store i64 %and19, ptr %b, align 8, !dbg !78, !tbaa !10
    #dbg_declare(ptr %b, !61, !DIExpression(), !79)
  %v20 = load i64, ptr %v, align 8, !dbg !80, !tbaa !10
  %shr21 = ashr i64 %v20, 7, !dbg !80
  store i64 %shr21, ptr %v, align 8, !dbg !80, !tbaa !10
  %v22 = load i64, ptr %v, align 8, !dbg !80, !tbaa !10
  %gt23 = icmp sgt i64 %v22, 0, !dbg !80
  %gt.i6424 = zext i1 %gt23 to i64, !dbg !80
  %cond25 = trunc i64 %gt.i6424 to i1, !dbg !80
  br i1 %cond25, label %then26, label %else27, !dbg !80

while.end:                                        ; preds = %while.cond
  %result35 = load i64, ptr %result14, align 8, !dbg !81, !tbaa !10
  ret i64 %result35, !dbg !81

then26:                                           ; preds = %while.body
  %b29 = load i64, ptr %b, align 8, !dbg !82, !tbaa !10
  %or30 = or i64 %b29, 128, !dbg !82
  store i64 %or30, ptr %b, align 8, !dbg !82, !tbaa !10
  br label %merge28, !dbg !82

else27:                                           ; preds = %while.body
  br label %merge28, !dbg !82

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ %or30, %then26 ], [ 0, %else27 ], !dbg !82
  %result31 = load i64, ptr %result14, align 8, !dbg !83, !tbaa !10
  %b32 = load i64, ptr %b, align 8, !dbg !83, !tbaa !10
  %call33 = call i64 @pb_hex_byte(i64 %b32), !dbg !83
  %concat34 = call i64 @__vela_string_concat(i64 %result31, i64 %call33), !dbg !83
  store i64 %concat34, ptr %result14, align 8, !dbg !83, !tbaa !10
  br label %while.cond, !dbg !83
}

define i64 @pb_decode_varint(i64 %0, i64 %1) !dbg !84 {
entry:
  %data = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %data, align 8, !dbg !81
  %pos = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %pos, align 8, !dbg !81
  %result = alloca i64, align 8, !dbg !92
  store i64 0, ptr %result, align 8, !dbg !92, !tbaa !10
    #dbg_declare(ptr %result, !86, !DIExpression(), !93)
  %shift = alloca i64, align 8, !dbg !94
  store i64 0, ptr %shift, align 8, !dbg !94, !tbaa !10
    #dbg_declare(ptr %shift, !87, !DIExpression(), !95)
  %offset = alloca i64, align 8, !dbg !96
  %pos1 = load i64, ptr %pos, align 8, !dbg !96, !tbaa !10
  store i64 %pos1, ptr %offset, align 8, !dbg !96, !tbaa !10
    #dbg_declare(ptr %offset, !88, !DIExpression(), !97)
  %done = alloca i64, align 8, !dbg !98
  store i64 0, ptr %done, align 8, !dbg !98, !tbaa !10
    #dbg_declare(ptr %done, !89, !DIExpression(), !99)
  br label %while.cond, !dbg !100

while.cond:                                       ; preds = %merge, %entry
  %done2 = load i64, ptr %done, align 8, !dbg !100, !tbaa !10
  %not.cmp = icmp eq i64 %done2, 0, !dbg !100
  %not = zext i1 %not.cmp to i64, !dbg !100
  %cond = trunc i64 %not to i1, !dbg !100
  br i1 %cond, label %while.body, label %while.end, !dbg !100

while.body:                                       ; preds = %while.cond
  %offset3 = load i64, ptr %offset, align 8, !dbg !100, !tbaa !10
  %data4 = load i64, ptr %data, align 8, !dbg !100, !tbaa !10
  %call = call i64 @pb_hex_byte_count(i64 %data4), !dbg !100
  %ge = icmp sge i64 %offset3, %call, !dbg !100
  %ge.i64 = zext i1 %ge to i64, !dbg !100
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !100
  br i1 %cond5, label %then, label %else, !dbg !100

while.end:                                        ; preds = %while.cond
  %result28 = load i64, ptr %result, align 8, !dbg !101, !tbaa !10
  ret i64 %result28, !dbg !101

then:                                             ; preds = %while.body
  store i64 1, ptr %done, align 8, !dbg !102, !tbaa !10
  br label %merge, !dbg !102

else:                                             ; preds = %while.body
  %data6 = load i64, ptr %data, align 8, !dbg !103, !tbaa !10
  %offset7 = load i64, ptr %offset, align 8, !dbg !103, !tbaa !10
  %call8 = call i64 @pb_read_byte(i64 %data6, i64 %offset7), !dbg !103
  %b = alloca i64, align 8, !dbg !103
  store i64 %call8, ptr %b, align 8, !dbg !103
    #dbg_declare(ptr %b, !90, !DIExpression(), !104)
  %and = and i64 %call8, 127, !dbg !105
  %payload = alloca i64, align 8, !dbg !105
  store i64 %and, ptr %payload, align 8, !dbg !105
    #dbg_declare(ptr %payload, !91, !DIExpression(), !106)
  %result9 = load i64, ptr %result, align 8, !dbg !107, !tbaa !10
  %shift10 = load i64, ptr %shift, align 8, !dbg !107, !tbaa !10
  %shl = shl i64 %and, %shift10, !dbg !107
  %or = or i64 %result9, %shl, !dbg !107
  store i64 %or, ptr %result, align 8, !dbg !107, !tbaa !10
  %shift11 = load i64, ptr %shift, align 8, !dbg !108, !tbaa !10
  %add = add i64 %shift11, 7, !dbg !108
  store i64 %add, ptr %shift, align 8, !dbg !108, !tbaa !10
  %offset12 = load i64, ptr %offset, align 8, !dbg !109, !tbaa !10
  %add13 = add i64 %offset12, 1, !dbg !109
  store i64 %add13, ptr %offset, align 8, !dbg !109, !tbaa !10
  %and14 = and i64 %call8, 128, !dbg !109
  %eq = icmp eq i64 %and14, 0, !dbg !109
  %eq.i64 = zext i1 %eq to i64, !dbg !109
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !109
  br i1 %cond15, label %then16, label %else17, !dbg !109

merge:                                            ; preds = %merge25, %then
  %ifval27 = phi i64 [ 1, %then ], [ %ifval26, %merge25 ], !dbg !110
  br label %while.cond, !dbg !110

then16:                                           ; preds = %else
  store i64 1, ptr %done, align 8, !dbg !111, !tbaa !10
  br label %merge18, !dbg !111

else17:                                           ; preds = %else
  br label %merge18, !dbg !111

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 1, %then16 ], [ 0, %else17 ], !dbg !111
  %shift19 = load i64, ptr %shift, align 8, !dbg !111, !tbaa !10
  %ge20 = icmp sge i64 %shift19, 70, !dbg !111
  %ge.i6421 = zext i1 %ge20 to i64, !dbg !111
  %cond22 = trunc i64 %ge.i6421 to i1, !dbg !111
  br i1 %cond22, label %then23, label %else24, !dbg !111

then23:                                           ; preds = %merge18
  store i64 1, ptr %done, align 8, !dbg !110, !tbaa !10
  br label %merge25, !dbg !110

else24:                                           ; preds = %merge18
  br label %merge25, !dbg !110

merge25:                                          ; preds = %else24, %then23
  %ifval26 = phi i64 [ 1, %then23 ], [ 0, %else24 ], !dbg !110
  br label %merge, !dbg !110
}

define internal i64 @pb_varint_len_at(i64 %0, i64 %1) !dbg !112 {
entry:
  %data = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %data, align 8, !dbg !101
  %pos = alloca i64, align 8, !dbg !101
  store i64 %1, ptr %pos, align 8, !dbg !101
  %offset = alloca i64, align 8, !dbg !118
  %pos1 = load i64, ptr %pos, align 8, !dbg !118, !tbaa !10
  store i64 %pos1, ptr %offset, align 8, !dbg !118, !tbaa !10
    #dbg_declare(ptr %offset, !114, !DIExpression(), !119)
  %count = alloca i64, align 8, !dbg !120
  store i64 0, ptr %count, align 8, !dbg !120, !tbaa !10
    #dbg_declare(ptr %count, !115, !DIExpression(), !121)
  %done = alloca i64, align 8, !dbg !122
  store i64 0, ptr %done, align 8, !dbg !122, !tbaa !10
    #dbg_declare(ptr %done, !116, !DIExpression(), !123)
  br label %while.cond, !dbg !124

while.cond:                                       ; preds = %merge, %entry
  %done2 = load i64, ptr %done, align 8, !dbg !124, !tbaa !10
  %not.cmp = icmp eq i64 %done2, 0, !dbg !124
  %not = zext i1 %not.cmp to i64, !dbg !124
  %cond = trunc i64 %not to i1, !dbg !124
  br i1 %cond, label %while.body, label %while.end, !dbg !124

while.body:                                       ; preds = %while.cond
  %offset3 = load i64, ptr %offset, align 8, !dbg !124, !tbaa !10
  %data4 = load i64, ptr %data, align 8, !dbg !124, !tbaa !10
  %call = call i64 @pb_hex_byte_count(i64 %data4), !dbg !124
  %ge = icmp sge i64 %offset3, %call, !dbg !124
  %ge.i64 = zext i1 %ge to i64, !dbg !124
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !124
  br i1 %cond5, label %then, label %else, !dbg !124

while.end:                                        ; preds = %while.cond
  %count25 = load i64, ptr %count, align 8, !dbg !125, !tbaa !10
  ret i64 %count25, !dbg !125

then:                                             ; preds = %while.body
  store i64 1, ptr %done, align 8, !dbg !126, !tbaa !10
  br label %merge, !dbg !126

else:                                             ; preds = %while.body
  %data6 = load i64, ptr %data, align 8, !dbg !127, !tbaa !10
  %offset7 = load i64, ptr %offset, align 8, !dbg !127, !tbaa !10
  %call8 = call i64 @pb_read_byte(i64 %data6, i64 %offset7), !dbg !127
  %b = alloca i64, align 8, !dbg !127
  store i64 %call8, ptr %b, align 8, !dbg !127
    #dbg_declare(ptr %b, !117, !DIExpression(), !128)
  %count9 = load i64, ptr %count, align 8, !dbg !129, !tbaa !10
  %add = add i64 %count9, 1, !dbg !129
  store i64 %add, ptr %count, align 8, !dbg !129, !tbaa !10
  %offset10 = load i64, ptr %offset, align 8, !dbg !130, !tbaa !10
  %add11 = add i64 %offset10, 1, !dbg !130
  store i64 %add11, ptr %offset, align 8, !dbg !130, !tbaa !10
  %and = and i64 %call8, 128, !dbg !130
  %eq = icmp eq i64 %and, 0, !dbg !130
  %eq.i64 = zext i1 %eq to i64, !dbg !130
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !130
  br i1 %cond12, label %then13, label %else14, !dbg !130

merge:                                            ; preds = %merge22, %then
  %ifval24 = phi i64 [ 1, %then ], [ %ifval23, %merge22 ], !dbg !131
  br label %while.cond, !dbg !131

then13:                                           ; preds = %else
  store i64 1, ptr %done, align 8, !dbg !132, !tbaa !10
  br label %merge15, !dbg !132

else14:                                           ; preds = %else
  br label %merge15, !dbg !132

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ 1, %then13 ], [ 0, %else14 ], !dbg !132
  %count16 = load i64, ptr %count, align 8, !dbg !132, !tbaa !10
  %ge17 = icmp sge i64 %count16, 10, !dbg !132
  %ge.i6418 = zext i1 %ge17 to i64, !dbg !132
  %cond19 = trunc i64 %ge.i6418 to i1, !dbg !132
  br i1 %cond19, label %then20, label %else21, !dbg !132

then20:                                           ; preds = %merge15
  store i64 1, ptr %done, align 8, !dbg !131, !tbaa !10
  br label %merge22, !dbg !131

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !131

merge22:                                          ; preds = %else21, %then20
  %ifval23 = phi i64 [ 1, %then20 ], [ 0, %else21 ], !dbg !131
  br label %merge, !dbg !131
}

define i64 @pb_varint_size(i64 %0) !dbg !133 {
entry:
  %val = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %val, align 8, !dbg !125
  %val1 = load i64, ptr %val, align 8, !dbg !125, !tbaa !10
  %eq = icmp eq i64 %val1, 0, !dbg !125
  %eq.i64 = zext i1 %eq to i64, !dbg !125
  %cond = trunc i64 %eq.i64 to i1, !dbg !125
  br i1 %cond, label %then, label %else, !dbg !125

then:                                             ; preds = %entry
  ret i64 1, !dbg !137

else:                                             ; preds = %entry
  br label %merge, !dbg !137

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !137, !tbaa !10
  %lt = icmp slt i64 %val2, 0, !dbg !137
  %lt.i64 = zext i1 %lt to i64, !dbg !137
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !137
  br i1 %cond3, label %then4, label %else5, !dbg !137

then4:                                            ; preds = %merge
  ret i64 10, !dbg !138

else5:                                            ; preds = %merge
  br label %merge6, !dbg !138

merge6:                                           ; preds = %else5
  %v = alloca i64, align 8, !dbg !139
  %val7 = load i64, ptr %val, align 8, !dbg !139, !tbaa !10
  store i64 %val7, ptr %v, align 8, !dbg !139, !tbaa !10
    #dbg_declare(ptr %v, !135, !DIExpression(), !140)
  %count = alloca i64, align 8, !dbg !141
  store i64 0, ptr %count, align 8, !dbg !141, !tbaa !10
    #dbg_declare(ptr %count, !136, !DIExpression(), !142)
  br label %while.cond, !dbg !143

while.cond:                                       ; preds = %while.body, %merge6
  %v8 = load i64, ptr %v, align 8, !dbg !143, !tbaa !10
  %gt = icmp sgt i64 %v8, 0, !dbg !143
  %gt.i64 = zext i1 %gt to i64, !dbg !143
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !143
  br i1 %cond9, label %while.body, label %while.end, !dbg !143

while.body:                                       ; preds = %while.cond
  %v10 = load i64, ptr %v, align 8, !dbg !144, !tbaa !10
  %shr = ashr i64 %v10, 7, !dbg !144
  store i64 %shr, ptr %v, align 8, !dbg !144, !tbaa !10
  %count11 = load i64, ptr %count, align 8, !dbg !145, !tbaa !10
  %add = add i64 %count11, 1, !dbg !145
  store i64 %add, ptr %count, align 8, !dbg !145, !tbaa !10
  br label %while.cond, !dbg !145

while.end:                                        ; preds = %while.cond
  %count12 = load i64, ptr %count, align 8, !dbg !146, !tbaa !10
  ret i64 %count12, !dbg !146
}

define i64 @pb_encode_tag(i64 %0, i64 %1) !dbg !147 {
entry:
  %field = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %field, align 8, !dbg !146
  %wire_type = alloca i64, align 8, !dbg !146
  store i64 %1, ptr %wire_type, align 8, !dbg !146
  %field1 = load i64, ptr %field, align 8, !dbg !150, !tbaa !10
  %shl = shl i64 %field1, 3, !dbg !150
  %wire_type2 = load i64, ptr %wire_type, align 8, !dbg !150, !tbaa !10
  %or = or i64 %shl, %wire_type2, !dbg !150
  %tag_val = alloca i64, align 8, !dbg !150
  store i64 %or, ptr %tag_val, align 8, !dbg !150
    #dbg_declare(ptr %tag_val, !149, !DIExpression(), !151)
  %call = call i64 @pb_encode_varint(i64 %or), !dbg !152
  ret i64 %call, !dbg !152
}

define i64 @pb_decode_tag_field(i64 %0) !dbg !153 {
entry:
  %tag = alloca i64, align 8, !dbg !152
  store i64 %0, ptr %tag, align 8, !dbg !152
  %tag1 = load i64, ptr %tag, align 8, !dbg !154, !tbaa !10
  %shr = ashr i64 %tag1, 3, !dbg !154
  ret i64 %shr, !dbg !154
}

define i64 @pb_decode_tag_type(i64 %0) !dbg !155 {
entry:
  %tag = alloca i64, align 8, !dbg !154
  store i64 %0, ptr %tag, align 8, !dbg !154
  %tag1 = load i64, ptr %tag, align 8, !dbg !156, !tbaa !10
  %and = and i64 %tag1, 7, !dbg !156
  ret i64 %and, !dbg !156
}

define i64 @pb_wire_type_name(i64 %0) !dbg !157 {
entry:
  %wt = alloca i64, align 8, !dbg !156
  store i64 %0, ptr %wt, align 8, !dbg !156
  %wt1 = load i64, ptr %wt, align 8, !dbg !156, !tbaa !10
  %eq = icmp eq i64 %wt1, 0, !dbg !156
  %eq.i64 = zext i1 %eq to i64, !dbg !156
  %cond = trunc i64 %eq.i64 to i1, !dbg !156
  br i1 %cond, label %then, label %else, !dbg !156

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !158

else:                                             ; preds = %entry
  br label %merge, !dbg !158

merge:                                            ; preds = %else
  %wt2 = load i64, ptr %wt, align 8, !dbg !158, !tbaa !10
  %eq3 = icmp eq i64 %wt2, 1, !dbg !158
  %eq.i644 = zext i1 %eq3 to i64, !dbg !158
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !158
  br i1 %cond5, label %then6, label %else7, !dbg !158

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !159

else7:                                            ; preds = %merge
  br label %merge8, !dbg !159

merge8:                                           ; preds = %else7
  %wt9 = load i64, ptr %wt, align 8, !dbg !159, !tbaa !10
  %eq10 = icmp eq i64 %wt9, 2, !dbg !159
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !159
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !159
  br i1 %cond12, label %then13, label %else14, !dbg !159

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !160

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !160

merge15:                                          ; preds = %else14
  %wt16 = load i64, ptr %wt, align 8, !dbg !160, !tbaa !10
  %eq17 = icmp eq i64 %wt16, 5, !dbg !160
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !160
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !160
  br i1 %cond19, label %then20, label %else21, !dbg !160

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !161

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !161

merge22:                                          ; preds = %else21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !162
}

define i64 @pb_encode_length_delimited(i64 %0, i64 %1) !dbg !163 {
entry:
  %field = alloca i64, align 8, !dbg !162
  store i64 %0, ptr %field, align 8, !dbg !162
  %data = alloca i64, align 8, !dbg !162
  store i64 %1, ptr %data, align 8, !dbg !162
  %field1 = load i64, ptr %field, align 8, !dbg !168, !tbaa !10
  %call = call i64 @pb_encode_tag(i64 %field1, i64 2), !dbg !168
  %tag = alloca i64, align 8, !dbg !168
  store i64 %call, ptr %tag, align 8, !dbg !168
    #dbg_declare(ptr %tag, !165, !DIExpression(), !169)
  %data2 = load i64, ptr %data, align 8, !dbg !170, !tbaa !10
  %call3 = call i64 @pb_hex_byte_count(i64 %data2), !dbg !170
  %byte_count = alloca i64, align 8, !dbg !170
  store i64 %call3, ptr %byte_count, align 8, !dbg !170
    #dbg_declare(ptr %byte_count, !166, !DIExpression(), !171)
  %call4 = call i64 @pb_encode_varint(i64 %call3), !dbg !172
  %len_enc = alloca i64, align 8, !dbg !172
  store i64 %call4, ptr %len_enc, align 8, !dbg !172
    #dbg_declare(ptr %len_enc, !167, !DIExpression(), !173)
  %concat = call i64 @__vela_string_concat(i64 %call, i64 %call4), !dbg !174
  %data5 = load i64, ptr %data, align 8, !dbg !174, !tbaa !10
  %concat6 = call i64 @__vela_string_concat(i64 %concat, i64 %data5), !dbg !174
  ret i64 %concat6, !dbg !174
}

define i64 @pb_encode_fixed32(i64 %0) !dbg !175 {
entry:
  %val = alloca i64, align 8, !dbg !174
  store i64 %0, ptr %val, align 8, !dbg !174
  %val1 = load i64, ptr %val, align 8, !dbg !185, !tbaa !10
  %and = and i64 %val1, 255, !dbg !185
  %b0 = alloca i64, align 8, !dbg !185
  store i64 %and, ptr %b0, align 8, !dbg !185
    #dbg_declare(ptr %b0, !177, !DIExpression(), !186)
  %val2 = load i64, ptr %val, align 8, !dbg !187, !tbaa !10
  %shr = ashr i64 %val2, 8, !dbg !187
  %and3 = and i64 %shr, 255, !dbg !187
  %b1 = alloca i64, align 8, !dbg !187
  store i64 %and3, ptr %b1, align 8, !dbg !187
    #dbg_declare(ptr %b1, !178, !DIExpression(), !188)
  %val4 = load i64, ptr %val, align 8, !dbg !189, !tbaa !10
  %shr5 = ashr i64 %val4, 16, !dbg !189
  %and6 = and i64 %shr5, 255, !dbg !189
  %b2 = alloca i64, align 8, !dbg !189
  store i64 %and6, ptr %b2, align 8, !dbg !189
    #dbg_declare(ptr %b2, !179, !DIExpression(), !190)
  %val7 = load i64, ptr %val, align 8, !dbg !191, !tbaa !10
  %shr8 = ashr i64 %val7, 24, !dbg !191
  %and9 = and i64 %shr8, 255, !dbg !191
  %b3 = alloca i64, align 8, !dbg !191
  store i64 %and9, ptr %b3, align 8, !dbg !191
    #dbg_declare(ptr %b3, !180, !DIExpression(), !192)
  %call = call i64 @pb_hex_byte(i64 %and), !dbg !193
  %h0 = alloca i64, align 8, !dbg !193
  store i64 %call, ptr %h0, align 8, !dbg !193
    #dbg_declare(ptr %h0, !181, !DIExpression(), !194)
  %call10 = call i64 @pb_hex_byte(i64 %and3), !dbg !195
  %h1 = alloca i64, align 8, !dbg !195
  store i64 %call10, ptr %h1, align 8, !dbg !195
    #dbg_declare(ptr %h1, !182, !DIExpression(), !196)
  %call11 = call i64 @pb_hex_byte(i64 %and6), !dbg !197
  %h2 = alloca i64, align 8, !dbg !197
  store i64 %call11, ptr %h2, align 8, !dbg !197
    #dbg_declare(ptr %h2, !183, !DIExpression(), !198)
  %call12 = call i64 @pb_hex_byte(i64 %and9), !dbg !199
  %h3 = alloca i64, align 8, !dbg !199
  store i64 %call12, ptr %h3, align 8, !dbg !199
    #dbg_declare(ptr %h3, !184, !DIExpression(), !200)
  %concat = call i64 @__vela_string_concat(i64 %call, i64 %call10), !dbg !201
  %concat13 = call i64 @__vela_string_concat(i64 %concat, i64 %call11), !dbg !201
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 %call12), !dbg !201
  ret i64 %concat14, !dbg !201
}

define i64 @pb_decode_fixed32(i64 %0, i64 %1) !dbg !202 {
entry:
  %data = alloca i64, align 8, !dbg !201
  store i64 %0, ptr %data, align 8, !dbg !201
  %pos = alloca i64, align 8, !dbg !201
  store i64 %1, ptr %pos, align 8, !dbg !201
  %data1 = load i64, ptr %data, align 8, !dbg !208, !tbaa !10
  %pos2 = load i64, ptr %pos, align 8, !dbg !208, !tbaa !10
  %call = call i64 @pb_read_byte(i64 %data1, i64 %pos2), !dbg !208
  %b0 = alloca i64, align 8, !dbg !208
  store i64 %call, ptr %b0, align 8, !dbg !208
    #dbg_declare(ptr %b0, !204, !DIExpression(), !209)
  %data3 = load i64, ptr %data, align 8, !dbg !210, !tbaa !10
  %pos4 = load i64, ptr %pos, align 8, !dbg !210, !tbaa !10
  %add = add i64 %pos4, 1, !dbg !210
  %call5 = call i64 @pb_read_byte(i64 %data3, i64 %add), !dbg !210
  %b1 = alloca i64, align 8, !dbg !210
  store i64 %call5, ptr %b1, align 8, !dbg !210
    #dbg_declare(ptr %b1, !205, !DIExpression(), !211)
  %data6 = load i64, ptr %data, align 8, !dbg !212, !tbaa !10
  %pos7 = load i64, ptr %pos, align 8, !dbg !212, !tbaa !10
  %add8 = add i64 %pos7, 2, !dbg !212
  %call9 = call i64 @pb_read_byte(i64 %data6, i64 %add8), !dbg !212
  %b2 = alloca i64, align 8, !dbg !212
  store i64 %call9, ptr %b2, align 8, !dbg !212
    #dbg_declare(ptr %b2, !206, !DIExpression(), !213)
  %data10 = load i64, ptr %data, align 8, !dbg !214, !tbaa !10
  %pos11 = load i64, ptr %pos, align 8, !dbg !214, !tbaa !10
  %add12 = add i64 %pos11, 3, !dbg !214
  %call13 = call i64 @pb_read_byte(i64 %data10, i64 %add12), !dbg !214
  %b3 = alloca i64, align 8, !dbg !214
  store i64 %call13, ptr %b3, align 8, !dbg !214
    #dbg_declare(ptr %b3, !207, !DIExpression(), !215)
  %shl = shl i64 %call5, 8, !dbg !216
  %or = or i64 %call, %shl, !dbg !216
  %shl14 = shl i64 %call9, 16, !dbg !216
  %or15 = or i64 %or, %shl14, !dbg !216
  %shl16 = shl i64 %call13, 24, !dbg !216
  %or17 = or i64 %or15, %shl16, !dbg !216
  ret i64 %or17, !dbg !216
}

define i64 @pb_encode_fixed64(i64 %0) !dbg !217 {
entry:
  %val = alloca i64, align 8, !dbg !216
  store i64 %0, ptr %val, align 8, !dbg !216
  %val1 = load i64, ptr %val, align 8, !dbg !229, !tbaa !10
  %and = and i64 %val1, 255, !dbg !229
  %b0 = alloca i64, align 8, !dbg !229
  store i64 %and, ptr %b0, align 8, !dbg !229
    #dbg_declare(ptr %b0, !219, !DIExpression(), !230)
  %val2 = load i64, ptr %val, align 8, !dbg !231, !tbaa !10
  %shr = ashr i64 %val2, 8, !dbg !231
  %and3 = and i64 %shr, 255, !dbg !231
  %b1 = alloca i64, align 8, !dbg !231
  store i64 %and3, ptr %b1, align 8, !dbg !231
    #dbg_declare(ptr %b1, !220, !DIExpression(), !232)
  %val4 = load i64, ptr %val, align 8, !dbg !233, !tbaa !10
  %shr5 = ashr i64 %val4, 16, !dbg !233
  %and6 = and i64 %shr5, 255, !dbg !233
  %b2 = alloca i64, align 8, !dbg !233
  store i64 %and6, ptr %b2, align 8, !dbg !233
    #dbg_declare(ptr %b2, !221, !DIExpression(), !234)
  %val7 = load i64, ptr %val, align 8, !dbg !235, !tbaa !10
  %shr8 = ashr i64 %val7, 24, !dbg !235
  %and9 = and i64 %shr8, 255, !dbg !235
  %b3 = alloca i64, align 8, !dbg !235
  store i64 %and9, ptr %b3, align 8, !dbg !235
    #dbg_declare(ptr %b3, !222, !DIExpression(), !236)
  %val10 = load i64, ptr %val, align 8, !dbg !237, !tbaa !10
  %shr11 = ashr i64 %val10, 32, !dbg !237
  %and12 = and i64 %shr11, 255, !dbg !237
  %b4 = alloca i64, align 8, !dbg !237
  store i64 %and12, ptr %b4, align 8, !dbg !237
    #dbg_declare(ptr %b4, !223, !DIExpression(), !238)
  %val13 = load i64, ptr %val, align 8, !dbg !239, !tbaa !10
  %shr14 = ashr i64 %val13, 40, !dbg !239
  %and15 = and i64 %shr14, 255, !dbg !239
  %b5 = alloca i64, align 8, !dbg !239
  store i64 %and15, ptr %b5, align 8, !dbg !239
    #dbg_declare(ptr %b5, !224, !DIExpression(), !240)
  %val16 = load i64, ptr %val, align 8, !dbg !241, !tbaa !10
  %shr17 = ashr i64 %val16, 48, !dbg !241
  %and18 = and i64 %shr17, 255, !dbg !241
  %b6 = alloca i64, align 8, !dbg !241
  store i64 %and18, ptr %b6, align 8, !dbg !241
    #dbg_declare(ptr %b6, !225, !DIExpression(), !242)
  %val19 = load i64, ptr %val, align 8, !dbg !243, !tbaa !10
  %shr20 = ashr i64 %val19, 56, !dbg !243
  %and21 = and i64 %shr20, 255, !dbg !243
  %b7 = alloca i64, align 8, !dbg !243
  store i64 %and21, ptr %b7, align 8, !dbg !243
    #dbg_declare(ptr %b7, !226, !DIExpression(), !244)
  %call = call i64 @pb_hex_byte(i64 %and), !dbg !245
  %call22 = call i64 @pb_hex_byte(i64 %and3), !dbg !245
  %concat = call i64 @__vela_string_concat(i64 %call, i64 %call22), !dbg !245
  %call23 = call i64 @pb_hex_byte(i64 %and6), !dbg !245
  %concat24 = call i64 @__vela_string_concat(i64 %concat, i64 %call23), !dbg !245
  %call25 = call i64 @pb_hex_byte(i64 %and9), !dbg !245
  %concat26 = call i64 @__vela_string_concat(i64 %concat24, i64 %call25), !dbg !245
  %lo = alloca i64, align 8, !dbg !245
  store i64 %concat26, ptr %lo, align 8, !dbg !245
    #dbg_declare(ptr %lo, !227, !DIExpression(), !246)
  %call27 = call i64 @pb_hex_byte(i64 %and12), !dbg !247
  %call28 = call i64 @pb_hex_byte(i64 %and15), !dbg !247
  %concat29 = call i64 @__vela_string_concat(i64 %call27, i64 %call28), !dbg !247
  %call30 = call i64 @pb_hex_byte(i64 %and18), !dbg !247
  %concat31 = call i64 @__vela_string_concat(i64 %concat29, i64 %call30), !dbg !247
  %call32 = call i64 @pb_hex_byte(i64 %and21), !dbg !247
  %concat33 = call i64 @__vela_string_concat(i64 %concat31, i64 %call32), !dbg !247
  %hi = alloca i64, align 8, !dbg !247
  store i64 %concat33, ptr %hi, align 8, !dbg !247
    #dbg_declare(ptr %hi, !228, !DIExpression(), !248)
  %istr = call i64 @__vela_i64_to_string(i64 %concat26), !dbg !249
  %istr34 = call i64 @__vela_i64_to_string(i64 %concat33), !dbg !249
  %concat35 = call i64 @__vela_string_concat(i64 %istr, i64 %istr34), !dbg !249
  ret i64 %concat35, !dbg !249
}

declare i64 @__vela_i64_to_string(i64)

define i64 @pb_decode_fixed64(i64 %0, i64 %1) !dbg !250 {
entry:
  %data = alloca i64, align 8, !dbg !249
  store i64 %0, ptr %data, align 8, !dbg !249
  %pos = alloca i64, align 8, !dbg !249
  store i64 %1, ptr %pos, align 8, !dbg !249
  %data1 = load i64, ptr %data, align 8, !dbg !262, !tbaa !10
  %pos2 = load i64, ptr %pos, align 8, !dbg !262, !tbaa !10
  %call = call i64 @pb_read_byte(i64 %data1, i64 %pos2), !dbg !262
  %b0 = alloca i64, align 8, !dbg !262
  store i64 %call, ptr %b0, align 8, !dbg !262
    #dbg_declare(ptr %b0, !252, !DIExpression(), !263)
  %data3 = load i64, ptr %data, align 8, !dbg !264, !tbaa !10
  %pos4 = load i64, ptr %pos, align 8, !dbg !264, !tbaa !10
  %add = add i64 %pos4, 1, !dbg !264
  %call5 = call i64 @pb_read_byte(i64 %data3, i64 %add), !dbg !264
  %b1 = alloca i64, align 8, !dbg !264
  store i64 %call5, ptr %b1, align 8, !dbg !264
    #dbg_declare(ptr %b1, !253, !DIExpression(), !265)
  %data6 = load i64, ptr %data, align 8, !dbg !266, !tbaa !10
  %pos7 = load i64, ptr %pos, align 8, !dbg !266, !tbaa !10
  %add8 = add i64 %pos7, 2, !dbg !266
  %call9 = call i64 @pb_read_byte(i64 %data6, i64 %add8), !dbg !266
  %b2 = alloca i64, align 8, !dbg !266
  store i64 %call9, ptr %b2, align 8, !dbg !266
    #dbg_declare(ptr %b2, !254, !DIExpression(), !267)
  %data10 = load i64, ptr %data, align 8, !dbg !268, !tbaa !10
  %pos11 = load i64, ptr %pos, align 8, !dbg !268, !tbaa !10
  %add12 = add i64 %pos11, 3, !dbg !268
  %call13 = call i64 @pb_read_byte(i64 %data10, i64 %add12), !dbg !268
  %b3 = alloca i64, align 8, !dbg !268
  store i64 %call13, ptr %b3, align 8, !dbg !268
    #dbg_declare(ptr %b3, !255, !DIExpression(), !269)
  %data14 = load i64, ptr %data, align 8, !dbg !270, !tbaa !10
  %pos15 = load i64, ptr %pos, align 8, !dbg !270, !tbaa !10
  %add16 = add i64 %pos15, 4, !dbg !270
  %call17 = call i64 @pb_read_byte(i64 %data14, i64 %add16), !dbg !270
  %b4 = alloca i64, align 8, !dbg !270
  store i64 %call17, ptr %b4, align 8, !dbg !270
    #dbg_declare(ptr %b4, !256, !DIExpression(), !271)
  %data18 = load i64, ptr %data, align 8, !dbg !272, !tbaa !10
  %pos19 = load i64, ptr %pos, align 8, !dbg !272, !tbaa !10
  %add20 = add i64 %pos19, 5, !dbg !272
  %call21 = call i64 @pb_read_byte(i64 %data18, i64 %add20), !dbg !272
  %b5 = alloca i64, align 8, !dbg !272
  store i64 %call21, ptr %b5, align 8, !dbg !272
    #dbg_declare(ptr %b5, !257, !DIExpression(), !273)
  %data22 = load i64, ptr %data, align 8, !dbg !274, !tbaa !10
  %pos23 = load i64, ptr %pos, align 8, !dbg !274, !tbaa !10
  %add24 = add i64 %pos23, 6, !dbg !274
  %call25 = call i64 @pb_read_byte(i64 %data22, i64 %add24), !dbg !274
  %b6 = alloca i64, align 8, !dbg !274
  store i64 %call25, ptr %b6, align 8, !dbg !274
    #dbg_declare(ptr %b6, !258, !DIExpression(), !275)
  %data26 = load i64, ptr %data, align 8, !dbg !276, !tbaa !10
  %pos27 = load i64, ptr %pos, align 8, !dbg !276, !tbaa !10
  %add28 = add i64 %pos27, 7, !dbg !276
  %call29 = call i64 @pb_read_byte(i64 %data26, i64 %add28), !dbg !276
  %b7 = alloca i64, align 8, !dbg !276
  store i64 %call29, ptr %b7, align 8, !dbg !276
    #dbg_declare(ptr %b7, !259, !DIExpression(), !277)
  %shl = shl i64 %call5, 8, !dbg !278
  %or = or i64 %call, %shl, !dbg !278
  %shl30 = shl i64 %call9, 16, !dbg !278
  %or31 = or i64 %or, %shl30, !dbg !278
  %shl32 = shl i64 %call13, 24, !dbg !278
  %or33 = or i64 %or31, %shl32, !dbg !278
  %lo = alloca i64, align 8, !dbg !278
  store i64 %or33, ptr %lo, align 8, !dbg !278
    #dbg_declare(ptr %lo, !260, !DIExpression(), !279)
  %shl34 = shl i64 %call21, 8, !dbg !280
  %or35 = or i64 %call17, %shl34, !dbg !280
  %shl36 = shl i64 %call25, 16, !dbg !280
  %or37 = or i64 %or35, %shl36, !dbg !280
  %shl38 = shl i64 %call29, 24, !dbg !280
  %or39 = or i64 %or37, %shl38, !dbg !280
  %hi = alloca i64, align 8, !dbg !280
  store i64 %or39, ptr %hi, align 8, !dbg !280
    #dbg_declare(ptr %hi, !261, !DIExpression(), !281)
  %shl40 = shl i64 %or39, 32, !dbg !282
  %or41 = or i64 %or33, %shl40, !dbg !282
  ret i64 %or41, !dbg !282
}

define i64 @pb_zigzag_encode(i64 %0) !dbg !283 {
entry:
  %val = alloca i64, align 8, !dbg !282
  store i64 %0, ptr %val, align 8, !dbg !282
  %val1 = load i64, ptr %val, align 8, !dbg !284, !tbaa !10
  %shl = shl i64 %val1, 1, !dbg !284
  %val2 = load i64, ptr %val, align 8, !dbg !284, !tbaa !10
  %shr = ashr i64 %val2, 63, !dbg !284
  %xor = xor i64 %shl, %shr, !dbg !284
  ret i64 %xor, !dbg !284
}

define i64 @pb_zigzag_decode(i64 %0) !dbg !285 {
entry:
  %val = alloca i64, align 8, !dbg !284
  store i64 %0, ptr %val, align 8, !dbg !284
  %val1 = load i64, ptr %val, align 8, !dbg !289, !tbaa !10
  %shr = ashr i64 %val1, 1, !dbg !289
  %half = alloca i64, align 8, !dbg !289
  store i64 %shr, ptr %half, align 8, !dbg !289
    #dbg_declare(ptr %half, !287, !DIExpression(), !290)
  %val2 = load i64, ptr %val, align 8, !dbg !291, !tbaa !10
  %and = and i64 %val2, 1, !dbg !291
  %sign = alloca i64, align 8, !dbg !291
  store i64 %and, ptr %sign, align 8, !dbg !291
    #dbg_declare(ptr %sign, !288, !DIExpression(), !292)
  %eq = icmp eq i64 %and, 0, !dbg !291
  %eq.i64 = zext i1 %eq to i64, !dbg !291
  %cond = trunc i64 %eq.i64 to i1, !dbg !291
  br i1 %cond, label %then, label %else, !dbg !291

then:                                             ; preds = %entry
  ret i64 %shr, !dbg !293

else:                                             ; preds = %entry
  br label %merge, !dbg !293

merge:                                            ; preds = %else
  %xor = xor i64 %shr, -1, !dbg !294
  ret i64 %xor, !dbg !294
}

define i64 @pb_encode_sint(i64 %0) !dbg !295 {
entry:
  %val = alloca i64, align 8, !dbg !294
  store i64 %0, ptr %val, align 8, !dbg !294
  %val1 = load i64, ptr %val, align 8, !dbg !296, !tbaa !10
  %call = call i64 @pb_zigzag_encode(i64 %val1), !dbg !296
  %call2 = call i64 @pb_encode_varint(i64 %call), !dbg !296
  ret i64 %call2, !dbg !296
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/protobuf.vl", directory: ".")
!2 = distinct !DISubprogram(name: "pb_nibble_char", linkageName: "pb_nibble_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "hex", scope: !2, file: !1, line: 19, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 19, column: 5, scope: !2)
!9 = !DILocation(line: 19, scope: !2)
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 20, column: 16, scope: !2)
!15 = !DILocation(line: 21, column: 17, scope: !2)
!16 = !DILocation(line: 22, column: 5, scope: !2)
!17 = distinct !DISubprogram(name: "pb_nibble_val", linkageName: "pb_nibble_val", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 29, column: 22, scope: !17)
!19 = !DILocation(line: 33, column: 23, scope: !17)
!20 = !DILocation(line: 37, column: 22, scope: !17)
!21 = !DILocation(line: 39, column: 5, scope: !17)
!22 = distinct !DISubprogram(name: "pb_hex_byte", linkageName: "pb_hex_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !25, !26, !27}
!24 = !DILocalVariable(name: "hi", scope: !22, file: !1, line: 44, type: !7)
!25 = !DILocalVariable(name: "lo", scope: !22, file: !1, line: 45, type: !7)
!26 = !DILocalVariable(name: "h", scope: !22, file: !1, line: 46, type: !7)
!27 = !DILocalVariable(name: "l", scope: !22, file: !1, line: 47, type: !7)
!28 = !DILocation(line: 44, column: 5, scope: !22)
!29 = !DILocation(line: 44, scope: !22)
!30 = !DILocation(line: 45, column: 5, scope: !22)
!31 = !DILocation(line: 45, scope: !22)
!32 = !DILocation(line: 46, column: 5, scope: !22)
!33 = !DILocation(line: 46, scope: !22)
!34 = !DILocation(line: 47, column: 5, scope: !22)
!35 = !DILocation(line: 47, scope: !22)
!36 = !DILocation(line: 48, column: 5, scope: !22)
!37 = distinct !DISubprogram(name: "pb_read_byte", linkageName: "pb_read_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39, !40, !41}
!39 = !DILocalVariable(name: "hex_pos", scope: !37, file: !1, line: 54, type: !7)
!40 = !DILocalVariable(name: "hi", scope: !37, file: !1, line: 56, type: !7)
!41 = !DILocalVariable(name: "lo", scope: !37, file: !1, line: 57, type: !7)
!42 = !DILocation(line: 54, column: 5, scope: !37)
!43 = !DILocation(line: 54, scope: !37)
!44 = !DILocation(line: 55, column: 36, scope: !37)
!45 = !DILocation(line: 56, column: 5, scope: !37)
!46 = !DILocation(line: 56, scope: !37)
!47 = !DILocation(line: 57, column: 5, scope: !37)
!48 = !DILocation(line: 57, scope: !37)
!49 = !DILocation(line: 58, column: 17, scope: !37)
!50 = !DILocation(line: 59, column: 17, scope: !37)
!51 = !DILocation(line: 60, column: 5, scope: !37)
!52 = distinct !DISubprogram(name: "pb_hex_byte_count", linkageName: "pb_hex_byte_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 65, column: 5, scope: !52)
!54 = distinct !DISubprogram(name: "pb_encode_varint", linkageName: "pb_encode_varint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !57, !58, !59, !60, !61}
!56 = !DILocalVariable(name: "result", scope: !54, file: !1, line: 79, type: !7)
!57 = !DILocalVariable(name: "bits", scope: !54, file: !1, line: 84, type: !7)
!58 = !DILocalVariable(name: "with_cont", scope: !54, file: !1, line: 85, type: !7)
!59 = !DILocalVariable(name: "result", scope: !54, file: !1, line: 93, type: !7)
!60 = !DILocalVariable(name: "v", scope: !54, file: !1, line: 94, type: !7)
!61 = !DILocalVariable(name: "b", scope: !54, file: !1, line: 96, type: !7)
!62 = !DILocation(line: 76, column: 19, scope: !54)
!63 = !DILocation(line: 79, column: 9, scope: !54)
!64 = !DILocation(line: 79, scope: !54)
!65 = !DILocation(line: 83, column: 9, scope: !54)
!66 = !DILocation(line: 90, column: 9, scope: !54)
!67 = !DILocation(line: 93, column: 5, scope: !54)
!68 = !DILocation(line: 93, scope: !54)
!69 = !DILocation(line: 94, column: 5, scope: !54)
!70 = !DILocation(line: 94, scope: !54)
!71 = !DILocation(line: 95, column: 5, scope: !54)
!72 = !DILocation(line: 84, column: 13, scope: !54)
!73 = !DILocation(line: 84, scope: !54)
!74 = !DILocation(line: 85, column: 13, scope: !54)
!75 = !DILocation(line: 85, scope: !54)
!76 = !DILocation(line: 86, column: 20, scope: !54)
!77 = !DILocation(line: 89, column: 16, scope: !54)
!78 = !DILocation(line: 96, column: 9, scope: !54)
!79 = !DILocation(line: 96, scope: !54)
!80 = !DILocation(line: 97, column: 11, scope: !54)
!81 = !DILocation(line: 103, column: 5, scope: !54)
!82 = !DILocation(line: 99, column: 15, scope: !54)
!83 = !DILocation(line: 101, column: 16, scope: !54)
!84 = distinct !DISubprogram(name: "pb_decode_varint", linkageName: "pb_decode_varint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87, !88, !89, !90, !91}
!86 = !DILocalVariable(name: "result", scope: !84, file: !1, line: 109, type: !7)
!87 = !DILocalVariable(name: "shift", scope: !84, file: !1, line: 110, type: !7)
!88 = !DILocalVariable(name: "offset", scope: !84, file: !1, line: 111, type: !7)
!89 = !DILocalVariable(name: "done", scope: !84, file: !1, line: 112, type: !7)
!90 = !DILocalVariable(name: "b", scope: !84, file: !1, line: 117, type: !7)
!91 = !DILocalVariable(name: "payload", scope: !84, file: !1, line: 118, type: !7)
!92 = !DILocation(line: 109, column: 5, scope: !84)
!93 = !DILocation(line: 109, scope: !84)
!94 = !DILocation(line: 110, column: 5, scope: !84)
!95 = !DILocation(line: 110, scope: !84)
!96 = !DILocation(line: 111, column: 5, scope: !84)
!97 = !DILocation(line: 111, scope: !84)
!98 = !DILocation(line: 112, column: 5, scope: !84)
!99 = !DILocation(line: 112, scope: !84)
!100 = !DILocation(line: 113, column: 5, scope: !84)
!101 = !DILocation(line: 130, column: 5, scope: !84)
!102 = !DILocation(line: 115, column: 18, scope: !84)
!103 = !DILocation(line: 117, column: 13, scope: !84)
!104 = !DILocation(line: 117, scope: !84)
!105 = !DILocation(line: 118, column: 13, scope: !84)
!106 = !DILocation(line: 118, scope: !84)
!107 = !DILocation(line: 119, column: 20, scope: !84)
!108 = !DILocation(line: 120, column: 19, scope: !84)
!109 = !DILocation(line: 121, column: 20, scope: !84)
!110 = !DILocation(line: 126, column: 22, scope: !84)
!111 = !DILocation(line: 123, column: 22, scope: !84)
!112 = distinct !DISubprogram(name: "pb_varint_len_at", linkageName: "pb_varint_len_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114, !115, !116, !117}
!114 = !DILocalVariable(name: "offset", scope: !112, file: !1, line: 135, type: !7)
!115 = !DILocalVariable(name: "count", scope: !112, file: !1, line: 136, type: !7)
!116 = !DILocalVariable(name: "done", scope: !112, file: !1, line: 137, type: !7)
!117 = !DILocalVariable(name: "b", scope: !112, file: !1, line: 142, type: !7)
!118 = !DILocation(line: 135, column: 5, scope: !112)
!119 = !DILocation(line: 135, scope: !112)
!120 = !DILocation(line: 136, column: 5, scope: !112)
!121 = !DILocation(line: 136, scope: !112)
!122 = !DILocation(line: 137, column: 5, scope: !112)
!123 = !DILocation(line: 137, scope: !112)
!124 = !DILocation(line: 138, column: 5, scope: !112)
!125 = !DILocation(line: 153, column: 5, scope: !112)
!126 = !DILocation(line: 140, column: 18, scope: !112)
!127 = !DILocation(line: 142, column: 13, scope: !112)
!128 = !DILocation(line: 142, scope: !112)
!129 = !DILocation(line: 143, column: 19, scope: !112)
!130 = !DILocation(line: 144, column: 20, scope: !112)
!131 = !DILocation(line: 149, column: 22, scope: !112)
!132 = !DILocation(line: 146, column: 22, scope: !112)
!133 = distinct !DISubprogram(name: "pb_varint_size", linkageName: "pb_varint_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136}
!135 = !DILocalVariable(name: "v", scope: !133, file: !1, line: 160, type: !7)
!136 = !DILocalVariable(name: "count", scope: !133, file: !1, line: 161, type: !7)
!137 = !DILocation(line: 158, column: 19, scope: !133)
!138 = !DILocation(line: 159, column: 18, scope: !133)
!139 = !DILocation(line: 160, column: 5, scope: !133)
!140 = !DILocation(line: 160, scope: !133)
!141 = !DILocation(line: 161, column: 5, scope: !133)
!142 = !DILocation(line: 161, scope: !133)
!143 = !DILocation(line: 162, column: 5, scope: !133)
!144 = !DILocation(line: 163, column: 11, scope: !133)
!145 = !DILocation(line: 164, column: 15, scope: !133)
!146 = !DILocation(line: 166, column: 5, scope: !133)
!147 = distinct !DISubprogram(name: "pb_encode_tag", linkageName: "pb_encode_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149}
!149 = !DILocalVariable(name: "tag_val", scope: !147, file: !1, line: 175, type: !7)
!150 = !DILocation(line: 175, column: 5, scope: !147)
!151 = !DILocation(line: 175, scope: !147)
!152 = !DILocation(line: 176, column: 5, scope: !147)
!153 = distinct !DISubprogram(name: "pb_decode_tag_field", linkageName: "pb_decode_tag_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!154 = !DILocation(line: 181, column: 5, scope: !153)
!155 = distinct !DISubprogram(name: "pb_decode_tag_type", linkageName: "pb_decode_tag_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!156 = !DILocation(line: 186, column: 5, scope: !155)
!157 = distinct !DISubprogram(name: "pb_wire_type_name", linkageName: "pb_wire_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!158 = !DILocation(line: 191, column: 18, scope: !157)
!159 = !DILocation(line: 192, column: 18, scope: !157)
!160 = !DILocation(line: 193, column: 18, scope: !157)
!161 = !DILocation(line: 194, column: 18, scope: !157)
!162 = !DILocation(line: 195, column: 5, scope: !157)
!163 = distinct !DISubprogram(name: "pb_encode_length_delimited", linkageName: "pb_encode_length_delimited", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !164)
!164 = !{!165, !166, !167}
!165 = !DILocalVariable(name: "tag", scope: !163, file: !1, line: 205, type: !7)
!166 = !DILocalVariable(name: "byte_count", scope: !163, file: !1, line: 206, type: !7)
!167 = !DILocalVariable(name: "len_enc", scope: !163, file: !1, line: 207, type: !7)
!168 = !DILocation(line: 205, column: 5, scope: !163)
!169 = !DILocation(line: 205, scope: !163)
!170 = !DILocation(line: 206, column: 5, scope: !163)
!171 = !DILocation(line: 206, scope: !163)
!172 = !DILocation(line: 207, column: 5, scope: !163)
!173 = !DILocation(line: 207, scope: !163)
!174 = !DILocation(line: 208, column: 5, scope: !163)
!175 = distinct !DISubprogram(name: "pb_encode_fixed32", linkageName: "pb_encode_fixed32", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177, !178, !179, !180, !181, !182, !183, !184}
!177 = !DILocalVariable(name: "b0", scope: !175, file: !1, line: 217, type: !7)
!178 = !DILocalVariable(name: "b1", scope: !175, file: !1, line: 218, type: !7)
!179 = !DILocalVariable(name: "b2", scope: !175, file: !1, line: 219, type: !7)
!180 = !DILocalVariable(name: "b3", scope: !175, file: !1, line: 220, type: !7)
!181 = !DILocalVariable(name: "h0", scope: !175, file: !1, line: 221, type: !7)
!182 = !DILocalVariable(name: "h1", scope: !175, file: !1, line: 222, type: !7)
!183 = !DILocalVariable(name: "h2", scope: !175, file: !1, line: 223, type: !7)
!184 = !DILocalVariable(name: "h3", scope: !175, file: !1, line: 224, type: !7)
!185 = !DILocation(line: 217, column: 5, scope: !175)
!186 = !DILocation(line: 217, scope: !175)
!187 = !DILocation(line: 218, column: 5, scope: !175)
!188 = !DILocation(line: 218, scope: !175)
!189 = !DILocation(line: 219, column: 5, scope: !175)
!190 = !DILocation(line: 219, scope: !175)
!191 = !DILocation(line: 220, column: 5, scope: !175)
!192 = !DILocation(line: 220, scope: !175)
!193 = !DILocation(line: 221, column: 5, scope: !175)
!194 = !DILocation(line: 221, scope: !175)
!195 = !DILocation(line: 222, column: 5, scope: !175)
!196 = !DILocation(line: 222, scope: !175)
!197 = !DILocation(line: 223, column: 5, scope: !175)
!198 = !DILocation(line: 223, scope: !175)
!199 = !DILocation(line: 224, column: 5, scope: !175)
!200 = !DILocation(line: 224, scope: !175)
!201 = !DILocation(line: 225, column: 5, scope: !175)
!202 = distinct !DISubprogram(name: "pb_decode_fixed32", linkageName: "pb_decode_fixed32", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !203)
!203 = !{!204, !205, !206, !207}
!204 = !DILocalVariable(name: "b0", scope: !202, file: !1, line: 230, type: !7)
!205 = !DILocalVariable(name: "b1", scope: !202, file: !1, line: 231, type: !7)
!206 = !DILocalVariable(name: "b2", scope: !202, file: !1, line: 232, type: !7)
!207 = !DILocalVariable(name: "b3", scope: !202, file: !1, line: 233, type: !7)
!208 = !DILocation(line: 230, column: 5, scope: !202)
!209 = !DILocation(line: 230, scope: !202)
!210 = !DILocation(line: 231, column: 5, scope: !202)
!211 = !DILocation(line: 231, scope: !202)
!212 = !DILocation(line: 232, column: 5, scope: !202)
!213 = !DILocation(line: 232, scope: !202)
!214 = !DILocation(line: 233, column: 5, scope: !202)
!215 = !DILocation(line: 233, scope: !202)
!216 = !DILocation(line: 234, column: 5, scope: !202)
!217 = distinct !DISubprogram(name: "pb_encode_fixed64", linkageName: "pb_encode_fixed64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !218)
!218 = !{!219, !220, !221, !222, !223, !224, !225, !226, !227, !228}
!219 = !DILocalVariable(name: "b0", scope: !217, file: !1, line: 239, type: !7)
!220 = !DILocalVariable(name: "b1", scope: !217, file: !1, line: 240, type: !7)
!221 = !DILocalVariable(name: "b2", scope: !217, file: !1, line: 241, type: !7)
!222 = !DILocalVariable(name: "b3", scope: !217, file: !1, line: 242, type: !7)
!223 = !DILocalVariable(name: "b4", scope: !217, file: !1, line: 243, type: !7)
!224 = !DILocalVariable(name: "b5", scope: !217, file: !1, line: 244, type: !7)
!225 = !DILocalVariable(name: "b6", scope: !217, file: !1, line: 245, type: !7)
!226 = !DILocalVariable(name: "b7", scope: !217, file: !1, line: 246, type: !7)
!227 = !DILocalVariable(name: "lo", scope: !217, file: !1, line: 247, type: !7)
!228 = !DILocalVariable(name: "hi", scope: !217, file: !1, line: 248, type: !7)
!229 = !DILocation(line: 239, column: 5, scope: !217)
!230 = !DILocation(line: 239, scope: !217)
!231 = !DILocation(line: 240, column: 5, scope: !217)
!232 = !DILocation(line: 240, scope: !217)
!233 = !DILocation(line: 241, column: 5, scope: !217)
!234 = !DILocation(line: 241, scope: !217)
!235 = !DILocation(line: 242, column: 5, scope: !217)
!236 = !DILocation(line: 242, scope: !217)
!237 = !DILocation(line: 243, column: 5, scope: !217)
!238 = !DILocation(line: 243, scope: !217)
!239 = !DILocation(line: 244, column: 5, scope: !217)
!240 = !DILocation(line: 244, scope: !217)
!241 = !DILocation(line: 245, column: 5, scope: !217)
!242 = !DILocation(line: 245, scope: !217)
!243 = !DILocation(line: 246, column: 5, scope: !217)
!244 = !DILocation(line: 246, scope: !217)
!245 = !DILocation(line: 247, column: 5, scope: !217)
!246 = !DILocation(line: 247, scope: !217)
!247 = !DILocation(line: 248, column: 5, scope: !217)
!248 = !DILocation(line: 248, scope: !217)
!249 = !DILocation(line: 249, column: 5, scope: !217)
!250 = distinct !DISubprogram(name: "pb_decode_fixed64", linkageName: "pb_decode_fixed64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !251)
!251 = !{!252, !253, !254, !255, !256, !257, !258, !259, !260, !261}
!252 = !DILocalVariable(name: "b0", scope: !250, file: !1, line: 254, type: !7)
!253 = !DILocalVariable(name: "b1", scope: !250, file: !1, line: 255, type: !7)
!254 = !DILocalVariable(name: "b2", scope: !250, file: !1, line: 256, type: !7)
!255 = !DILocalVariable(name: "b3", scope: !250, file: !1, line: 257, type: !7)
!256 = !DILocalVariable(name: "b4", scope: !250, file: !1, line: 258, type: !7)
!257 = !DILocalVariable(name: "b5", scope: !250, file: !1, line: 259, type: !7)
!258 = !DILocalVariable(name: "b6", scope: !250, file: !1, line: 260, type: !7)
!259 = !DILocalVariable(name: "b7", scope: !250, file: !1, line: 261, type: !7)
!260 = !DILocalVariable(name: "lo", scope: !250, file: !1, line: 262, type: !7)
!261 = !DILocalVariable(name: "hi", scope: !250, file: !1, line: 263, type: !7)
!262 = !DILocation(line: 254, column: 5, scope: !250)
!263 = !DILocation(line: 254, scope: !250)
!264 = !DILocation(line: 255, column: 5, scope: !250)
!265 = !DILocation(line: 255, scope: !250)
!266 = !DILocation(line: 256, column: 5, scope: !250)
!267 = !DILocation(line: 256, scope: !250)
!268 = !DILocation(line: 257, column: 5, scope: !250)
!269 = !DILocation(line: 257, scope: !250)
!270 = !DILocation(line: 258, column: 5, scope: !250)
!271 = !DILocation(line: 258, scope: !250)
!272 = !DILocation(line: 259, column: 5, scope: !250)
!273 = !DILocation(line: 259, scope: !250)
!274 = !DILocation(line: 260, column: 5, scope: !250)
!275 = !DILocation(line: 260, scope: !250)
!276 = !DILocation(line: 261, column: 5, scope: !250)
!277 = !DILocation(line: 261, scope: !250)
!278 = !DILocation(line: 262, column: 5, scope: !250)
!279 = !DILocation(line: 262, scope: !250)
!280 = !DILocation(line: 263, column: 5, scope: !250)
!281 = !DILocation(line: 263, scope: !250)
!282 = !DILocation(line: 264, column: 5, scope: !250)
!283 = distinct !DISubprogram(name: "pb_zigzag_encode", linkageName: "pb_zigzag_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!284 = !DILocation(line: 274, column: 5, scope: !283)
!285 = distinct !DISubprogram(name: "pb_zigzag_decode", linkageName: "pb_zigzag_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !286)
!286 = !{!287, !288}
!287 = !DILocalVariable(name: "half", scope: !285, file: !1, line: 280, type: !7)
!288 = !DILocalVariable(name: "sign", scope: !285, file: !1, line: 281, type: !7)
!289 = !DILocation(line: 280, column: 5, scope: !285)
!290 = !DILocation(line: 280, scope: !285)
!291 = !DILocation(line: 281, column: 5, scope: !285)
!292 = !DILocation(line: 281, scope: !285)
!293 = !DILocation(line: 283, column: 9, scope: !285)
!294 = !DILocation(line: 286, column: 5, scope: !285)
!295 = distinct !DISubprogram(name: "pb_encode_sint", linkageName: "pb_encode_sint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!296 = !DILocation(line: 291, column: 5, scope: !295)
