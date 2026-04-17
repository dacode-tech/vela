; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/protobuf.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/protobuf.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"0123456789abcdef\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"00\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"pb_hex_byte(with_cont)}\00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"01\00" }>
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"pb_hex_byte(b)}\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"varint\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.14 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"pb_hex_byte(b0)}\00" }>
@.vstr.15 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"pb_hex_byte(b1)}\00" }>
@.vstr.16 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"pb_hex_byte(b2)}\00" }>
@.vstr.17 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"pb_hex_byte(b3)}\00" }>
@.vstr.18 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"pb_hex_byte(b4)}\00" }>
@.vstr.19 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"pb_hex_byte(b5)}\00" }>
@.vstr.20 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"pb_hex_byte(b6)}\00" }>
@.vstr.21 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"pb_hex_byte(b7)}\00" }>

declare void @println(ptr)

define internal ptr @pb_nibble_char(i64 %0) !dbg !2 {
entry:
  %n = alloca i64, align 8
  store i64 %0, ptr %n, align 8
  %hex = alloca i64, align 8, !dbg !8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %hex, align 8, !dbg !8
    #dbg_declare(ptr %hex, !6, !DIExpression(), !9)
  %n1 = load i64, ptr %n, align 8, !dbg !8
  %lt = icmp slt i64 %n1, 0, !dbg !8
  %lt.i64 = zext i1 %lt to i64, !dbg !8
  %cond = trunc i64 %lt.i64 to i1, !dbg !8
  br i1 %cond, label %then, label %else, !dbg !8

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !10

else:                                             ; preds = %entry
  br label %merge, !dbg !10

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !10
  %gt = icmp sgt i64 %n2, 15, !dbg !10
  %gt.i64 = zext i1 %gt to i64, !dbg !10
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !10
  br i1 %cond3, label %then4, label %else5, !dbg !10

then4:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !11

else5:                                            ; preds = %merge
  br label %merge6, !dbg !11

merge6:                                           ; preds = %else5
  %n7 = load i64, ptr %n, align 8, !dbg !12
  %n8 = load i64, ptr %n, align 8, !dbg !12
  %add = add i64 %n8, 1, !dbg !12
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %n7, i64 %add), !dbg !12
  %r.nat = ptrtoint ptr %call to i64, !dbg !12
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !12
  ret ptr %ret.ptr, !dbg !12
}

declare ptr @slice(ptr, i64, i64)

define internal i64 @pb_nibble_val(i64 %0) !dbg !13 {
entry:
  %b = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %b, align 8, !dbg !12
  %b1 = load i64, ptr %b, align 8, !dbg !12
  %ge = icmp sge i64 %b1, 48, !dbg !12
  %ge.i64 = zext i1 %ge to i64, !dbg !12
  %cond = trunc i64 %ge.i64 to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !12
  %le = icmp sle i64 %b2, 57, !dbg !12
  %le.i64 = zext i1 %le to i64, !dbg !12
  %cond3 = trunc i64 %le.i64 to i1, !dbg !12
  br i1 %cond3, label %then4, label %else5, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !14
  %b8 = load i64, ptr %b, align 8, !dbg !14
  %ge9 = icmp sge i64 %b8, 97, !dbg !14
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !14
  %cond11 = trunc i64 %ge.i6410 to i1, !dbg !14
  br i1 %cond11, label %then12, label %else13, !dbg !14

then4:                                            ; preds = %then
  %b7 = load i64, ptr %b, align 8, !dbg !14
  %sub = sub i64 %b7, 48, !dbg !14
  ret i64 %sub, !dbg !14

else5:                                            ; preds = %then
  br label %merge6, !dbg !14

merge6:                                           ; preds = %else5
  br label %merge, !dbg !14

then12:                                           ; preds = %merge
  %b15 = load i64, ptr %b, align 8, !dbg !14
  %le16 = icmp sle i64 %b15, 102, !dbg !14
  %le.i6417 = zext i1 %le16 to i64, !dbg !14
  %cond18 = trunc i64 %le.i6417 to i1, !dbg !14
  br i1 %cond18, label %then19, label %else20, !dbg !14

else13:                                           ; preds = %merge
  br label %merge14, !dbg !15

merge14:                                          ; preds = %else13, %merge21
  %ifval24 = phi i64 [ 0, %merge21 ], [ 0, %else13 ], !dbg !15
  %b25 = load i64, ptr %b, align 8, !dbg !15
  %ge26 = icmp sge i64 %b25, 65, !dbg !15
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !15
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !15
  br i1 %cond28, label %then29, label %else30, !dbg !15

then19:                                           ; preds = %then12
  %b22 = load i64, ptr %b, align 8, !dbg !15
  %sub23 = sub i64 %b22, 97, !dbg !15
  %add = add i64 %sub23, 10, !dbg !15
  ret i64 %add, !dbg !15

else20:                                           ; preds = %then12
  br label %merge21, !dbg !15

merge21:                                          ; preds = %else20
  br label %merge14, !dbg !15

then29:                                           ; preds = %merge14
  %b32 = load i64, ptr %b, align 8, !dbg !15
  %le33 = icmp sle i64 %b32, 70, !dbg !15
  %le.i6434 = zext i1 %le33 to i64, !dbg !15
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !15
  br i1 %cond35, label %then36, label %else37, !dbg !15

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !16

merge31:                                          ; preds = %else30, %merge38
  %ifval42 = phi i64 [ 0, %merge38 ], [ 0, %else30 ], !dbg !16
  ret i64 -1, !dbg !17

then36:                                           ; preds = %then29
  %b39 = load i64, ptr %b, align 8, !dbg !16
  %sub40 = sub i64 %b39, 65, !dbg !16
  %add41 = add i64 %sub40, 10, !dbg !16
  ret i64 %add41, !dbg !16

else37:                                           ; preds = %then29
  br label %merge38, !dbg !16

merge38:                                          ; preds = %else37
  br label %merge31, !dbg !16
}

define internal ptr @pb_hex_byte(i64 %0) !dbg !18 {
entry:
  %val = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %val, align 8, !dbg !17
  %val1 = load i64, ptr %val, align 8, !dbg !24
  %shr = ashr i64 %val1, 4, !dbg !24
  %and = and i64 %shr, 15, !dbg !24
  %hi = alloca i64, align 8, !dbg !24
  store i64 %and, ptr %hi, align 8, !dbg !24
    #dbg_declare(ptr %hi, !20, !DIExpression(), !25)
  %val2 = load i64, ptr %val, align 8, !dbg !26
  %and3 = and i64 %val2, 15, !dbg !26
  %lo = alloca i64, align 8, !dbg !26
  store i64 %and3, ptr %lo, align 8, !dbg !26
    #dbg_declare(ptr %lo, !21, !DIExpression(), !27)
  %call = call ptr @pb_nibble_char(i64 %and), !dbg !28
  %r.nat = ptrtoint ptr %call to i64, !dbg !28
  %h = alloca i64, align 8, !dbg !28
  store i64 %r.nat, ptr %h, align 8, !dbg !28
    #dbg_declare(ptr %h, !22, !DIExpression(), !29)
  %call4 = call ptr @pb_nibble_char(i64 %and3), !dbg !30
  %r.nat5 = ptrtoint ptr %call4 to i64, !dbg !30
  %l = alloca i64, align 8, !dbg !30
  store i64 %r.nat5, ptr %l, align 8, !dbg !30
    #dbg_declare(ptr %l, !23, !DIExpression(), !31)
  %concat = call ptr @__vela_string_concat(i64 %r.nat, i64 %r.nat5), !dbg !32
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !32
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32
}

declare ptr @__vela_string_concat(ptr, ptr)

define internal i64 @pb_read_byte(ptr %0, i64 %1) !dbg !33 {
entry:
  %data = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %data, align 8, !dbg !32
  %byte_pos = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %byte_pos, align 8, !dbg !32
  %byte_pos1 = load i64, ptr %byte_pos, align 8, !dbg !38
  %mul = mul i64 %byte_pos1, 2, !dbg !38
  %hex_pos = alloca i64, align 8, !dbg !38
  store i64 %mul, ptr %hex_pos, align 8, !dbg !38
    #dbg_declare(ptr %hex_pos, !35, !DIExpression(), !39)
  %add = add i64 %mul, 1, !dbg !38
  %data2 = load ptr, ptr %data, align 8, !dbg !38
  %v.i64 = ptrtoint ptr %data2 to i64, !dbg !38
  %call = call i64 @len(i64 %v.i64), !dbg !38
  %ge = icmp sge i64 %add, %call, !dbg !38
  %ge.i64 = zext i1 %ge to i64, !dbg !38
  %cond = trunc i64 %ge.i64 to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret i64 0, !dbg !40

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else
  %data3 = load ptr, ptr %data, align 8, !dbg !41
  %v.i644 = ptrtoint ptr %data3 to i64, !dbg !41
  %chr = call i64 @byte_at(i64 %v.i644, i64 %mul), !dbg !41
  %call5 = call i64 @pb_nibble_val(i64 %chr), !dbg !41
  %hi = alloca i64, align 8, !dbg !41
  store i64 %call5, ptr %hi, align 8, !dbg !41
    #dbg_declare(ptr %hi, !36, !DIExpression(), !42)
  %data6 = load ptr, ptr %data, align 8, !dbg !43
  %v.i647 = ptrtoint ptr %data6 to i64, !dbg !43
  %add8 = add i64 %mul, 1, !dbg !43
  %chr9 = call i64 @byte_at(i64 %v.i647, i64 %add8), !dbg !43
  %call10 = call i64 @pb_nibble_val(i64 %chr9), !dbg !43
  %lo = alloca i64, align 8, !dbg !43
  store i64 %call10, ptr %lo, align 8, !dbg !43
    #dbg_declare(ptr %lo, !37, !DIExpression(), !44)
  %lt = icmp slt i64 %call5, 0, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond11, label %then12, label %else13, !dbg !43

then12:                                           ; preds = %merge
  ret i64 0, !dbg !45

else13:                                           ; preds = %merge
  br label %merge14, !dbg !45

merge14:                                          ; preds = %else13
  %lt15 = icmp slt i64 %call10, 0, !dbg !45
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !45
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !45
  br i1 %cond17, label %then18, label %else19, !dbg !45

then18:                                           ; preds = %merge14
  ret i64 0, !dbg !46

else19:                                           ; preds = %merge14
  br label %merge20, !dbg !46

merge20:                                          ; preds = %else19
  %shl = shl i64 %call5, 4, !dbg !47
  %or = or i64 %shl, %call10, !dbg !47
  ret i64 %or, !dbg !47
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i64 @pb_hex_byte_count(ptr %0) !dbg !48 {
entry:
  %data = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %data, align 8, !dbg !47
  %data1 = load ptr, ptr %data, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %data1 to i64, !dbg !49
  %call = call i64 @len(i64 %v.i64), !dbg !49
  %div = sdiv i64 %call, 2, !dbg !49
  ret i64 %div, !dbg !49
}

define ptr @pb_encode_varint(i64 %0) !dbg !50 {
entry:
  %val = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %val, align 8, !dbg !49
  %val1 = load i64, ptr %val, align 8, !dbg !49
  %eq = icmp eq i64 %val1, 0, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %cond = trunc i64 %eq.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !58
  %lt = icmp slt i64 %val2, 0, !dbg !58
  %lt.i64 = zext i1 %lt to i64, !dbg !58
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !58
  br i1 %cond3, label %then4, label %else5, !dbg !58

then4:                                            ; preds = %merge
  %result = alloca ptr, align 8, !dbg !59
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !59
    #dbg_declare(ptr %result, !52, !DIExpression(), !60)
  %i = alloca i64, align 8, !dbg !61
  store i64 0, ptr %i, align 8, !dbg !61
  br label %for.cond, !dbg !61

else5:                                            ; preds = %merge
  br label %merge6, !dbg !62

merge6:                                           ; preds = %else5
  %result15 = alloca ptr, align 8, !dbg !63
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %result15, align 8, !dbg !63
    #dbg_declare(ptr %result15, !55, !DIExpression(), !64)
  %v = alloca i64, align 8, !dbg !65
  %val16 = load i64, ptr %val, align 8, !dbg !65
  store i64 %val16, ptr %v, align 8, !dbg !65
    #dbg_declare(ptr %v, !56, !DIExpression(), !66)
  br label %while.cond, !dbg !67

for.cond:                                         ; preds = %for.inc, %then4
  %i7 = load i64, ptr %i, align 8, !dbg !61
  %cmp = icmp slt i64 %i7, 9, !dbg !61
  br i1 %cmp, label %for.body, label %for.end, !dbg !61

for.body:                                         ; preds = %for.cond
  %val8 = load i64, ptr %val, align 8, !dbg !68
  %i9 = load i64, ptr %i, align 8, !dbg !68
  %mul = mul i64 %i9, 7, !dbg !68
  %shr = ashr i64 %val8, %mul, !dbg !68
  %and = and i64 %shr, 127, !dbg !68
  %bits = alloca i64, align 8, !dbg !68
  store i64 %and, ptr %bits, align 8, !dbg !68
    #dbg_declare(ptr %bits, !53, !DIExpression(), !69)
  %or = or i64 %and, 128, !dbg !70
  %with_cont = alloca i64, align 8, !dbg !70
  store i64 %or, ptr %with_cont, align 8, !dbg !70
    #dbg_declare(ptr %with_cont, !54, !DIExpression(), !71)
  %result10 = load ptr, ptr %result, align 8, !dbg !72
  %concat = call ptr @__vela_string_concat(ptr %result10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !72
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !72
  store i64 %concat.i64, ptr %result, align 8, !dbg !72
  br label %for.inc, !dbg !72

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !72
  %i.next = add i64 %i.cur, 1, !dbg !72
  store i64 %i.next, ptr %i, align 8, !dbg !72
  br label %for.cond, !dbg !72

for.end:                                          ; preds = %for.cond
  %result11 = load ptr, ptr %result, align 8, !dbg !73
  %concat12 = call ptr @__vela_string_concat(ptr %result11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !73
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !73
  store i64 %concat.i6413, ptr %result, align 8, !dbg !73
  %result14 = load ptr, ptr %result, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %result14 to i64, !dbg !62
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !62
  ret ptr %ret.ptr, !dbg !62

while.cond:                                       ; preds = %merge29, %merge6
  %v17 = load i64, ptr %v, align 8, !dbg !67
  %gt = icmp sgt i64 %v17, 0, !dbg !67
  %gt.i64 = zext i1 %gt to i64, !dbg !67
  %cond18 = trunc i64 %gt.i64 to i1, !dbg !67
  br i1 %cond18, label %while.body, label %while.end, !dbg !67

while.body:                                       ; preds = %while.cond
  %b = alloca i64, align 8, !dbg !74
  %v19 = load i64, ptr %v, align 8, !dbg !74
  %and20 = and i64 %v19, 127, !dbg !74
  store i64 %and20, ptr %b, align 8, !dbg !74
    #dbg_declare(ptr %b, !57, !DIExpression(), !75)
  %v21 = load i64, ptr %v, align 8, !dbg !76
  %shr22 = ashr i64 %v21, 7, !dbg !76
  store i64 %shr22, ptr %v, align 8, !dbg !76
  %v23 = load i64, ptr %v, align 8, !dbg !76
  %gt24 = icmp sgt i64 %v23, 0, !dbg !76
  %gt.i6425 = zext i1 %gt24 to i64, !dbg !76
  %cond26 = trunc i64 %gt.i6425 to i1, !dbg !76
  br i1 %cond26, label %then27, label %else28, !dbg !76

while.end:                                        ; preds = %while.cond
  %result35 = load ptr, ptr %result15, align 8, !dbg !77
  %v.i6436 = ptrtoint ptr %result35 to i64, !dbg !77
  %ret.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !77
  ret ptr %ret.ptr37, !dbg !77

then27:                                           ; preds = %while.body
  %b30 = load i64, ptr %b, align 8, !dbg !78
  %or31 = or i64 %b30, 128, !dbg !78
  store i64 %or31, ptr %b, align 8, !dbg !78
  br label %merge29, !dbg !78

else28:                                           ; preds = %while.body
  br label %merge29, !dbg !78

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ %or31, %then27 ], [ 0, %else28 ], !dbg !78
  %result32 = load ptr, ptr %result15, align 8, !dbg !79
  %concat33 = call ptr @__vela_string_concat(ptr %result32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !79
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !79
  store i64 %concat.i6434, ptr %result15, align 8, !dbg !79
  br label %while.cond, !dbg !79
}

define i64 @pb_decode_varint(ptr %0, i64 %1) !dbg !80 {
entry:
  %data = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %data, align 8, !dbg !77
  %pos = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %pos, align 8, !dbg !77
  %result = alloca i64, align 8, !dbg !88
  store i64 0, ptr %result, align 8, !dbg !88
    #dbg_declare(ptr %result, !82, !DIExpression(), !89)
  %shift = alloca i64, align 8, !dbg !90
  store i64 0, ptr %shift, align 8, !dbg !90
    #dbg_declare(ptr %shift, !83, !DIExpression(), !91)
  %offset = alloca i64, align 8, !dbg !92
  %pos1 = load i64, ptr %pos, align 8, !dbg !92
  store i64 %pos1, ptr %offset, align 8, !dbg !92
    #dbg_declare(ptr %offset, !84, !DIExpression(), !93)
  %done = alloca i64, align 8, !dbg !94
  store i64 0, ptr %done, align 8, !dbg !94
    #dbg_declare(ptr %done, !85, !DIExpression(), !95)
  br label %while.cond, !dbg !96

while.cond:                                       ; preds = %merge, %entry
  %done2 = load i64, ptr %done, align 8, !dbg !96
  %not.cmp = icmp eq i64 %done2, 0, !dbg !96
  %not = zext i1 %not.cmp to i64, !dbg !96
  %cond = trunc i64 %not to i1, !dbg !96
  br i1 %cond, label %while.body, label %while.end, !dbg !96

while.body:                                       ; preds = %while.cond
  %offset3 = load i64, ptr %offset, align 8, !dbg !96
  %data4 = load ptr, ptr %data, align 8, !dbg !96
  %v.i64 = ptrtoint ptr %data4 to i64, !dbg !96
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !96
  %call = call i64 @pb_hex_byte_count(ptr %a.ptr), !dbg !96
  %ge = icmp sge i64 %offset3, %call, !dbg !96
  %ge.i64 = zext i1 %ge to i64, !dbg !96
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !96
  br i1 %cond5, label %then, label %else, !dbg !96

while.end:                                        ; preds = %while.cond
  %result30 = load i64, ptr %result, align 8, !dbg !97
  ret i64 %result30, !dbg !97

then:                                             ; preds = %while.body
  store i64 1, ptr %done, align 8, !dbg !98
  br label %merge, !dbg !98

else:                                             ; preds = %while.body
  %data6 = load ptr, ptr %data, align 8, !dbg !99
  %v.i647 = ptrtoint ptr %data6 to i64, !dbg !99
  %offset8 = load i64, ptr %offset, align 8, !dbg !99
  %a.ptr9 = inttoptr i64 %v.i647 to ptr, !dbg !99
  %call10 = call i64 @pb_read_byte(ptr %a.ptr9, i64 %offset8), !dbg !99
  %b = alloca i64, align 8, !dbg !99
  store i64 %call10, ptr %b, align 8, !dbg !99
    #dbg_declare(ptr %b, !86, !DIExpression(), !100)
  %and = and i64 %call10, 127, !dbg !101
  %payload = alloca i64, align 8, !dbg !101
  store i64 %and, ptr %payload, align 8, !dbg !101
    #dbg_declare(ptr %payload, !87, !DIExpression(), !102)
  %result11 = load i64, ptr %result, align 8, !dbg !103
  %shift12 = load i64, ptr %shift, align 8, !dbg !103
  %shl = shl i64 %and, %shift12, !dbg !103
  %or = or i64 %result11, %shl, !dbg !103
  store i64 %or, ptr %result, align 8, !dbg !103
  %shift13 = load i64, ptr %shift, align 8, !dbg !104
  %add = add i64 %shift13, 7, !dbg !104
  store i64 %add, ptr %shift, align 8, !dbg !104
  %offset14 = load i64, ptr %offset, align 8, !dbg !105
  %add15 = add i64 %offset14, 1, !dbg !105
  store i64 %add15, ptr %offset, align 8, !dbg !105
  %and16 = and i64 %call10, 128, !dbg !105
  %eq = icmp eq i64 %and16, 0, !dbg !105
  %eq.i64 = zext i1 %eq to i64, !dbg !105
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !105
  br i1 %cond17, label %then18, label %else19, !dbg !105

merge:                                            ; preds = %merge27, %then
  %ifval29 = phi i64 [ 1, %then ], [ %ifval28, %merge27 ], !dbg !106
  br label %while.cond, !dbg !106

then18:                                           ; preds = %else
  store i64 1, ptr %done, align 8, !dbg !107
  br label %merge20, !dbg !107

else19:                                           ; preds = %else
  br label %merge20, !dbg !107

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ 1, %then18 ], [ 0, %else19 ], !dbg !107
  %shift21 = load i64, ptr %shift, align 8, !dbg !107
  %ge22 = icmp sge i64 %shift21, 70, !dbg !107
  %ge.i6423 = zext i1 %ge22 to i64, !dbg !107
  %cond24 = trunc i64 %ge.i6423 to i1, !dbg !107
  br i1 %cond24, label %then25, label %else26, !dbg !107

then25:                                           ; preds = %merge20
  store i64 1, ptr %done, align 8, !dbg !106
  br label %merge27, !dbg !106

else26:                                           ; preds = %merge20
  br label %merge27, !dbg !106

merge27:                                          ; preds = %else26, %then25
  %ifval28 = phi i64 [ 1, %then25 ], [ 0, %else26 ], !dbg !106
  br label %merge, !dbg !106
}

define internal i64 @pb_varint_len_at(ptr %0, i64 %1) !dbg !108 {
entry:
  %data = alloca ptr, align 8, !dbg !97
  store ptr %0, ptr %data, align 8, !dbg !97
  %pos = alloca i64, align 8, !dbg !97
  store i64 %1, ptr %pos, align 8, !dbg !97
  %offset = alloca i64, align 8, !dbg !114
  %pos1 = load i64, ptr %pos, align 8, !dbg !114
  store i64 %pos1, ptr %offset, align 8, !dbg !114
    #dbg_declare(ptr %offset, !110, !DIExpression(), !115)
  %count = alloca i64, align 8, !dbg !116
  store i64 0, ptr %count, align 8, !dbg !116
    #dbg_declare(ptr %count, !111, !DIExpression(), !117)
  %done = alloca i64, align 8, !dbg !118
  store i64 0, ptr %done, align 8, !dbg !118
    #dbg_declare(ptr %done, !112, !DIExpression(), !119)
  br label %while.cond, !dbg !120

while.cond:                                       ; preds = %merge, %entry
  %done2 = load i64, ptr %done, align 8, !dbg !120
  %not.cmp = icmp eq i64 %done2, 0, !dbg !120
  %not = zext i1 %not.cmp to i64, !dbg !120
  %cond = trunc i64 %not to i1, !dbg !120
  br i1 %cond, label %while.body, label %while.end, !dbg !120

while.body:                                       ; preds = %while.cond
  %offset3 = load i64, ptr %offset, align 8, !dbg !120
  %data4 = load ptr, ptr %data, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %data4 to i64, !dbg !120
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !120
  %call = call i64 @pb_hex_byte_count(ptr %a.ptr), !dbg !120
  %ge = icmp sge i64 %offset3, %call, !dbg !120
  %ge.i64 = zext i1 %ge to i64, !dbg !120
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !120
  br i1 %cond5, label %then, label %else, !dbg !120

while.end:                                        ; preds = %while.cond
  %count27 = load i64, ptr %count, align 8, !dbg !121
  ret i64 %count27, !dbg !121

then:                                             ; preds = %while.body
  store i64 1, ptr %done, align 8, !dbg !122
  br label %merge, !dbg !122

else:                                             ; preds = %while.body
  %data6 = load ptr, ptr %data, align 8, !dbg !123
  %v.i647 = ptrtoint ptr %data6 to i64, !dbg !123
  %offset8 = load i64, ptr %offset, align 8, !dbg !123
  %a.ptr9 = inttoptr i64 %v.i647 to ptr, !dbg !123
  %call10 = call i64 @pb_read_byte(ptr %a.ptr9, i64 %offset8), !dbg !123
  %b = alloca i64, align 8, !dbg !123
  store i64 %call10, ptr %b, align 8, !dbg !123
    #dbg_declare(ptr %b, !113, !DIExpression(), !124)
  %count11 = load i64, ptr %count, align 8, !dbg !125
  %add = add i64 %count11, 1, !dbg !125
  store i64 %add, ptr %count, align 8, !dbg !125
  %offset12 = load i64, ptr %offset, align 8, !dbg !126
  %add13 = add i64 %offset12, 1, !dbg !126
  store i64 %add13, ptr %offset, align 8, !dbg !126
  %and = and i64 %call10, 128, !dbg !126
  %eq = icmp eq i64 %and, 0, !dbg !126
  %eq.i64 = zext i1 %eq to i64, !dbg !126
  %cond14 = trunc i64 %eq.i64 to i1, !dbg !126
  br i1 %cond14, label %then15, label %else16, !dbg !126

merge:                                            ; preds = %merge24, %then
  %ifval26 = phi i64 [ 1, %then ], [ %ifval25, %merge24 ], !dbg !127
  br label %while.cond, !dbg !127

then15:                                           ; preds = %else
  store i64 1, ptr %done, align 8, !dbg !128
  br label %merge17, !dbg !128

else16:                                           ; preds = %else
  br label %merge17, !dbg !128

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ 1, %then15 ], [ 0, %else16 ], !dbg !128
  %count18 = load i64, ptr %count, align 8, !dbg !128
  %ge19 = icmp sge i64 %count18, 10, !dbg !128
  %ge.i6420 = zext i1 %ge19 to i64, !dbg !128
  %cond21 = trunc i64 %ge.i6420 to i1, !dbg !128
  br i1 %cond21, label %then22, label %else23, !dbg !128

then22:                                           ; preds = %merge17
  store i64 1, ptr %done, align 8, !dbg !127
  br label %merge24, !dbg !127

else23:                                           ; preds = %merge17
  br label %merge24, !dbg !127

merge24:                                          ; preds = %else23, %then22
  %ifval25 = phi i64 [ 1, %then22 ], [ 0, %else23 ], !dbg !127
  br label %merge, !dbg !127
}

define i64 @pb_varint_size(i64 %0) !dbg !129 {
entry:
  %val = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %val, align 8, !dbg !121
  %val1 = load i64, ptr %val, align 8, !dbg !121
  %eq = icmp eq i64 %val1, 0, !dbg !121
  %eq.i64 = zext i1 %eq to i64, !dbg !121
  %cond = trunc i64 %eq.i64 to i1, !dbg !121
  br i1 %cond, label %then, label %else, !dbg !121

then:                                             ; preds = %entry
  ret i64 1, !dbg !133

else:                                             ; preds = %entry
  br label %merge, !dbg !133

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !133
  %lt = icmp slt i64 %val2, 0, !dbg !133
  %lt.i64 = zext i1 %lt to i64, !dbg !133
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !133
  br i1 %cond3, label %then4, label %else5, !dbg !133

then4:                                            ; preds = %merge
  ret i64 10, !dbg !134

else5:                                            ; preds = %merge
  br label %merge6, !dbg !134

merge6:                                           ; preds = %else5
  %v = alloca i64, align 8, !dbg !135
  %val7 = load i64, ptr %val, align 8, !dbg !135
  store i64 %val7, ptr %v, align 8, !dbg !135
    #dbg_declare(ptr %v, !131, !DIExpression(), !136)
  %count = alloca i64, align 8, !dbg !137
  store i64 0, ptr %count, align 8, !dbg !137
    #dbg_declare(ptr %count, !132, !DIExpression(), !138)
  br label %while.cond, !dbg !139

while.cond:                                       ; preds = %while.body, %merge6
  %v8 = load i64, ptr %v, align 8, !dbg !139
  %gt = icmp sgt i64 %v8, 0, !dbg !139
  %gt.i64 = zext i1 %gt to i64, !dbg !139
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !139
  br i1 %cond9, label %while.body, label %while.end, !dbg !139

while.body:                                       ; preds = %while.cond
  %v10 = load i64, ptr %v, align 8, !dbg !140
  %shr = ashr i64 %v10, 7, !dbg !140
  store i64 %shr, ptr %v, align 8, !dbg !140
  %count11 = load i64, ptr %count, align 8, !dbg !141
  %add = add i64 %count11, 1, !dbg !141
  store i64 %add, ptr %count, align 8, !dbg !141
  br label %while.cond, !dbg !141

while.end:                                        ; preds = %while.cond
  %count12 = load i64, ptr %count, align 8, !dbg !142
  ret i64 %count12, !dbg !142
}

define ptr @pb_encode_tag(i64 %0, i64 %1) !dbg !143 {
entry:
  %field = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %field, align 8, !dbg !142
  %wire_type = alloca i64, align 8, !dbg !142
  store i64 %1, ptr %wire_type, align 8, !dbg !142
  %field1 = load i64, ptr %field, align 8, !dbg !146
  %shl = shl i64 %field1, 3, !dbg !146
  %wire_type2 = load i64, ptr %wire_type, align 8, !dbg !146
  %or = or i64 %shl, %wire_type2, !dbg !146
  %tag_val = alloca i64, align 8, !dbg !146
  store i64 %or, ptr %tag_val, align 8, !dbg !146
    #dbg_declare(ptr %tag_val, !145, !DIExpression(), !147)
  %call = call ptr @pb_encode_varint(i64 %or), !dbg !148
  %r.nat = ptrtoint ptr %call to i64, !dbg !148
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !148
  ret ptr %ret.ptr, !dbg !148
}

define i64 @pb_decode_tag_field(i64 %0) !dbg !149 {
entry:
  %tag = alloca i64, align 8, !dbg !148
  store i64 %0, ptr %tag, align 8, !dbg !148
  %tag1 = load i64, ptr %tag, align 8, !dbg !150
  %shr = ashr i64 %tag1, 3, !dbg !150
  ret i64 %shr, !dbg !150
}

define i64 @pb_decode_tag_type(i64 %0) !dbg !151 {
entry:
  %tag = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %tag, align 8, !dbg !150
  %tag1 = load i64, ptr %tag, align 8, !dbg !152
  %and = and i64 %tag1, 7, !dbg !152
  ret i64 %and, !dbg !152
}

define ptr @pb_wire_type_name(i64 %0) !dbg !153 {
entry:
  %wt = alloca i64, align 8, !dbg !152
  store i64 %0, ptr %wt, align 8, !dbg !152
  %wt1 = load i64, ptr %wt, align 8, !dbg !152
  %eq = icmp eq i64 %wt1, 0, !dbg !152
  %eq.i64 = zext i1 %eq to i64, !dbg !152
  %cond = trunc i64 %eq.i64 to i1, !dbg !152
  br i1 %cond, label %then, label %else, !dbg !152

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !154

else:                                             ; preds = %entry
  br label %merge, !dbg !154

merge:                                            ; preds = %else
  %wt2 = load i64, ptr %wt, align 8, !dbg !154
  %eq3 = icmp eq i64 %wt2, 1, !dbg !154
  %eq.i644 = zext i1 %eq3 to i64, !dbg !154
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !154
  br i1 %cond5, label %then6, label %else7, !dbg !154

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !155

else7:                                            ; preds = %merge
  br label %merge8, !dbg !155

merge8:                                           ; preds = %else7
  %wt9 = load i64, ptr %wt, align 8, !dbg !155
  %eq10 = icmp eq i64 %wt9, 2, !dbg !155
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !155
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !155
  br i1 %cond12, label %then13, label %else14, !dbg !155

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !156

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !156

merge15:                                          ; preds = %else14
  %wt16 = load i64, ptr %wt, align 8, !dbg !156
  %eq17 = icmp eq i64 %wt16, 5, !dbg !156
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !156
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !156
  br i1 %cond19, label %then20, label %else21, !dbg !156

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !157

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !157

merge22:                                          ; preds = %else21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !158
}

define ptr @pb_encode_length_delimited(i64 %0, ptr %1) !dbg !159 {
entry:
  %field = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %field, align 8, !dbg !158
  %data = alloca ptr, align 8, !dbg !158
  store ptr %1, ptr %data, align 8, !dbg !158
  %field1 = load i64, ptr %field, align 8, !dbg !164
  %call = call ptr @pb_encode_tag(i64 %field1, i64 2), !dbg !164
  %r.nat = ptrtoint ptr %call to i64, !dbg !164
  %tag = alloca i64, align 8, !dbg !164
  store i64 %r.nat, ptr %tag, align 8, !dbg !164
    #dbg_declare(ptr %tag, !161, !DIExpression(), !165)
  %data2 = load ptr, ptr %data, align 8, !dbg !166
  %v.i64 = ptrtoint ptr %data2 to i64, !dbg !166
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !166
  %call3 = call i64 @pb_hex_byte_count(ptr %a.ptr), !dbg !166
  %byte_count = alloca i64, align 8, !dbg !166
  store i64 %call3, ptr %byte_count, align 8, !dbg !166
    #dbg_declare(ptr %byte_count, !162, !DIExpression(), !167)
  %call4 = call ptr @pb_encode_varint(i64 %call3), !dbg !168
  %r.nat5 = ptrtoint ptr %call4 to i64, !dbg !168
  %len_enc = alloca i64, align 8, !dbg !168
  store i64 %r.nat5, ptr %len_enc, align 8, !dbg !168
    #dbg_declare(ptr %len_enc, !163, !DIExpression(), !169)
  %concat = call ptr @__vela_string_concat(i64 %r.nat, i64 %r.nat5), !dbg !170
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !170
  %data6 = load ptr, ptr %data, align 8, !dbg !170
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %data6), !dbg !170
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !170
  %ret.ptr = inttoptr i64 %concat.i648 to ptr, !dbg !170
  ret ptr %ret.ptr, !dbg !170
}

define ptr @pb_encode_fixed32(i64 %0) !dbg !171 {
entry:
  %val = alloca i64, align 8, !dbg !170
  store i64 %0, ptr %val, align 8, !dbg !170
  %val1 = load i64, ptr %val, align 8, !dbg !181
  %and = and i64 %val1, 255, !dbg !181
  %b0 = alloca i64, align 8, !dbg !181
  store i64 %and, ptr %b0, align 8, !dbg !181
    #dbg_declare(ptr %b0, !173, !DIExpression(), !182)
  %val2 = load i64, ptr %val, align 8, !dbg !183
  %shr = ashr i64 %val2, 8, !dbg !183
  %and3 = and i64 %shr, 255, !dbg !183
  %b1 = alloca i64, align 8, !dbg !183
  store i64 %and3, ptr %b1, align 8, !dbg !183
    #dbg_declare(ptr %b1, !174, !DIExpression(), !184)
  %val4 = load i64, ptr %val, align 8, !dbg !185
  %shr5 = ashr i64 %val4, 16, !dbg !185
  %and6 = and i64 %shr5, 255, !dbg !185
  %b2 = alloca i64, align 8, !dbg !185
  store i64 %and6, ptr %b2, align 8, !dbg !185
    #dbg_declare(ptr %b2, !175, !DIExpression(), !186)
  %val7 = load i64, ptr %val, align 8, !dbg !187
  %shr8 = ashr i64 %val7, 24, !dbg !187
  %and9 = and i64 %shr8, 255, !dbg !187
  %b3 = alloca i64, align 8, !dbg !187
  store i64 %and9, ptr %b3, align 8, !dbg !187
    #dbg_declare(ptr %b3, !176, !DIExpression(), !188)
  %call = call ptr @pb_hex_byte(i64 %and), !dbg !189
  %r.nat = ptrtoint ptr %call to i64, !dbg !189
  %h0 = alloca i64, align 8, !dbg !189
  store i64 %r.nat, ptr %h0, align 8, !dbg !189
    #dbg_declare(ptr %h0, !177, !DIExpression(), !190)
  %call10 = call ptr @pb_hex_byte(i64 %and3), !dbg !191
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !191
  %h1 = alloca i64, align 8, !dbg !191
  store i64 %r.nat11, ptr %h1, align 8, !dbg !191
    #dbg_declare(ptr %h1, !178, !DIExpression(), !192)
  %call12 = call ptr @pb_hex_byte(i64 %and6), !dbg !193
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !193
  %h2 = alloca i64, align 8, !dbg !193
  store i64 %r.nat13, ptr %h2, align 8, !dbg !193
    #dbg_declare(ptr %h2, !179, !DIExpression(), !194)
  %call14 = call ptr @pb_hex_byte(i64 %and9), !dbg !195
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !195
  %h3 = alloca i64, align 8, !dbg !195
  store i64 %r.nat15, ptr %h3, align 8, !dbg !195
    #dbg_declare(ptr %h3, !180, !DIExpression(), !196)
  %concat = call ptr @__vela_string_concat(i64 %r.nat, i64 %r.nat11), !dbg !197
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !197
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.nat13), !dbg !197
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !197
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %r.nat15), !dbg !197
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !197
  %ret.ptr = inttoptr i64 %concat.i6419 to ptr, !dbg !197
  ret ptr %ret.ptr, !dbg !197
}

define i64 @pb_decode_fixed32(ptr %0, i64 %1) !dbg !198 {
entry:
  %data = alloca ptr, align 8, !dbg !197
  store ptr %0, ptr %data, align 8, !dbg !197
  %pos = alloca i64, align 8, !dbg !197
  store i64 %1, ptr %pos, align 8, !dbg !197
  %data1 = load ptr, ptr %data, align 8, !dbg !204
  %v.i64 = ptrtoint ptr %data1 to i64, !dbg !204
  %pos2 = load i64, ptr %pos, align 8, !dbg !204
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !204
  %call = call i64 @pb_read_byte(ptr %a.ptr, i64 %pos2), !dbg !204
  %b0 = alloca i64, align 8, !dbg !204
  store i64 %call, ptr %b0, align 8, !dbg !204
    #dbg_declare(ptr %b0, !200, !DIExpression(), !205)
  %data3 = load ptr, ptr %data, align 8, !dbg !206
  %v.i644 = ptrtoint ptr %data3 to i64, !dbg !206
  %pos5 = load i64, ptr %pos, align 8, !dbg !206
  %add = add i64 %pos5, 1, !dbg !206
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !206
  %call7 = call i64 @pb_read_byte(ptr %a.ptr6, i64 %add), !dbg !206
  %b1 = alloca i64, align 8, !dbg !206
  store i64 %call7, ptr %b1, align 8, !dbg !206
    #dbg_declare(ptr %b1, !201, !DIExpression(), !207)
  %data8 = load ptr, ptr %data, align 8, !dbg !208
  %v.i649 = ptrtoint ptr %data8 to i64, !dbg !208
  %pos10 = load i64, ptr %pos, align 8, !dbg !208
  %add11 = add i64 %pos10, 2, !dbg !208
  %a.ptr12 = inttoptr i64 %v.i649 to ptr, !dbg !208
  %call13 = call i64 @pb_read_byte(ptr %a.ptr12, i64 %add11), !dbg !208
  %b2 = alloca i64, align 8, !dbg !208
  store i64 %call13, ptr %b2, align 8, !dbg !208
    #dbg_declare(ptr %b2, !202, !DIExpression(), !209)
  %data14 = load ptr, ptr %data, align 8, !dbg !210
  %v.i6415 = ptrtoint ptr %data14 to i64, !dbg !210
  %pos16 = load i64, ptr %pos, align 8, !dbg !210
  %add17 = add i64 %pos16, 3, !dbg !210
  %a.ptr18 = inttoptr i64 %v.i6415 to ptr, !dbg !210
  %call19 = call i64 @pb_read_byte(ptr %a.ptr18, i64 %add17), !dbg !210
  %b3 = alloca i64, align 8, !dbg !210
  store i64 %call19, ptr %b3, align 8, !dbg !210
    #dbg_declare(ptr %b3, !203, !DIExpression(), !211)
  %shl = shl i64 %call7, 8, !dbg !212
  %or = or i64 %call, %shl, !dbg !212
  %shl20 = shl i64 %call13, 16, !dbg !212
  %or21 = or i64 %or, %shl20, !dbg !212
  %shl22 = shl i64 %call19, 24, !dbg !212
  %or23 = or i64 %or21, %shl22, !dbg !212
  ret i64 %or23, !dbg !212
}

define ptr @pb_encode_fixed64(i64 %0) !dbg !213 {
entry:
  %val = alloca i64, align 8, !dbg !212
  store i64 %0, ptr %val, align 8, !dbg !212
  %val1 = load i64, ptr %val, align 8, !dbg !225
  %and = and i64 %val1, 255, !dbg !225
  %b0 = alloca i64, align 8, !dbg !225
  store i64 %and, ptr %b0, align 8, !dbg !225
    #dbg_declare(ptr %b0, !215, !DIExpression(), !226)
  %val2 = load i64, ptr %val, align 8, !dbg !227
  %shr = ashr i64 %val2, 8, !dbg !227
  %and3 = and i64 %shr, 255, !dbg !227
  %b1 = alloca i64, align 8, !dbg !227
  store i64 %and3, ptr %b1, align 8, !dbg !227
    #dbg_declare(ptr %b1, !216, !DIExpression(), !228)
  %val4 = load i64, ptr %val, align 8, !dbg !229
  %shr5 = ashr i64 %val4, 16, !dbg !229
  %and6 = and i64 %shr5, 255, !dbg !229
  %b2 = alloca i64, align 8, !dbg !229
  store i64 %and6, ptr %b2, align 8, !dbg !229
    #dbg_declare(ptr %b2, !217, !DIExpression(), !230)
  %val7 = load i64, ptr %val, align 8, !dbg !231
  %shr8 = ashr i64 %val7, 24, !dbg !231
  %and9 = and i64 %shr8, 255, !dbg !231
  %b3 = alloca i64, align 8, !dbg !231
  store i64 %and9, ptr %b3, align 8, !dbg !231
    #dbg_declare(ptr %b3, !218, !DIExpression(), !232)
  %val10 = load i64, ptr %val, align 8, !dbg !233
  %shr11 = ashr i64 %val10, 32, !dbg !233
  %and12 = and i64 %shr11, 255, !dbg !233
  %b4 = alloca i64, align 8, !dbg !233
  store i64 %and12, ptr %b4, align 8, !dbg !233
    #dbg_declare(ptr %b4, !219, !DIExpression(), !234)
  %val13 = load i64, ptr %val, align 8, !dbg !235
  %shr14 = ashr i64 %val13, 40, !dbg !235
  %and15 = and i64 %shr14, 255, !dbg !235
  %b5 = alloca i64, align 8, !dbg !235
  store i64 %and15, ptr %b5, align 8, !dbg !235
    #dbg_declare(ptr %b5, !220, !DIExpression(), !236)
  %val16 = load i64, ptr %val, align 8, !dbg !237
  %shr17 = ashr i64 %val16, 48, !dbg !237
  %and18 = and i64 %shr17, 255, !dbg !237
  %b6 = alloca i64, align 8, !dbg !237
  store i64 %and18, ptr %b6, align 8, !dbg !237
    #dbg_declare(ptr %b6, !221, !DIExpression(), !238)
  %val19 = load i64, ptr %val, align 8, !dbg !239
  %shr20 = ashr i64 %val19, 56, !dbg !239
  %and21 = and i64 %shr20, 255, !dbg !239
  %b7 = alloca i64, align 8, !dbg !239
  store i64 %and21, ptr %b7, align 8, !dbg !239
    #dbg_declare(ptr %b7, !222, !DIExpression(), !240)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !241
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !241
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !241
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !241
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !241
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !241
  %lo = alloca i64, align 8, !dbg !241
  store i64 %concat.i6425, ptr %lo, align 8, !dbg !241
    #dbg_declare(ptr %lo, !223, !DIExpression(), !242)
  %concat26 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !243
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !243
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !243
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !243
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !243
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !243
  %hi = alloca i64, align 8, !dbg !243
  store i64 %concat.i6431, ptr %hi, align 8, !dbg !243
    #dbg_declare(ptr %hi, !224, !DIExpression(), !244)
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 %concat.i6431), !dbg !245
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !245
  %ret.ptr = inttoptr i64 %concat.i6433 to ptr, !dbg !245
  ret ptr %ret.ptr, !dbg !245
}

define i64 @pb_decode_fixed64(ptr %0, i64 %1) !dbg !246 {
entry:
  %data = alloca ptr, align 8, !dbg !245
  store ptr %0, ptr %data, align 8, !dbg !245
  %pos = alloca i64, align 8, !dbg !245
  store i64 %1, ptr %pos, align 8, !dbg !245
  %data1 = load ptr, ptr %data, align 8, !dbg !258
  %v.i64 = ptrtoint ptr %data1 to i64, !dbg !258
  %pos2 = load i64, ptr %pos, align 8, !dbg !258
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !258
  %call = call i64 @pb_read_byte(ptr %a.ptr, i64 %pos2), !dbg !258
  %b0 = alloca i64, align 8, !dbg !258
  store i64 %call, ptr %b0, align 8, !dbg !258
    #dbg_declare(ptr %b0, !248, !DIExpression(), !259)
  %data3 = load ptr, ptr %data, align 8, !dbg !260
  %v.i644 = ptrtoint ptr %data3 to i64, !dbg !260
  %pos5 = load i64, ptr %pos, align 8, !dbg !260
  %add = add i64 %pos5, 1, !dbg !260
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !260
  %call7 = call i64 @pb_read_byte(ptr %a.ptr6, i64 %add), !dbg !260
  %b1 = alloca i64, align 8, !dbg !260
  store i64 %call7, ptr %b1, align 8, !dbg !260
    #dbg_declare(ptr %b1, !249, !DIExpression(), !261)
  %data8 = load ptr, ptr %data, align 8, !dbg !262
  %v.i649 = ptrtoint ptr %data8 to i64, !dbg !262
  %pos10 = load i64, ptr %pos, align 8, !dbg !262
  %add11 = add i64 %pos10, 2, !dbg !262
  %a.ptr12 = inttoptr i64 %v.i649 to ptr, !dbg !262
  %call13 = call i64 @pb_read_byte(ptr %a.ptr12, i64 %add11), !dbg !262
  %b2 = alloca i64, align 8, !dbg !262
  store i64 %call13, ptr %b2, align 8, !dbg !262
    #dbg_declare(ptr %b2, !250, !DIExpression(), !263)
  %data14 = load ptr, ptr %data, align 8, !dbg !264
  %v.i6415 = ptrtoint ptr %data14 to i64, !dbg !264
  %pos16 = load i64, ptr %pos, align 8, !dbg !264
  %add17 = add i64 %pos16, 3, !dbg !264
  %a.ptr18 = inttoptr i64 %v.i6415 to ptr, !dbg !264
  %call19 = call i64 @pb_read_byte(ptr %a.ptr18, i64 %add17), !dbg !264
  %b3 = alloca i64, align 8, !dbg !264
  store i64 %call19, ptr %b3, align 8, !dbg !264
    #dbg_declare(ptr %b3, !251, !DIExpression(), !265)
  %data20 = load ptr, ptr %data, align 8, !dbg !266
  %v.i6421 = ptrtoint ptr %data20 to i64, !dbg !266
  %pos22 = load i64, ptr %pos, align 8, !dbg !266
  %add23 = add i64 %pos22, 4, !dbg !266
  %a.ptr24 = inttoptr i64 %v.i6421 to ptr, !dbg !266
  %call25 = call i64 @pb_read_byte(ptr %a.ptr24, i64 %add23), !dbg !266
  %b4 = alloca i64, align 8, !dbg !266
  store i64 %call25, ptr %b4, align 8, !dbg !266
    #dbg_declare(ptr %b4, !252, !DIExpression(), !267)
  %data26 = load ptr, ptr %data, align 8, !dbg !268
  %v.i6427 = ptrtoint ptr %data26 to i64, !dbg !268
  %pos28 = load i64, ptr %pos, align 8, !dbg !268
  %add29 = add i64 %pos28, 5, !dbg !268
  %a.ptr30 = inttoptr i64 %v.i6427 to ptr, !dbg !268
  %call31 = call i64 @pb_read_byte(ptr %a.ptr30, i64 %add29), !dbg !268
  %b5 = alloca i64, align 8, !dbg !268
  store i64 %call31, ptr %b5, align 8, !dbg !268
    #dbg_declare(ptr %b5, !253, !DIExpression(), !269)
  %data32 = load ptr, ptr %data, align 8, !dbg !270
  %v.i6433 = ptrtoint ptr %data32 to i64, !dbg !270
  %pos34 = load i64, ptr %pos, align 8, !dbg !270
  %add35 = add i64 %pos34, 6, !dbg !270
  %a.ptr36 = inttoptr i64 %v.i6433 to ptr, !dbg !270
  %call37 = call i64 @pb_read_byte(ptr %a.ptr36, i64 %add35), !dbg !270
  %b6 = alloca i64, align 8, !dbg !270
  store i64 %call37, ptr %b6, align 8, !dbg !270
    #dbg_declare(ptr %b6, !254, !DIExpression(), !271)
  %data38 = load ptr, ptr %data, align 8, !dbg !272
  %v.i6439 = ptrtoint ptr %data38 to i64, !dbg !272
  %pos40 = load i64, ptr %pos, align 8, !dbg !272
  %add41 = add i64 %pos40, 7, !dbg !272
  %a.ptr42 = inttoptr i64 %v.i6439 to ptr, !dbg !272
  %call43 = call i64 @pb_read_byte(ptr %a.ptr42, i64 %add41), !dbg !272
  %b7 = alloca i64, align 8, !dbg !272
  store i64 %call43, ptr %b7, align 8, !dbg !272
    #dbg_declare(ptr %b7, !255, !DIExpression(), !273)
  %shl = shl i64 %call7, 8, !dbg !274
  %or = or i64 %call, %shl, !dbg !274
  %shl44 = shl i64 %call13, 16, !dbg !274
  %or45 = or i64 %or, %shl44, !dbg !274
  %shl46 = shl i64 %call19, 24, !dbg !274
  %or47 = or i64 %or45, %shl46, !dbg !274
  %lo = alloca i64, align 8, !dbg !274
  store i64 %or47, ptr %lo, align 8, !dbg !274
    #dbg_declare(ptr %lo, !256, !DIExpression(), !275)
  %shl48 = shl i64 %call31, 8, !dbg !276
  %or49 = or i64 %call25, %shl48, !dbg !276
  %shl50 = shl i64 %call37, 16, !dbg !276
  %or51 = or i64 %or49, %shl50, !dbg !276
  %shl52 = shl i64 %call43, 24, !dbg !276
  %or53 = or i64 %or51, %shl52, !dbg !276
  %hi = alloca i64, align 8, !dbg !276
  store i64 %or53, ptr %hi, align 8, !dbg !276
    #dbg_declare(ptr %hi, !257, !DIExpression(), !277)
  %shl54 = shl i64 %or53, 32, !dbg !278
  %or55 = or i64 %or47, %shl54, !dbg !278
  ret i64 %or55, !dbg !278
}

define i64 @pb_zigzag_encode(i64 %0) !dbg !279 {
entry:
  %val = alloca i64, align 8, !dbg !278
  store i64 %0, ptr %val, align 8, !dbg !278
  %val1 = load i64, ptr %val, align 8, !dbg !280
  %shl = shl i64 %val1, 1, !dbg !280
  %val2 = load i64, ptr %val, align 8, !dbg !280
  %shr = ashr i64 %val2, 63, !dbg !280
  %xor = xor i64 %shl, %shr, !dbg !280
  ret i64 %xor, !dbg !280
}

define i64 @pb_zigzag_decode(i64 %0) !dbg !281 {
entry:
  %val = alloca i64, align 8, !dbg !280
  store i64 %0, ptr %val, align 8, !dbg !280
  %val1 = load i64, ptr %val, align 8, !dbg !285
  %shr = ashr i64 %val1, 1, !dbg !285
  %half = alloca i64, align 8, !dbg !285
  store i64 %shr, ptr %half, align 8, !dbg !285
    #dbg_declare(ptr %half, !283, !DIExpression(), !286)
  %val2 = load i64, ptr %val, align 8, !dbg !287
  %and = and i64 %val2, 1, !dbg !287
  %sign = alloca i64, align 8, !dbg !287
  store i64 %and, ptr %sign, align 8, !dbg !287
    #dbg_declare(ptr %sign, !284, !DIExpression(), !288)
  %eq = icmp eq i64 %and, 0, !dbg !287
  %eq.i64 = zext i1 %eq to i64, !dbg !287
  %cond = trunc i64 %eq.i64 to i1, !dbg !287
  br i1 %cond, label %then, label %else, !dbg !287

then:                                             ; preds = %entry
  ret i64 %shr, !dbg !289

else:                                             ; preds = %entry
  br label %merge, !dbg !289

merge:                                            ; preds = %else
  %xor = xor i64 %shr, -1, !dbg !290
  ret i64 %xor, !dbg !290
}

define ptr @pb_encode_sint(i64 %0) !dbg !291 {
entry:
  %val = alloca i64, align 8, !dbg !290
  store i64 %0, ptr %val, align 8, !dbg !290
  %val1 = load i64, ptr %val, align 8, !dbg !292
  %call = call i64 @pb_zigzag_encode(i64 %val1), !dbg !292
  %call2 = call ptr @pb_encode_varint(i64 %call), !dbg !292
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !292
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !292
  ret ptr %ret.ptr, !dbg !292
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
!10 = !DILocation(line: 20, column: 16, scope: !2)
!11 = !DILocation(line: 21, column: 17, scope: !2)
!12 = !DILocation(line: 22, column: 5, scope: !2)
!13 = distinct !DISubprogram(name: "pb_nibble_val", linkageName: "pb_nibble_val", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 29, column: 22, scope: !13)
!15 = !DILocation(line: 33, column: 23, scope: !13)
!16 = !DILocation(line: 37, column: 22, scope: !13)
!17 = !DILocation(line: 39, column: 5, scope: !13)
!18 = distinct !DISubprogram(name: "pb_hex_byte", linkageName: "pb_hex_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !21, !22, !23}
!20 = !DILocalVariable(name: "hi", scope: !18, file: !1, line: 44, type: !7)
!21 = !DILocalVariable(name: "lo", scope: !18, file: !1, line: 45, type: !7)
!22 = !DILocalVariable(name: "h", scope: !18, file: !1, line: 46, type: !7)
!23 = !DILocalVariable(name: "l", scope: !18, file: !1, line: 47, type: !7)
!24 = !DILocation(line: 44, column: 5, scope: !18)
!25 = !DILocation(line: 44, scope: !18)
!26 = !DILocation(line: 45, column: 5, scope: !18)
!27 = !DILocation(line: 45, scope: !18)
!28 = !DILocation(line: 46, column: 5, scope: !18)
!29 = !DILocation(line: 46, scope: !18)
!30 = !DILocation(line: 47, column: 5, scope: !18)
!31 = !DILocation(line: 47, scope: !18)
!32 = !DILocation(line: 48, column: 5, scope: !18)
!33 = distinct !DISubprogram(name: "pb_read_byte", linkageName: "pb_read_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35, !36, !37}
!35 = !DILocalVariable(name: "hex_pos", scope: !33, file: !1, line: 54, type: !7)
!36 = !DILocalVariable(name: "hi", scope: !33, file: !1, line: 56, type: !7)
!37 = !DILocalVariable(name: "lo", scope: !33, file: !1, line: 57, type: !7)
!38 = !DILocation(line: 54, column: 5, scope: !33)
!39 = !DILocation(line: 54, scope: !33)
!40 = !DILocation(line: 55, column: 36, scope: !33)
!41 = !DILocation(line: 56, column: 5, scope: !33)
!42 = !DILocation(line: 56, scope: !33)
!43 = !DILocation(line: 57, column: 5, scope: !33)
!44 = !DILocation(line: 57, scope: !33)
!45 = !DILocation(line: 58, column: 17, scope: !33)
!46 = !DILocation(line: 59, column: 17, scope: !33)
!47 = !DILocation(line: 60, column: 5, scope: !33)
!48 = distinct !DISubprogram(name: "pb_hex_byte_count", linkageName: "pb_hex_byte_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 65, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "pb_encode_varint", linkageName: "pb_encode_varint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54, !55, !56, !57}
!52 = !DILocalVariable(name: "result", scope: !50, file: !1, line: 79, type: !7)
!53 = !DILocalVariable(name: "bits", scope: !50, file: !1, line: 84, type: !7)
!54 = !DILocalVariable(name: "with_cont", scope: !50, file: !1, line: 85, type: !7)
!55 = !DILocalVariable(name: "result", scope: !50, file: !1, line: 93, type: !7)
!56 = !DILocalVariable(name: "v", scope: !50, file: !1, line: 94, type: !7)
!57 = !DILocalVariable(name: "b", scope: !50, file: !1, line: 96, type: !7)
!58 = !DILocation(line: 76, column: 19, scope: !50)
!59 = !DILocation(line: 79, column: 9, scope: !50)
!60 = !DILocation(line: 79, scope: !50)
!61 = !DILocation(line: 83, column: 9, scope: !50)
!62 = !DILocation(line: 90, column: 9, scope: !50)
!63 = !DILocation(line: 93, column: 5, scope: !50)
!64 = !DILocation(line: 93, scope: !50)
!65 = !DILocation(line: 94, column: 5, scope: !50)
!66 = !DILocation(line: 94, scope: !50)
!67 = !DILocation(line: 95, column: 5, scope: !50)
!68 = !DILocation(line: 84, column: 13, scope: !50)
!69 = !DILocation(line: 84, scope: !50)
!70 = !DILocation(line: 85, column: 13, scope: !50)
!71 = !DILocation(line: 85, scope: !50)
!72 = !DILocation(line: 86, column: 20, scope: !50)
!73 = !DILocation(line: 89, column: 16, scope: !50)
!74 = !DILocation(line: 96, column: 9, scope: !50)
!75 = !DILocation(line: 96, scope: !50)
!76 = !DILocation(line: 97, column: 11, scope: !50)
!77 = !DILocation(line: 103, column: 5, scope: !50)
!78 = !DILocation(line: 99, column: 15, scope: !50)
!79 = !DILocation(line: 101, column: 16, scope: !50)
!80 = distinct !DISubprogram(name: "pb_decode_varint", linkageName: "pb_decode_varint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83, !84, !85, !86, !87}
!82 = !DILocalVariable(name: "result", scope: !80, file: !1, line: 109, type: !7)
!83 = !DILocalVariable(name: "shift", scope: !80, file: !1, line: 110, type: !7)
!84 = !DILocalVariable(name: "offset", scope: !80, file: !1, line: 111, type: !7)
!85 = !DILocalVariable(name: "done", scope: !80, file: !1, line: 112, type: !7)
!86 = !DILocalVariable(name: "b", scope: !80, file: !1, line: 117, type: !7)
!87 = !DILocalVariable(name: "payload", scope: !80, file: !1, line: 118, type: !7)
!88 = !DILocation(line: 109, column: 5, scope: !80)
!89 = !DILocation(line: 109, scope: !80)
!90 = !DILocation(line: 110, column: 5, scope: !80)
!91 = !DILocation(line: 110, scope: !80)
!92 = !DILocation(line: 111, column: 5, scope: !80)
!93 = !DILocation(line: 111, scope: !80)
!94 = !DILocation(line: 112, column: 5, scope: !80)
!95 = !DILocation(line: 112, scope: !80)
!96 = !DILocation(line: 113, column: 5, scope: !80)
!97 = !DILocation(line: 130, column: 5, scope: !80)
!98 = !DILocation(line: 115, column: 18, scope: !80)
!99 = !DILocation(line: 117, column: 13, scope: !80)
!100 = !DILocation(line: 117, scope: !80)
!101 = !DILocation(line: 118, column: 13, scope: !80)
!102 = !DILocation(line: 118, scope: !80)
!103 = !DILocation(line: 119, column: 20, scope: !80)
!104 = !DILocation(line: 120, column: 19, scope: !80)
!105 = !DILocation(line: 121, column: 20, scope: !80)
!106 = !DILocation(line: 126, column: 22, scope: !80)
!107 = !DILocation(line: 123, column: 22, scope: !80)
!108 = distinct !DISubprogram(name: "pb_varint_len_at", linkageName: "pb_varint_len_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110, !111, !112, !113}
!110 = !DILocalVariable(name: "offset", scope: !108, file: !1, line: 135, type: !7)
!111 = !DILocalVariable(name: "count", scope: !108, file: !1, line: 136, type: !7)
!112 = !DILocalVariable(name: "done", scope: !108, file: !1, line: 137, type: !7)
!113 = !DILocalVariable(name: "b", scope: !108, file: !1, line: 142, type: !7)
!114 = !DILocation(line: 135, column: 5, scope: !108)
!115 = !DILocation(line: 135, scope: !108)
!116 = !DILocation(line: 136, column: 5, scope: !108)
!117 = !DILocation(line: 136, scope: !108)
!118 = !DILocation(line: 137, column: 5, scope: !108)
!119 = !DILocation(line: 137, scope: !108)
!120 = !DILocation(line: 138, column: 5, scope: !108)
!121 = !DILocation(line: 153, column: 5, scope: !108)
!122 = !DILocation(line: 140, column: 18, scope: !108)
!123 = !DILocation(line: 142, column: 13, scope: !108)
!124 = !DILocation(line: 142, scope: !108)
!125 = !DILocation(line: 143, column: 19, scope: !108)
!126 = !DILocation(line: 144, column: 20, scope: !108)
!127 = !DILocation(line: 149, column: 22, scope: !108)
!128 = !DILocation(line: 146, column: 22, scope: !108)
!129 = distinct !DISubprogram(name: "pb_varint_size", linkageName: "pb_varint_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132}
!131 = !DILocalVariable(name: "v", scope: !129, file: !1, line: 160, type: !7)
!132 = !DILocalVariable(name: "count", scope: !129, file: !1, line: 161, type: !7)
!133 = !DILocation(line: 158, column: 19, scope: !129)
!134 = !DILocation(line: 159, column: 18, scope: !129)
!135 = !DILocation(line: 160, column: 5, scope: !129)
!136 = !DILocation(line: 160, scope: !129)
!137 = !DILocation(line: 161, column: 5, scope: !129)
!138 = !DILocation(line: 161, scope: !129)
!139 = !DILocation(line: 162, column: 5, scope: !129)
!140 = !DILocation(line: 163, column: 11, scope: !129)
!141 = !DILocation(line: 164, column: 15, scope: !129)
!142 = !DILocation(line: 166, column: 5, scope: !129)
!143 = distinct !DISubprogram(name: "pb_encode_tag", linkageName: "pb_encode_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145}
!145 = !DILocalVariable(name: "tag_val", scope: !143, file: !1, line: 175, type: !7)
!146 = !DILocation(line: 175, column: 5, scope: !143)
!147 = !DILocation(line: 175, scope: !143)
!148 = !DILocation(line: 176, column: 5, scope: !143)
!149 = distinct !DISubprogram(name: "pb_decode_tag_field", linkageName: "pb_decode_tag_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!150 = !DILocation(line: 181, column: 5, scope: !149)
!151 = distinct !DISubprogram(name: "pb_decode_tag_type", linkageName: "pb_decode_tag_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = !DILocation(line: 186, column: 5, scope: !151)
!153 = distinct !DISubprogram(name: "pb_wire_type_name", linkageName: "pb_wire_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!154 = !DILocation(line: 191, column: 18, scope: !153)
!155 = !DILocation(line: 192, column: 18, scope: !153)
!156 = !DILocation(line: 193, column: 18, scope: !153)
!157 = !DILocation(line: 194, column: 18, scope: !153)
!158 = !DILocation(line: 195, column: 5, scope: !153)
!159 = distinct !DISubprogram(name: "pb_encode_length_delimited", linkageName: "pb_encode_length_delimited", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161, !162, !163}
!161 = !DILocalVariable(name: "tag", scope: !159, file: !1, line: 205, type: !7)
!162 = !DILocalVariable(name: "byte_count", scope: !159, file: !1, line: 206, type: !7)
!163 = !DILocalVariable(name: "len_enc", scope: !159, file: !1, line: 207, type: !7)
!164 = !DILocation(line: 205, column: 5, scope: !159)
!165 = !DILocation(line: 205, scope: !159)
!166 = !DILocation(line: 206, column: 5, scope: !159)
!167 = !DILocation(line: 206, scope: !159)
!168 = !DILocation(line: 207, column: 5, scope: !159)
!169 = !DILocation(line: 207, scope: !159)
!170 = !DILocation(line: 208, column: 5, scope: !159)
!171 = distinct !DISubprogram(name: "pb_encode_fixed32", linkageName: "pb_encode_fixed32", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !172)
!172 = !{!173, !174, !175, !176, !177, !178, !179, !180}
!173 = !DILocalVariable(name: "b0", scope: !171, file: !1, line: 217, type: !7)
!174 = !DILocalVariable(name: "b1", scope: !171, file: !1, line: 218, type: !7)
!175 = !DILocalVariable(name: "b2", scope: !171, file: !1, line: 219, type: !7)
!176 = !DILocalVariable(name: "b3", scope: !171, file: !1, line: 220, type: !7)
!177 = !DILocalVariable(name: "h0", scope: !171, file: !1, line: 221, type: !7)
!178 = !DILocalVariable(name: "h1", scope: !171, file: !1, line: 222, type: !7)
!179 = !DILocalVariable(name: "h2", scope: !171, file: !1, line: 223, type: !7)
!180 = !DILocalVariable(name: "h3", scope: !171, file: !1, line: 224, type: !7)
!181 = !DILocation(line: 217, column: 5, scope: !171)
!182 = !DILocation(line: 217, scope: !171)
!183 = !DILocation(line: 218, column: 5, scope: !171)
!184 = !DILocation(line: 218, scope: !171)
!185 = !DILocation(line: 219, column: 5, scope: !171)
!186 = !DILocation(line: 219, scope: !171)
!187 = !DILocation(line: 220, column: 5, scope: !171)
!188 = !DILocation(line: 220, scope: !171)
!189 = !DILocation(line: 221, column: 5, scope: !171)
!190 = !DILocation(line: 221, scope: !171)
!191 = !DILocation(line: 222, column: 5, scope: !171)
!192 = !DILocation(line: 222, scope: !171)
!193 = !DILocation(line: 223, column: 5, scope: !171)
!194 = !DILocation(line: 223, scope: !171)
!195 = !DILocation(line: 224, column: 5, scope: !171)
!196 = !DILocation(line: 224, scope: !171)
!197 = !DILocation(line: 225, column: 5, scope: !171)
!198 = distinct !DISubprogram(name: "pb_decode_fixed32", linkageName: "pb_decode_fixed32", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200, !201, !202, !203}
!200 = !DILocalVariable(name: "b0", scope: !198, file: !1, line: 230, type: !7)
!201 = !DILocalVariable(name: "b1", scope: !198, file: !1, line: 231, type: !7)
!202 = !DILocalVariable(name: "b2", scope: !198, file: !1, line: 232, type: !7)
!203 = !DILocalVariable(name: "b3", scope: !198, file: !1, line: 233, type: !7)
!204 = !DILocation(line: 230, column: 5, scope: !198)
!205 = !DILocation(line: 230, scope: !198)
!206 = !DILocation(line: 231, column: 5, scope: !198)
!207 = !DILocation(line: 231, scope: !198)
!208 = !DILocation(line: 232, column: 5, scope: !198)
!209 = !DILocation(line: 232, scope: !198)
!210 = !DILocation(line: 233, column: 5, scope: !198)
!211 = !DILocation(line: 233, scope: !198)
!212 = !DILocation(line: 234, column: 5, scope: !198)
!213 = distinct !DISubprogram(name: "pb_encode_fixed64", linkageName: "pb_encode_fixed64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215, !216, !217, !218, !219, !220, !221, !222, !223, !224}
!215 = !DILocalVariable(name: "b0", scope: !213, file: !1, line: 239, type: !7)
!216 = !DILocalVariable(name: "b1", scope: !213, file: !1, line: 240, type: !7)
!217 = !DILocalVariable(name: "b2", scope: !213, file: !1, line: 241, type: !7)
!218 = !DILocalVariable(name: "b3", scope: !213, file: !1, line: 242, type: !7)
!219 = !DILocalVariable(name: "b4", scope: !213, file: !1, line: 243, type: !7)
!220 = !DILocalVariable(name: "b5", scope: !213, file: !1, line: 244, type: !7)
!221 = !DILocalVariable(name: "b6", scope: !213, file: !1, line: 245, type: !7)
!222 = !DILocalVariable(name: "b7", scope: !213, file: !1, line: 246, type: !7)
!223 = !DILocalVariable(name: "lo", scope: !213, file: !1, line: 247, type: !7)
!224 = !DILocalVariable(name: "hi", scope: !213, file: !1, line: 248, type: !7)
!225 = !DILocation(line: 239, column: 5, scope: !213)
!226 = !DILocation(line: 239, scope: !213)
!227 = !DILocation(line: 240, column: 5, scope: !213)
!228 = !DILocation(line: 240, scope: !213)
!229 = !DILocation(line: 241, column: 5, scope: !213)
!230 = !DILocation(line: 241, scope: !213)
!231 = !DILocation(line: 242, column: 5, scope: !213)
!232 = !DILocation(line: 242, scope: !213)
!233 = !DILocation(line: 243, column: 5, scope: !213)
!234 = !DILocation(line: 243, scope: !213)
!235 = !DILocation(line: 244, column: 5, scope: !213)
!236 = !DILocation(line: 244, scope: !213)
!237 = !DILocation(line: 245, column: 5, scope: !213)
!238 = !DILocation(line: 245, scope: !213)
!239 = !DILocation(line: 246, column: 5, scope: !213)
!240 = !DILocation(line: 246, scope: !213)
!241 = !DILocation(line: 247, column: 5, scope: !213)
!242 = !DILocation(line: 247, scope: !213)
!243 = !DILocation(line: 248, column: 5, scope: !213)
!244 = !DILocation(line: 248, scope: !213)
!245 = !DILocation(line: 249, column: 5, scope: !213)
!246 = distinct !DISubprogram(name: "pb_decode_fixed64", linkageName: "pb_decode_fixed64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !247)
!247 = !{!248, !249, !250, !251, !252, !253, !254, !255, !256, !257}
!248 = !DILocalVariable(name: "b0", scope: !246, file: !1, line: 254, type: !7)
!249 = !DILocalVariable(name: "b1", scope: !246, file: !1, line: 255, type: !7)
!250 = !DILocalVariable(name: "b2", scope: !246, file: !1, line: 256, type: !7)
!251 = !DILocalVariable(name: "b3", scope: !246, file: !1, line: 257, type: !7)
!252 = !DILocalVariable(name: "b4", scope: !246, file: !1, line: 258, type: !7)
!253 = !DILocalVariable(name: "b5", scope: !246, file: !1, line: 259, type: !7)
!254 = !DILocalVariable(name: "b6", scope: !246, file: !1, line: 260, type: !7)
!255 = !DILocalVariable(name: "b7", scope: !246, file: !1, line: 261, type: !7)
!256 = !DILocalVariable(name: "lo", scope: !246, file: !1, line: 262, type: !7)
!257 = !DILocalVariable(name: "hi", scope: !246, file: !1, line: 263, type: !7)
!258 = !DILocation(line: 254, column: 5, scope: !246)
!259 = !DILocation(line: 254, scope: !246)
!260 = !DILocation(line: 255, column: 5, scope: !246)
!261 = !DILocation(line: 255, scope: !246)
!262 = !DILocation(line: 256, column: 5, scope: !246)
!263 = !DILocation(line: 256, scope: !246)
!264 = !DILocation(line: 257, column: 5, scope: !246)
!265 = !DILocation(line: 257, scope: !246)
!266 = !DILocation(line: 258, column: 5, scope: !246)
!267 = !DILocation(line: 258, scope: !246)
!268 = !DILocation(line: 259, column: 5, scope: !246)
!269 = !DILocation(line: 259, scope: !246)
!270 = !DILocation(line: 260, column: 5, scope: !246)
!271 = !DILocation(line: 260, scope: !246)
!272 = !DILocation(line: 261, column: 5, scope: !246)
!273 = !DILocation(line: 261, scope: !246)
!274 = !DILocation(line: 262, column: 5, scope: !246)
!275 = !DILocation(line: 262, scope: !246)
!276 = !DILocation(line: 263, column: 5, scope: !246)
!277 = !DILocation(line: 263, scope: !246)
!278 = !DILocation(line: 264, column: 5, scope: !246)
!279 = distinct !DISubprogram(name: "pb_zigzag_encode", linkageName: "pb_zigzag_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!280 = !DILocation(line: 274, column: 5, scope: !279)
!281 = distinct !DISubprogram(name: "pb_zigzag_decode", linkageName: "pb_zigzag_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !282)
!282 = !{!283, !284}
!283 = !DILocalVariable(name: "half", scope: !281, file: !1, line: 280, type: !7)
!284 = !DILocalVariable(name: "sign", scope: !281, file: !1, line: 281, type: !7)
!285 = !DILocation(line: 280, column: 5, scope: !281)
!286 = !DILocation(line: 280, scope: !281)
!287 = !DILocation(line: 281, column: 5, scope: !281)
!288 = !DILocation(line: 281, scope: !281)
!289 = !DILocation(line: 283, column: 9, scope: !281)
!290 = !DILocation(line: 286, column: 5, scope: !281)
!291 = distinct !DISubprogram(name: "pb_encode_sint", linkageName: "pb_encode_sint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!292 = !DILocation(line: 291, column: 5, scope: !291)
