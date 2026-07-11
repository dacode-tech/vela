; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/poly1305.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/poly1305.vl"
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
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@MASK26 = constant i64 67108863

declare i64 @calloc(i64, i64)

declare i64 @free(i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

define internal i64 @_poly1305_w_get(i64 %0, i64 %1) {
entry:
  %buf = alloca i64, align 8
  store i64 %0, ptr %buf, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %buf1 = load i64, ptr %buf, align 4
  %idx2 = load i64, ptr %idx, align 4
  %mul = mul i64 %idx2, 8
  %add = add i64 %buf1, %mul
  %call = call i64 @__vela_atomic_load_u64(i64 %add, i64 0)
  ret i64 %call
}

define internal i64 @_poly1305_w_set(i64 %0, i64 %1, i64 %2) {
entry:
  %buf = alloca i64, align 8
  store i64 %0, ptr %buf, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %val = alloca i64, align 8
  store i64 %2, ptr %val, align 4
  %buf1 = load i64, ptr %buf, align 4
  %idx2 = load i64, ptr %idx, align 4
  %mul = mul i64 %idx2, 8
  %add = add i64 %buf1, %mul
  %val3 = load i64, ptr %val, align 4
  %call = call i64 @__vela_atomic_store_u64(i64 %add, i64 %val3, i64 0)
  ret i64 0
}

define internal i64 @_poly1305_hex_nibble(i64 %0) {
entry:
  %n = alloca i64, align 8
  store i64 %0, ptr %n, align 4
  %n1 = load i64, ptr %n, align 4
  %eq = icmp eq i64 %n1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 4
  %eq3 = icmp eq i64 %n2, 1
  %eq.i644 = zext i1 %eq3 to i64
  %cond5 = trunc i64 %eq.i644 to i1
  br i1 %cond5, label %then6, label %else7

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)

else7:                                            ; preds = %merge
  br label %merge8

merge8:                                           ; preds = %else7
  %n9 = load i64, ptr %n, align 4
  %eq10 = icmp eq i64 %n9, 2
  %eq.i6411 = zext i1 %eq10 to i64
  %cond12 = trunc i64 %eq.i6411 to i1
  br i1 %cond12, label %then13, label %else14

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)

else14:                                           ; preds = %merge8
  br label %merge15

merge15:                                          ; preds = %else14
  %n16 = load i64, ptr %n, align 4
  %eq17 = icmp eq i64 %n16, 3
  %eq.i6418 = zext i1 %eq17 to i64
  %cond19 = trunc i64 %eq.i6418 to i1
  br i1 %cond19, label %then20, label %else21

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)

else21:                                           ; preds = %merge15
  br label %merge22

merge22:                                          ; preds = %else21
  %n23 = load i64, ptr %n, align 4
  %eq24 = icmp eq i64 %n23, 4
  %eq.i6425 = zext i1 %eq24 to i64
  %cond26 = trunc i64 %eq.i6425 to i1
  br i1 %cond26, label %then27, label %else28

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)

else28:                                           ; preds = %merge22
  br label %merge29

merge29:                                          ; preds = %else28
  %n30 = load i64, ptr %n, align 4
  %eq31 = icmp eq i64 %n30, 5
  %eq.i6432 = zext i1 %eq31 to i64
  %cond33 = trunc i64 %eq.i6432 to i1
  br i1 %cond33, label %then34, label %else35

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)

else35:                                           ; preds = %merge29
  br label %merge36

merge36:                                          ; preds = %else35
  %n37 = load i64, ptr %n, align 4
  %eq38 = icmp eq i64 %n37, 6
  %eq.i6439 = zext i1 %eq38 to i64
  %cond40 = trunc i64 %eq.i6439 to i1
  br i1 %cond40, label %then41, label %else42

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)

else42:                                           ; preds = %merge36
  br label %merge43

merge43:                                          ; preds = %else42
  %n44 = load i64, ptr %n, align 4
  %eq45 = icmp eq i64 %n44, 7
  %eq.i6446 = zext i1 %eq45 to i64
  %cond47 = trunc i64 %eq.i6446 to i1
  br i1 %cond47, label %then48, label %else49

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)

else49:                                           ; preds = %merge43
  br label %merge50

merge50:                                          ; preds = %else49
  %n51 = load i64, ptr %n, align 4
  %eq52 = icmp eq i64 %n51, 8
  %eq.i6453 = zext i1 %eq52 to i64
  %cond54 = trunc i64 %eq.i6453 to i1
  br i1 %cond54, label %then55, label %else56

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)

else56:                                           ; preds = %merge50
  br label %merge57

merge57:                                          ; preds = %else56
  %n58 = load i64, ptr %n, align 4
  %eq59 = icmp eq i64 %n58, 9
  %eq.i6460 = zext i1 %eq59 to i64
  %cond61 = trunc i64 %eq.i6460 to i1
  br i1 %cond61, label %then62, label %else63

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)

else63:                                           ; preds = %merge57
  br label %merge64

merge64:                                          ; preds = %else63
  %n65 = load i64, ptr %n, align 4
  %eq66 = icmp eq i64 %n65, 10
  %eq.i6467 = zext i1 %eq66 to i64
  %cond68 = trunc i64 %eq.i6467 to i1
  br i1 %cond68, label %then69, label %else70

then69:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)

else70:                                           ; preds = %merge64
  br label %merge71

merge71:                                          ; preds = %else70
  %n72 = load i64, ptr %n, align 4
  %eq73 = icmp eq i64 %n72, 11
  %eq.i6474 = zext i1 %eq73 to i64
  %cond75 = trunc i64 %eq.i6474 to i1
  br i1 %cond75, label %then76, label %else77

then76:                                           ; preds = %merge71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)

else77:                                           ; preds = %merge71
  br label %merge78

merge78:                                          ; preds = %else77
  %n79 = load i64, ptr %n, align 4
  %eq80 = icmp eq i64 %n79, 12
  %eq.i6481 = zext i1 %eq80 to i64
  %cond82 = trunc i64 %eq.i6481 to i1
  br i1 %cond82, label %then83, label %else84

then83:                                           ; preds = %merge78
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)

else84:                                           ; preds = %merge78
  br label %merge85

merge85:                                          ; preds = %else84
  %n86 = load i64, ptr %n, align 4
  %eq87 = icmp eq i64 %n86, 13
  %eq.i6488 = zext i1 %eq87 to i64
  %cond89 = trunc i64 %eq.i6488 to i1
  br i1 %cond89, label %then90, label %else91

then90:                                           ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)

else91:                                           ; preds = %merge85
  br label %merge92

merge92:                                          ; preds = %else91
  %n93 = load i64, ptr %n, align 4
  %eq94 = icmp eq i64 %n93, 14
  %eq.i6495 = zext i1 %eq94 to i64
  %cond96 = trunc i64 %eq.i6495 to i1
  br i1 %cond96, label %then97, label %else98

then97:                                           ; preds = %merge92
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)

else98:                                           ; preds = %merge92
  br label %merge99

merge99:                                          ; preds = %else98
  %n100 = load i64, ptr %n, align 4
  %eq101 = icmp eq i64 %n100, 15
  %eq.i64102 = zext i1 %eq101 to i64
  %cond103 = trunc i64 %eq.i64102 to i1
  br i1 %cond103, label %then104, label %else105

then104:                                          ; preds = %merge99
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)

else105:                                          ; preds = %merge99
  br label %merge106

merge106:                                         ; preds = %else105
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)
}

define i64 @crypto_poly1305_bytes_to_hex(i64 %0, i64 %1) {
entry:
  %buf = alloca i64, align 8
  store i64 %0, ptr %buf, align 4
  %len = alloca i64, align 8
  store i64 %1, ptr %len, align 4
  %result = alloca i64, align 8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %result, align 4
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 4
  %len2 = load i64, ptr %len, align 4
  %lt = icmp slt i64 %i1, %len2
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %buf3 = load i64, ptr %buf, align 4
  %i4 = load i64, ptr %i, align 4
  %call = call i64 @_poly1305_w_get(i64 %buf3, i64 %i4)
  %and = and i64 %call, 255
  %shr = ashr i64 %and, 4
  %and5 = and i64 %shr, 15
  %call6 = call i64 @_poly1305_hex_nibble(i64 %and5)
  %and7 = and i64 %and, 15
  %call8 = call i64 @_poly1305_hex_nibble(i64 %and7)
  store i64 0, ptr %result, align 4
  %i9 = load i64, ptr %i, align 4
  %add = add i64 %i9, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %result10 = load i64, ptr %result, align 4
  ret i64 %result10
}

define internal i64 @_poly1305_buf_u32_le(i64 %0, i64 %1) {
entry:
  %buf = alloca i64, align 8
  store i64 %0, ptr %buf, align 4
  %off = alloca i64, align 8
  store i64 %1, ptr %off, align 4
  %buf1 = load i64, ptr %buf, align 4
  %off2 = load i64, ptr %off, align 4
  %call = call i64 @_poly1305_w_get(i64 %buf1, i64 %off2)
  %and = and i64 %call, 255
  %buf3 = load i64, ptr %buf, align 4
  %off4 = load i64, ptr %off, align 4
  %add = add i64 %off4, 1
  %call5 = call i64 @_poly1305_w_get(i64 %buf3, i64 %add)
  %and6 = and i64 %call5, 255
  %buf7 = load i64, ptr %buf, align 4
  %off8 = load i64, ptr %off, align 4
  %add9 = add i64 %off8, 2
  %call10 = call i64 @_poly1305_w_get(i64 %buf7, i64 %add9)
  %and11 = and i64 %call10, 255
  %buf12 = load i64, ptr %buf, align 4
  %off13 = load i64, ptr %off, align 4
  %add14 = add i64 %off13, 3
  %call15 = call i64 @_poly1305_w_get(i64 %buf12, i64 %add14)
  %and16 = and i64 %call15, 255
  %shl = shl i64 %and6, 8
  %or = or i64 %and, %shl
  %shl17 = shl i64 %and11, 16
  %or18 = or i64 %or, %shl17
  %shl19 = shl i64 %and16, 24
  %or20 = or i64 %or18, %shl19
  ret i64 %or20
}

define internal i64 @_poly1305_init(i64 %0, i64 %1, i64 %2) {
entry:
  %key_buf = alloca i64, align 8
  store i64 %0, ptr %key_buf, align 4
  %r = alloca i64, align 8
  store i64 %1, ptr %r, align 4
  %s = alloca i64, align 8
  store i64 %2, ptr %s, align 4
  %key_buf1 = load i64, ptr %key_buf, align 4
  %call = call i64 @_poly1305_buf_u32_le(i64 %key_buf1, i64 0)
  %key_buf2 = load i64, ptr %key_buf, align 4
  %call3 = call i64 @_poly1305_buf_u32_le(i64 %key_buf2, i64 4)
  %key_buf4 = load i64, ptr %key_buf, align 4
  %call5 = call i64 @_poly1305_buf_u32_le(i64 %key_buf4, i64 8)
  %key_buf6 = load i64, ptr %key_buf, align 4
  %call7 = call i64 @_poly1305_buf_u32_le(i64 %key_buf6, i64 12)
  %and = and i64 %call, 268435455
  %and8 = and i64 %call3, 268435452
  %and9 = and i64 %call5, 268435452
  %and10 = and i64 %call7, 268435452
  %r11 = load i64, ptr %r, align 4
  %and12 = and i64 %and, 67108863
  %call13 = call i64 @_poly1305_w_set(i64 %r11, i64 0, i64 %and12)
  %r14 = load i64, ptr %r, align 4
  %shr = ashr i64 %and, 26
  %shl = shl i64 %and8, 6
  %or = or i64 %shr, %shl
  %and15 = and i64 %or, 67108863
  %call16 = call i64 @_poly1305_w_set(i64 %r14, i64 1, i64 %and15)
  %r17 = load i64, ptr %r, align 4
  %shr18 = ashr i64 %and8, 20
  %shl19 = shl i64 %and9, 12
  %or20 = or i64 %shr18, %shl19
  %and21 = and i64 %or20, 67108863
  %call22 = call i64 @_poly1305_w_set(i64 %r17, i64 2, i64 %and21)
  %r23 = load i64, ptr %r, align 4
  %shr24 = ashr i64 %and9, 14
  %shl25 = shl i64 %and10, 18
  %or26 = or i64 %shr24, %shl25
  %and27 = and i64 %or26, 67108863
  %call28 = call i64 @_poly1305_w_set(i64 %r23, i64 3, i64 %and27)
  %r29 = load i64, ptr %r, align 4
  %shr30 = ashr i64 %and10, 8
  %call31 = call i64 @_poly1305_w_set(i64 %r29, i64 4, i64 %shr30)
  %s32 = load i64, ptr %s, align 4
  %key_buf33 = load i64, ptr %key_buf, align 4
  %call34 = call i64 @_poly1305_buf_u32_le(i64 %key_buf33, i64 16)
  %call35 = call i64 @_poly1305_w_set(i64 %s32, i64 0, i64 %call34)
  %s36 = load i64, ptr %s, align 4
  %key_buf37 = load i64, ptr %key_buf, align 4
  %call38 = call i64 @_poly1305_buf_u32_le(i64 %key_buf37, i64 20)
  %call39 = call i64 @_poly1305_w_set(i64 %s36, i64 1, i64 %call38)
  %s40 = load i64, ptr %s, align 4
  %key_buf41 = load i64, ptr %key_buf, align 4
  %call42 = call i64 @_poly1305_buf_u32_le(i64 %key_buf41, i64 24)
  %call43 = call i64 @_poly1305_w_set(i64 %s40, i64 2, i64 %call42)
  %s44 = load i64, ptr %s, align 4
  %key_buf45 = load i64, ptr %key_buf, align 4
  %call46 = call i64 @_poly1305_buf_u32_le(i64 %key_buf45, i64 28)
  %call47 = call i64 @_poly1305_w_set(i64 %s44, i64 3, i64 %call46)
  ret i64 0
}

define internal i64 @_poly1305_block(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) {
entry:
  %h = alloca i64, align 8
  store i64 %0, ptr %h, align 4
  %r = alloca i64, align 8
  store i64 %1, ptr %r, align 4
  %msg_buf = alloca i64, align 8
  store i64 %2, ptr %msg_buf, align 4
  %offset = alloca i64, align 8
  store i64 %3, ptr %offset, align 4
  %nbytes = alloca i64, align 8
  store i64 %4, ptr %nbytes, align 4
  %t0 = alloca i64, align 8
  store i64 0, ptr %t0, align 4
  %t1 = alloca i64, align 8
  store i64 0, ptr %t1, align 4
  %t2 = alloca i64, align 8
  store i64 0, ptr %t2, align 4
  %t3 = alloca i64, align 8
  store i64 0, ptr %t3, align 4
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i1, 4
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 4
  %nbytes3 = load i64, ptr %nbytes, align 4
  %lt4 = icmp slt i64 %i2, %nbytes3
  %lt.i645 = zext i1 %lt4 to i64
  %cond6 = trunc i64 %lt.i645 to i1
  br i1 %cond6, label %then, label %else

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 4
  br label %while.cond14

then:                                             ; preds = %while.body
  %t07 = load i64, ptr %t0, align 4
  %msg_buf8 = load i64, ptr %msg_buf, align 4
  %offset9 = load i64, ptr %offset, align 4
  %i10 = load i64, ptr %i, align 4
  %add = add i64 %offset9, %i10
  %call = call i64 @_poly1305_w_get(i64 %msg_buf8, i64 %add)
  %and = and i64 %call, 255
  %i11 = load i64, ptr %i, align 4
  %mul = mul i64 %i11, 8
  %shl = shl i64 %and, %mul
  %or = or i64 %t07, %shl
  store i64 %or, ptr %t0, align 4
  br label %merge

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %or, %then ], [ 0, %else ]
  %i12 = load i64, ptr %i, align 4
  %add13 = add i64 %i12, 1
  store i64 %add13, ptr %i, align 4
  br label %while.cond

while.cond14:                                     ; preds = %merge29, %while.end
  %i17 = load i64, ptr %i, align 4
  %lt18 = icmp slt i64 %i17, 4
  %lt.i6419 = zext i1 %lt18 to i64
  %cond20 = trunc i64 %lt.i6419 to i1
  br i1 %cond20, label %while.body15, label %while.end16

while.body15:                                     ; preds = %while.cond14
  %i21 = load i64, ptr %i, align 4
  %add22 = add i64 %i21, 4
  %nbytes23 = load i64, ptr %nbytes, align 4
  %lt24 = icmp slt i64 %add22, %nbytes23
  %lt.i6425 = zext i1 %lt24 to i64
  %cond26 = trunc i64 %lt.i6425 to i1
  br i1 %cond26, label %then27, label %else28

while.end16:                                      ; preds = %while.cond14
  store i64 0, ptr %i, align 4
  br label %while.cond45

then27:                                           ; preds = %while.body15
  %t130 = load i64, ptr %t1, align 4
  %msg_buf31 = load i64, ptr %msg_buf, align 4
  %offset32 = load i64, ptr %offset, align 4
  %i33 = load i64, ptr %i, align 4
  %add34 = add i64 %offset32, %i33
  %add35 = add i64 %add34, 4
  %call36 = call i64 @_poly1305_w_get(i64 %msg_buf31, i64 %add35)
  %and37 = and i64 %call36, 255
  %i38 = load i64, ptr %i, align 4
  %mul39 = mul i64 %i38, 8
  %shl40 = shl i64 %and37, %mul39
  %or41 = or i64 %t130, %shl40
  store i64 %or41, ptr %t1, align 4
  br label %merge29

else28:                                           ; preds = %while.body15
  br label %merge29

merge29:                                          ; preds = %else28, %then27
  %ifval42 = phi i64 [ %or41, %then27 ], [ 0, %else28 ]
  %i43 = load i64, ptr %i, align 4
  %add44 = add i64 %i43, 1
  store i64 %add44, ptr %i, align 4
  br label %while.cond14

while.cond45:                                     ; preds = %merge60, %while.end16
  %i48 = load i64, ptr %i, align 4
  %lt49 = icmp slt i64 %i48, 4
  %lt.i6450 = zext i1 %lt49 to i64
  %cond51 = trunc i64 %lt.i6450 to i1
  br i1 %cond51, label %while.body46, label %while.end47

while.body46:                                     ; preds = %while.cond45
  %i52 = load i64, ptr %i, align 4
  %add53 = add i64 %i52, 8
  %nbytes54 = load i64, ptr %nbytes, align 4
  %lt55 = icmp slt i64 %add53, %nbytes54
  %lt.i6456 = zext i1 %lt55 to i64
  %cond57 = trunc i64 %lt.i6456 to i1
  br i1 %cond57, label %then58, label %else59

while.end47:                                      ; preds = %while.cond45
  store i64 0, ptr %i, align 4
  br label %while.cond76

then58:                                           ; preds = %while.body46
  %t261 = load i64, ptr %t2, align 4
  %msg_buf62 = load i64, ptr %msg_buf, align 4
  %offset63 = load i64, ptr %offset, align 4
  %i64 = load i64, ptr %i, align 4
  %add65 = add i64 %offset63, %i64
  %add66 = add i64 %add65, 8
  %call67 = call i64 @_poly1305_w_get(i64 %msg_buf62, i64 %add66)
  %and68 = and i64 %call67, 255
  %i69 = load i64, ptr %i, align 4
  %mul70 = mul i64 %i69, 8
  %shl71 = shl i64 %and68, %mul70
  %or72 = or i64 %t261, %shl71
  store i64 %or72, ptr %t2, align 4
  br label %merge60

else59:                                           ; preds = %while.body46
  br label %merge60

merge60:                                          ; preds = %else59, %then58
  %ifval73 = phi i64 [ %or72, %then58 ], [ 0, %else59 ]
  %i74 = load i64, ptr %i, align 4
  %add75 = add i64 %i74, 1
  store i64 %add75, ptr %i, align 4
  br label %while.cond45

while.cond76:                                     ; preds = %merge91, %while.end47
  %i79 = load i64, ptr %i, align 4
  %lt80 = icmp slt i64 %i79, 4
  %lt.i6481 = zext i1 %lt80 to i64
  %cond82 = trunc i64 %lt.i6481 to i1
  br i1 %cond82, label %while.body77, label %while.end78

while.body77:                                     ; preds = %while.cond76
  %i83 = load i64, ptr %i, align 4
  %add84 = add i64 %i83, 12
  %nbytes85 = load i64, ptr %nbytes, align 4
  %lt86 = icmp slt i64 %add84, %nbytes85
  %lt.i6487 = zext i1 %lt86 to i64
  %cond88 = trunc i64 %lt.i6487 to i1
  br i1 %cond88, label %then89, label %else90

while.end78:                                      ; preds = %while.cond76
  %m0 = alloca i64, align 8
  %t0107 = load i64, ptr %t0, align 4
  %and108 = and i64 %t0107, 67108863
  store i64 %and108, ptr %m0, align 4
  %m1 = alloca i64, align 8
  %t0109 = load i64, ptr %t0, align 4
  %shr = ashr i64 %t0109, 26
  %t1110 = load i64, ptr %t1, align 4
  %shl111 = shl i64 %t1110, 6
  %or112 = or i64 %shr, %shl111
  %and113 = and i64 %or112, 67108863
  store i64 %and113, ptr %m1, align 4
  %m2 = alloca i64, align 8
  %t1114 = load i64, ptr %t1, align 4
  %shr115 = ashr i64 %t1114, 20
  %t2116 = load i64, ptr %t2, align 4
  %shl117 = shl i64 %t2116, 12
  %or118 = or i64 %shr115, %shl117
  %and119 = and i64 %or118, 67108863
  store i64 %and119, ptr %m2, align 4
  %m3 = alloca i64, align 8
  %t2120 = load i64, ptr %t2, align 4
  %shr121 = ashr i64 %t2120, 14
  %t3122 = load i64, ptr %t3, align 4
  %shl123 = shl i64 %t3122, 18
  %or124 = or i64 %shr121, %shl123
  %and125 = and i64 %or124, 67108863
  store i64 %and125, ptr %m3, align 4
  %m4 = alloca i64, align 8
  %t3126 = load i64, ptr %t3, align 4
  %shr127 = ashr i64 %t3126, 8
  store i64 %shr127, ptr %m4, align 4
  %nbytes128 = load i64, ptr %nbytes, align 4
  %mul129 = mul i64 %nbytes128, 8
  %div = sdiv i64 %mul129, 26
  %mul130 = mul i64 %div, 26
  %sub = sub i64 %mul129, %mul130
  %shl131 = shl i64 1, %sub
  %eq = icmp eq i64 %div, 0
  %eq.i64 = zext i1 %eq to i64
  %cond132 = trunc i64 %eq.i64 to i1
  br i1 %cond132, label %then133, label %else134

then89:                                           ; preds = %while.body77
  %t392 = load i64, ptr %t3, align 4
  %msg_buf93 = load i64, ptr %msg_buf, align 4
  %offset94 = load i64, ptr %offset, align 4
  %i95 = load i64, ptr %i, align 4
  %add96 = add i64 %offset94, %i95
  %add97 = add i64 %add96, 12
  %call98 = call i64 @_poly1305_w_get(i64 %msg_buf93, i64 %add97)
  %and99 = and i64 %call98, 255
  %i100 = load i64, ptr %i, align 4
  %mul101 = mul i64 %i100, 8
  %shl102 = shl i64 %and99, %mul101
  %or103 = or i64 %t392, %shl102
  store i64 %or103, ptr %t3, align 4
  br label %merge91

else90:                                           ; preds = %while.body77
  br label %merge91

merge91:                                          ; preds = %else90, %then89
  %ifval104 = phi i64 [ %or103, %then89 ], [ 0, %else90 ]
  %i105 = load i64, ptr %i, align 4
  %add106 = add i64 %i105, 1
  store i64 %add106, ptr %i, align 4
  br label %while.cond76

then133:                                          ; preds = %while.end78
  %m0136 = load i64, ptr %m0, align 4
  %or137 = or i64 %m0136, %shl131
  store i64 %or137, ptr %m0, align 4
  br label %merge135

else134:                                          ; preds = %while.end78
  br label %merge135

merge135:                                         ; preds = %else134, %then133
  %ifval138 = phi i64 [ %or137, %then133 ], [ 0, %else134 ]
  %eq139 = icmp eq i64 %div, 1
  %eq.i64140 = zext i1 %eq139 to i64
  %cond141 = trunc i64 %eq.i64140 to i1
  br i1 %cond141, label %then142, label %else143

then142:                                          ; preds = %merge135
  %m1145 = load i64, ptr %m1, align 4
  %or146 = or i64 %m1145, %shl131
  store i64 %or146, ptr %m1, align 4
  br label %merge144

else143:                                          ; preds = %merge135
  br label %merge144

merge144:                                         ; preds = %else143, %then142
  %ifval147 = phi i64 [ %or146, %then142 ], [ 0, %else143 ]
  %eq148 = icmp eq i64 %div, 2
  %eq.i64149 = zext i1 %eq148 to i64
  %cond150 = trunc i64 %eq.i64149 to i1
  br i1 %cond150, label %then151, label %else152

then151:                                          ; preds = %merge144
  %m2154 = load i64, ptr %m2, align 4
  %or155 = or i64 %m2154, %shl131
  store i64 %or155, ptr %m2, align 4
  br label %merge153

else152:                                          ; preds = %merge144
  br label %merge153

merge153:                                         ; preds = %else152, %then151
  %ifval156 = phi i64 [ %or155, %then151 ], [ 0, %else152 ]
  %eq157 = icmp eq i64 %div, 3
  %eq.i64158 = zext i1 %eq157 to i64
  %cond159 = trunc i64 %eq.i64158 to i1
  br i1 %cond159, label %then160, label %else161

then160:                                          ; preds = %merge153
  %m3163 = load i64, ptr %m3, align 4
  %or164 = or i64 %m3163, %shl131
  store i64 %or164, ptr %m3, align 4
  br label %merge162

else161:                                          ; preds = %merge153
  br label %merge162

merge162:                                         ; preds = %else161, %then160
  %ifval165 = phi i64 [ %or164, %then160 ], [ 0, %else161 ]
  %eq166 = icmp eq i64 %div, 4
  %eq.i64167 = zext i1 %eq166 to i64
  %cond168 = trunc i64 %eq.i64167 to i1
  br i1 %cond168, label %then169, label %else170

then169:                                          ; preds = %merge162
  %m4172 = load i64, ptr %m4, align 4
  %or173 = or i64 %m4172, %shl131
  store i64 %or173, ptr %m4, align 4
  br label %merge171

else170:                                          ; preds = %merge162
  br label %merge171

merge171:                                         ; preds = %else170, %then169
  %ifval174 = phi i64 [ %or173, %then169 ], [ 0, %else170 ]
  %h0 = alloca i64, align 8
  %h175 = load i64, ptr %h, align 4
  %call176 = call i64 @_poly1305_w_get(i64 %h175, i64 0)
  %m0177 = load i64, ptr %m0, align 4
  %add178 = add i64 %call176, %m0177
  store i64 %add178, ptr %h0, align 4
  %h1 = alloca i64, align 8
  %h179 = load i64, ptr %h, align 4
  %call180 = call i64 @_poly1305_w_get(i64 %h179, i64 1)
  %m1181 = load i64, ptr %m1, align 4
  %add182 = add i64 %call180, %m1181
  store i64 %add182, ptr %h1, align 4
  %h2 = alloca i64, align 8
  %h183 = load i64, ptr %h, align 4
  %call184 = call i64 @_poly1305_w_get(i64 %h183, i64 2)
  %m2185 = load i64, ptr %m2, align 4
  %add186 = add i64 %call184, %m2185
  store i64 %add186, ptr %h2, align 4
  %h3 = alloca i64, align 8
  %h187 = load i64, ptr %h, align 4
  %call188 = call i64 @_poly1305_w_get(i64 %h187, i64 3)
  %m3189 = load i64, ptr %m3, align 4
  %add190 = add i64 %call188, %m3189
  store i64 %add190, ptr %h3, align 4
  %h4 = alloca i64, align 8
  %h191 = load i64, ptr %h, align 4
  %call192 = call i64 @_poly1305_w_get(i64 %h191, i64 4)
  %m4193 = load i64, ptr %m4, align 4
  %add194 = add i64 %call192, %m4193
  store i64 %add194, ptr %h4, align 4
  %r195 = load i64, ptr %r, align 4
  %call196 = call i64 @_poly1305_w_get(i64 %r195, i64 0)
  %r197 = load i64, ptr %r, align 4
  %call198 = call i64 @_poly1305_w_get(i64 %r197, i64 1)
  %r199 = load i64, ptr %r, align 4
  %call200 = call i64 @_poly1305_w_get(i64 %r199, i64 2)
  %r201 = load i64, ptr %r, align 4
  %call202 = call i64 @_poly1305_w_get(i64 %r201, i64 3)
  %r203 = load i64, ptr %r, align 4
  %call204 = call i64 @_poly1305_w_get(i64 %r203, i64 4)
  %mul205 = mul i64 %call198, 5
  %mul206 = mul i64 %call200, 5
  %mul207 = mul i64 %call202, 5
  %mul208 = mul i64 %call204, 5
  %d0 = alloca i64, align 8
  %h0209 = load i64, ptr %h0, align 4
  %mul210 = mul i64 %h0209, %call196
  %h1211 = load i64, ptr %h1, align 4
  %mul212 = mul i64 %h1211, %mul208
  %add213 = add i64 %mul210, %mul212
  %h2214 = load i64, ptr %h2, align 4
  %mul215 = mul i64 %h2214, %mul207
  %add216 = add i64 %add213, %mul215
  %h3217 = load i64, ptr %h3, align 4
  %mul218 = mul i64 %h3217, %mul206
  %add219 = add i64 %add216, %mul218
  %h4220 = load i64, ptr %h4, align 4
  %mul221 = mul i64 %h4220, %mul205
  %add222 = add i64 %add219, %mul221
  store i64 %add222, ptr %d0, align 4
  %d1 = alloca i64, align 8
  %h0223 = load i64, ptr %h0, align 4
  %mul224 = mul i64 %h0223, %call198
  %h1225 = load i64, ptr %h1, align 4
  %mul226 = mul i64 %h1225, %call196
  %add227 = add i64 %mul224, %mul226
  %h2228 = load i64, ptr %h2, align 4
  %mul229 = mul i64 %h2228, %mul208
  %add230 = add i64 %add227, %mul229
  %h3231 = load i64, ptr %h3, align 4
  %mul232 = mul i64 %h3231, %mul207
  %add233 = add i64 %add230, %mul232
  %h4234 = load i64, ptr %h4, align 4
  %mul235 = mul i64 %h4234, %mul206
  %add236 = add i64 %add233, %mul235
  store i64 %add236, ptr %d1, align 4
  %d2 = alloca i64, align 8
  %h0237 = load i64, ptr %h0, align 4
  %mul238 = mul i64 %h0237, %call200
  %h1239 = load i64, ptr %h1, align 4
  %mul240 = mul i64 %h1239, %call198
  %add241 = add i64 %mul238, %mul240
  %h2242 = load i64, ptr %h2, align 4
  %mul243 = mul i64 %h2242, %call196
  %add244 = add i64 %add241, %mul243
  %h3245 = load i64, ptr %h3, align 4
  %mul246 = mul i64 %h3245, %mul208
  %add247 = add i64 %add244, %mul246
  %h4248 = load i64, ptr %h4, align 4
  %mul249 = mul i64 %h4248, %mul207
  %add250 = add i64 %add247, %mul249
  store i64 %add250, ptr %d2, align 4
  %d3 = alloca i64, align 8
  %h0251 = load i64, ptr %h0, align 4
  %mul252 = mul i64 %h0251, %call202
  %h1253 = load i64, ptr %h1, align 4
  %mul254 = mul i64 %h1253, %call200
  %add255 = add i64 %mul252, %mul254
  %h2256 = load i64, ptr %h2, align 4
  %mul257 = mul i64 %h2256, %call198
  %add258 = add i64 %add255, %mul257
  %h3259 = load i64, ptr %h3, align 4
  %mul260 = mul i64 %h3259, %call196
  %add261 = add i64 %add258, %mul260
  %h4262 = load i64, ptr %h4, align 4
  %mul263 = mul i64 %h4262, %mul208
  %add264 = add i64 %add261, %mul263
  store i64 %add264, ptr %d3, align 4
  %d4 = alloca i64, align 8
  %h0265 = load i64, ptr %h0, align 4
  %mul266 = mul i64 %h0265, %call204
  %h1267 = load i64, ptr %h1, align 4
  %mul268 = mul i64 %h1267, %call202
  %add269 = add i64 %mul266, %mul268
  %h2270 = load i64, ptr %h2, align 4
  %mul271 = mul i64 %h2270, %call200
  %add272 = add i64 %add269, %mul271
  %h3273 = load i64, ptr %h3, align 4
  %mul274 = mul i64 %h3273, %call198
  %add275 = add i64 %add272, %mul274
  %h4276 = load i64, ptr %h4, align 4
  %mul277 = mul i64 %h4276, %call196
  %add278 = add i64 %add275, %mul277
  store i64 %add278, ptr %d4, align 4
  %c = alloca i64, align 8
  %d0279 = load i64, ptr %d0, align 4
  %shr280 = ashr i64 %d0279, 26
  store i64 %shr280, ptr %c, align 4
  %d0281 = load i64, ptr %d0, align 4
  %and282 = and i64 %d0281, 67108863
  store i64 %and282, ptr %h0, align 4
  %d1283 = load i64, ptr %d1, align 4
  %c284 = load i64, ptr %c, align 4
  %add285 = add i64 %d1283, %c284
  store i64 %add285, ptr %d1, align 4
  %d1286 = load i64, ptr %d1, align 4
  %shr287 = ashr i64 %d1286, 26
  store i64 %shr287, ptr %c, align 4
  %d1288 = load i64, ptr %d1, align 4
  %and289 = and i64 %d1288, 67108863
  store i64 %and289, ptr %h1, align 4
  %d2290 = load i64, ptr %d2, align 4
  %c291 = load i64, ptr %c, align 4
  %add292 = add i64 %d2290, %c291
  store i64 %add292, ptr %d2, align 4
  %d2293 = load i64, ptr %d2, align 4
  %shr294 = ashr i64 %d2293, 26
  store i64 %shr294, ptr %c, align 4
  %d2295 = load i64, ptr %d2, align 4
  %and296 = and i64 %d2295, 67108863
  store i64 %and296, ptr %h2, align 4
  %d3297 = load i64, ptr %d3, align 4
  %c298 = load i64, ptr %c, align 4
  %add299 = add i64 %d3297, %c298
  store i64 %add299, ptr %d3, align 4
  %d3300 = load i64, ptr %d3, align 4
  %shr301 = ashr i64 %d3300, 26
  store i64 %shr301, ptr %c, align 4
  %d3302 = load i64, ptr %d3, align 4
  %and303 = and i64 %d3302, 67108863
  store i64 %and303, ptr %h3, align 4
  %d4304 = load i64, ptr %d4, align 4
  %c305 = load i64, ptr %c, align 4
  %add306 = add i64 %d4304, %c305
  store i64 %add306, ptr %d4, align 4
  %d4307 = load i64, ptr %d4, align 4
  %shr308 = ashr i64 %d4307, 26
  store i64 %shr308, ptr %c, align 4
  %d4309 = load i64, ptr %d4, align 4
  %and310 = and i64 %d4309, 67108863
  store i64 %and310, ptr %h4, align 4
  %h0311 = load i64, ptr %h0, align 4
  %c312 = load i64, ptr %c, align 4
  %mul313 = mul i64 %c312, 5
  %add314 = add i64 %h0311, %mul313
  store i64 %add314, ptr %h0, align 4
  %h0315 = load i64, ptr %h0, align 4
  %shr316 = ashr i64 %h0315, 26
  store i64 %shr316, ptr %c, align 4
  %h0317 = load i64, ptr %h0, align 4
  %and318 = and i64 %h0317, 67108863
  store i64 %and318, ptr %h0, align 4
  %h1319 = load i64, ptr %h1, align 4
  %c320 = load i64, ptr %c, align 4
  %add321 = add i64 %h1319, %c320
  store i64 %add321, ptr %h1, align 4
  %h322 = load i64, ptr %h, align 4
  %h0323 = load i64, ptr %h0, align 4
  %call324 = call i64 @_poly1305_w_set(i64 %h322, i64 0, i64 %h0323)
  %h325 = load i64, ptr %h, align 4
  %h1326 = load i64, ptr %h1, align 4
  %call327 = call i64 @_poly1305_w_set(i64 %h325, i64 1, i64 %h1326)
  %h328 = load i64, ptr %h, align 4
  %h2329 = load i64, ptr %h2, align 4
  %call330 = call i64 @_poly1305_w_set(i64 %h328, i64 2, i64 %h2329)
  %h331 = load i64, ptr %h, align 4
  %h3332 = load i64, ptr %h3, align 4
  %call333 = call i64 @_poly1305_w_set(i64 %h331, i64 3, i64 %h3332)
  %h334 = load i64, ptr %h, align 4
  %h4335 = load i64, ptr %h4, align 4
  %call336 = call i64 @_poly1305_w_set(i64 %h334, i64 4, i64 %h4335)
  ret i64 0
}

define internal i64 @_poly1305_finish(i64 %0, i64 %1, i64 %2) {
entry:
  %h = alloca i64, align 8
  store i64 %0, ptr %h, align 4
  %s = alloca i64, align 8
  store i64 %1, ptr %s, align 4
  %tag = alloca i64, align 8
  store i64 %2, ptr %tag, align 4
  %h0 = alloca i64, align 8
  %h1 = load i64, ptr %h, align 4
  %call = call i64 @_poly1305_w_get(i64 %h1, i64 0)
  store i64 %call, ptr %h0, align 4
  %h12 = alloca i64, align 8
  %h3 = load i64, ptr %h, align 4
  %call4 = call i64 @_poly1305_w_get(i64 %h3, i64 1)
  store i64 %call4, ptr %h12, align 4
  %h2 = alloca i64, align 8
  %h5 = load i64, ptr %h, align 4
  %call6 = call i64 @_poly1305_w_get(i64 %h5, i64 2)
  store i64 %call6, ptr %h2, align 4
  %h37 = alloca i64, align 8
  %h8 = load i64, ptr %h, align 4
  %call9 = call i64 @_poly1305_w_get(i64 %h8, i64 3)
  store i64 %call9, ptr %h37, align 4
  %h4 = alloca i64, align 8
  %h10 = load i64, ptr %h, align 4
  %call11 = call i64 @_poly1305_w_get(i64 %h10, i64 4)
  store i64 %call11, ptr %h4, align 4
  %c = alloca i64, align 8
  %h112 = load i64, ptr %h12, align 4
  %shr = ashr i64 %h112, 26
  store i64 %shr, ptr %c, align 4
  %h113 = load i64, ptr %h12, align 4
  %and = and i64 %h113, 67108863
  store i64 %and, ptr %h12, align 4
  %h214 = load i64, ptr %h2, align 4
  %c15 = load i64, ptr %c, align 4
  %add = add i64 %h214, %c15
  store i64 %add, ptr %h2, align 4
  %h216 = load i64, ptr %h2, align 4
  %shr17 = ashr i64 %h216, 26
  store i64 %shr17, ptr %c, align 4
  %h218 = load i64, ptr %h2, align 4
  %and19 = and i64 %h218, 67108863
  store i64 %and19, ptr %h2, align 4
  %h320 = load i64, ptr %h37, align 4
  %c21 = load i64, ptr %c, align 4
  %add22 = add i64 %h320, %c21
  store i64 %add22, ptr %h37, align 4
  %h323 = load i64, ptr %h37, align 4
  %shr24 = ashr i64 %h323, 26
  store i64 %shr24, ptr %c, align 4
  %h325 = load i64, ptr %h37, align 4
  %and26 = and i64 %h325, 67108863
  store i64 %and26, ptr %h37, align 4
  %h427 = load i64, ptr %h4, align 4
  %c28 = load i64, ptr %c, align 4
  %add29 = add i64 %h427, %c28
  store i64 %add29, ptr %h4, align 4
  %h430 = load i64, ptr %h4, align 4
  %shr31 = ashr i64 %h430, 26
  store i64 %shr31, ptr %c, align 4
  %h432 = load i64, ptr %h4, align 4
  %and33 = and i64 %h432, 67108863
  store i64 %and33, ptr %h4, align 4
  %h034 = load i64, ptr %h0, align 4
  %c35 = load i64, ptr %c, align 4
  %mul = mul i64 %c35, 5
  %add36 = add i64 %h034, %mul
  store i64 %add36, ptr %h0, align 4
  %h037 = load i64, ptr %h0, align 4
  %shr38 = ashr i64 %h037, 26
  store i64 %shr38, ptr %c, align 4
  %h039 = load i64, ptr %h0, align 4
  %and40 = and i64 %h039, 67108863
  store i64 %and40, ptr %h0, align 4
  %h141 = load i64, ptr %h12, align 4
  %c42 = load i64, ptr %c, align 4
  %add43 = add i64 %h141, %c42
  store i64 %add43, ptr %h12, align 4
  %g0 = alloca i64, align 8
  %h044 = load i64, ptr %h0, align 4
  %add45 = add i64 %h044, 5
  store i64 %add45, ptr %g0, align 4
  %g046 = load i64, ptr %g0, align 4
  %shr47 = ashr i64 %g046, 26
  store i64 %shr47, ptr %c, align 4
  %g048 = load i64, ptr %g0, align 4
  %and49 = and i64 %g048, 67108863
  store i64 %and49, ptr %g0, align 4
  %g1 = alloca i64, align 8
  %h150 = load i64, ptr %h12, align 4
  %c51 = load i64, ptr %c, align 4
  %add52 = add i64 %h150, %c51
  store i64 %add52, ptr %g1, align 4
  %g153 = load i64, ptr %g1, align 4
  %shr54 = ashr i64 %g153, 26
  store i64 %shr54, ptr %c, align 4
  %g155 = load i64, ptr %g1, align 4
  %and56 = and i64 %g155, 67108863
  store i64 %and56, ptr %g1, align 4
  %g2 = alloca i64, align 8
  %h257 = load i64, ptr %h2, align 4
  %c58 = load i64, ptr %c, align 4
  %add59 = add i64 %h257, %c58
  store i64 %add59, ptr %g2, align 4
  %g260 = load i64, ptr %g2, align 4
  %shr61 = ashr i64 %g260, 26
  store i64 %shr61, ptr %c, align 4
  %g262 = load i64, ptr %g2, align 4
  %and63 = and i64 %g262, 67108863
  store i64 %and63, ptr %g2, align 4
  %g3 = alloca i64, align 8
  %h364 = load i64, ptr %h37, align 4
  %c65 = load i64, ptr %c, align 4
  %add66 = add i64 %h364, %c65
  store i64 %add66, ptr %g3, align 4
  %g367 = load i64, ptr %g3, align 4
  %shr68 = ashr i64 %g367, 26
  store i64 %shr68, ptr %c, align 4
  %g369 = load i64, ptr %g3, align 4
  %and70 = and i64 %g369, 67108863
  store i64 %and70, ptr %g3, align 4
  %g4 = alloca i64, align 8
  %h471 = load i64, ptr %h4, align 4
  %c72 = load i64, ptr %c, align 4
  %add73 = add i64 %h471, %c72
  %sub = sub i64 %add73, 67108864
  store i64 %sub, ptr %g4, align 4
  %g474 = load i64, ptr %g4, align 4
  %shr75 = ashr i64 %g474, 63
  %g476 = load i64, ptr %g4, align 4
  %ge = icmp sge i64 %g476, 0
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %g077 = load i64, ptr %g0, align 4
  store i64 %g077, ptr %h0, align 4
  %g178 = load i64, ptr %g1, align 4
  store i64 %g178, ptr %h12, align 4
  %g279 = load i64, ptr %g2, align 4
  store i64 %g279, ptr %h2, align 4
  %g380 = load i64, ptr %g3, align 4
  store i64 %g380, ptr %h37, align 4
  %g481 = load i64, ptr %g4, align 4
  store i64 %g481, ptr %h4, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %g481, %then ], [ 0, %else ]
  %f0 = alloca i64, align 8
  %h082 = load i64, ptr %h0, align 4
  %h183 = load i64, ptr %h12, align 4
  %shl = shl i64 %h183, 26
  %or = or i64 %h082, %shl
  %and84 = and i64 %or, 4294967295
  store i64 %and84, ptr %f0, align 4
  %f1 = alloca i64, align 8
  %h185 = load i64, ptr %h12, align 4
  %shr86 = ashr i64 %h185, 6
  %h287 = load i64, ptr %h2, align 4
  %shl88 = shl i64 %h287, 20
  %or89 = or i64 %shr86, %shl88
  %and90 = and i64 %or89, 4294967295
  store i64 %and90, ptr %f1, align 4
  %f2 = alloca i64, align 8
  %h291 = load i64, ptr %h2, align 4
  %shr92 = ashr i64 %h291, 12
  %h393 = load i64, ptr %h37, align 4
  %shl94 = shl i64 %h393, 14
  %or95 = or i64 %shr92, %shl94
  %and96 = and i64 %or95, 4294967295
  store i64 %and96, ptr %f2, align 4
  %f3 = alloca i64, align 8
  %h397 = load i64, ptr %h37, align 4
  %shr98 = ashr i64 %h397, 18
  %h499 = load i64, ptr %h4, align 4
  %shl100 = shl i64 %h499, 8
  %or101 = or i64 %shr98, %shl100
  %and102 = and i64 %or101, 4294967295
  store i64 %and102, ptr %f3, align 4
  %s103 = load i64, ptr %s, align 4
  %call104 = call i64 @_poly1305_w_get(i64 %s103, i64 0)
  %s105 = load i64, ptr %s, align 4
  %call106 = call i64 @_poly1305_w_get(i64 %s105, i64 1)
  %s107 = load i64, ptr %s, align 4
  %call108 = call i64 @_poly1305_w_get(i64 %s107, i64 2)
  %s109 = load i64, ptr %s, align 4
  %call110 = call i64 @_poly1305_w_get(i64 %s109, i64 3)
  %f0111 = load i64, ptr %f0, align 4
  %add112 = add i64 %f0111, %call104
  store i64 %add112, ptr %f0, align 4
  %f0113 = load i64, ptr %f0, align 4
  %shr114 = ashr i64 %f0113, 32
  store i64 %shr114, ptr %c, align 4
  %f0115 = load i64, ptr %f0, align 4
  %and116 = and i64 %f0115, 4294967295
  store i64 %and116, ptr %f0, align 4
  %f1117 = load i64, ptr %f1, align 4
  %add118 = add i64 %f1117, %call106
  %c119 = load i64, ptr %c, align 4
  %add120 = add i64 %add118, %c119
  store i64 %add120, ptr %f1, align 4
  %f1121 = load i64, ptr %f1, align 4
  %shr122 = ashr i64 %f1121, 32
  store i64 %shr122, ptr %c, align 4
  %f1123 = load i64, ptr %f1, align 4
  %and124 = and i64 %f1123, 4294967295
  store i64 %and124, ptr %f1, align 4
  %f2125 = load i64, ptr %f2, align 4
  %add126 = add i64 %f2125, %call108
  %c127 = load i64, ptr %c, align 4
  %add128 = add i64 %add126, %c127
  store i64 %add128, ptr %f2, align 4
  %f2129 = load i64, ptr %f2, align 4
  %shr130 = ashr i64 %f2129, 32
  store i64 %shr130, ptr %c, align 4
  %f2131 = load i64, ptr %f2, align 4
  %and132 = and i64 %f2131, 4294967295
  store i64 %and132, ptr %f2, align 4
  %f3133 = load i64, ptr %f3, align 4
  %add134 = add i64 %f3133, %call110
  %c135 = load i64, ptr %c, align 4
  %add136 = add i64 %add134, %c135
  store i64 %add136, ptr %f3, align 4
  %f3137 = load i64, ptr %f3, align 4
  %and138 = and i64 %f3137, 4294967295
  store i64 %and138, ptr %f3, align 4
  %tag139 = load i64, ptr %tag, align 4
  %f0140 = load i64, ptr %f0, align 4
  %and141 = and i64 %f0140, 255
  %call142 = call i64 @_poly1305_w_set(i64 %tag139, i64 0, i64 %and141)
  %tag143 = load i64, ptr %tag, align 4
  %f0144 = load i64, ptr %f0, align 4
  %shr145 = ashr i64 %f0144, 8
  %and146 = and i64 %shr145, 255
  %call147 = call i64 @_poly1305_w_set(i64 %tag143, i64 1, i64 %and146)
  %tag148 = load i64, ptr %tag, align 4
  %f0149 = load i64, ptr %f0, align 4
  %shr150 = ashr i64 %f0149, 16
  %and151 = and i64 %shr150, 255
  %call152 = call i64 @_poly1305_w_set(i64 %tag148, i64 2, i64 %and151)
  %tag153 = load i64, ptr %tag, align 4
  %f0154 = load i64, ptr %f0, align 4
  %shr155 = ashr i64 %f0154, 24
  %and156 = and i64 %shr155, 255
  %call157 = call i64 @_poly1305_w_set(i64 %tag153, i64 3, i64 %and156)
  %tag158 = load i64, ptr %tag, align 4
  %f1159 = load i64, ptr %f1, align 4
  %and160 = and i64 %f1159, 255
  %call161 = call i64 @_poly1305_w_set(i64 %tag158, i64 4, i64 %and160)
  %tag162 = load i64, ptr %tag, align 4
  %f1163 = load i64, ptr %f1, align 4
  %shr164 = ashr i64 %f1163, 8
  %and165 = and i64 %shr164, 255
  %call166 = call i64 @_poly1305_w_set(i64 %tag162, i64 5, i64 %and165)
  %tag167 = load i64, ptr %tag, align 4
  %f1168 = load i64, ptr %f1, align 4
  %shr169 = ashr i64 %f1168, 16
  %and170 = and i64 %shr169, 255
  %call171 = call i64 @_poly1305_w_set(i64 %tag167, i64 6, i64 %and170)
  %tag172 = load i64, ptr %tag, align 4
  %f1173 = load i64, ptr %f1, align 4
  %shr174 = ashr i64 %f1173, 24
  %and175 = and i64 %shr174, 255
  %call176 = call i64 @_poly1305_w_set(i64 %tag172, i64 7, i64 %and175)
  %tag177 = load i64, ptr %tag, align 4
  %f2178 = load i64, ptr %f2, align 4
  %and179 = and i64 %f2178, 255
  %call180 = call i64 @_poly1305_w_set(i64 %tag177, i64 8, i64 %and179)
  %tag181 = load i64, ptr %tag, align 4
  %f2182 = load i64, ptr %f2, align 4
  %shr183 = ashr i64 %f2182, 8
  %and184 = and i64 %shr183, 255
  %call185 = call i64 @_poly1305_w_set(i64 %tag181, i64 9, i64 %and184)
  %tag186 = load i64, ptr %tag, align 4
  %f2187 = load i64, ptr %f2, align 4
  %shr188 = ashr i64 %f2187, 16
  %and189 = and i64 %shr188, 255
  %call190 = call i64 @_poly1305_w_set(i64 %tag186, i64 10, i64 %and189)
  %tag191 = load i64, ptr %tag, align 4
  %f2192 = load i64, ptr %f2, align 4
  %shr193 = ashr i64 %f2192, 24
  %and194 = and i64 %shr193, 255
  %call195 = call i64 @_poly1305_w_set(i64 %tag191, i64 11, i64 %and194)
  %tag196 = load i64, ptr %tag, align 4
  %f3197 = load i64, ptr %f3, align 4
  %and198 = and i64 %f3197, 255
  %call199 = call i64 @_poly1305_w_set(i64 %tag196, i64 12, i64 %and198)
  %tag200 = load i64, ptr %tag, align 4
  %f3201 = load i64, ptr %f3, align 4
  %shr202 = ashr i64 %f3201, 8
  %and203 = and i64 %shr202, 255
  %call204 = call i64 @_poly1305_w_set(i64 %tag200, i64 13, i64 %and203)
  %tag205 = load i64, ptr %tag, align 4
  %f3206 = load i64, ptr %f3, align 4
  %shr207 = ashr i64 %f3206, 16
  %and208 = and i64 %shr207, 255
  %call209 = call i64 @_poly1305_w_set(i64 %tag205, i64 14, i64 %and208)
  %tag210 = load i64, ptr %tag, align 4
  %f3211 = load i64, ptr %f3, align 4
  %shr212 = ashr i64 %f3211, 24
  %and213 = and i64 %shr212, 255
  %call214 = call i64 @_poly1305_w_set(i64 %tag210, i64 15, i64 %and213)
  ret i64 0
}

define i64 @crypto_poly1305_mac(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %key_buf = alloca i64, align 8
  store i64 %0, ptr %key_buf, align 4
  %msg_buf = alloca i64, align 8
  store i64 %1, ptr %msg_buf, align 4
  %msg_len = alloca i64, align 8
  store i64 %2, ptr %msg_len, align 4
  %tag = alloca i64, align 8
  store i64 %3, ptr %tag, align 4
  %call = call i64 @calloc(i64 5, i64 8)
  %call1 = call i64 @calloc(i64 4, i64 8)
  %call2 = call i64 @calloc(i64 5, i64 8)
  %key_buf3 = load i64, ptr %key_buf, align 4
  %call4 = call i64 @_poly1305_init(i64 %key_buf3, i64 %call, i64 %call1)
  %offset = alloca i64, align 8
  store i64 0, ptr %offset, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %offset5 = load i64, ptr %offset, align 4
  %add = add i64 %offset5, 16
  %msg_len6 = load i64, ptr %msg_len, align 4
  %le = icmp sle i64 %add, %msg_len6
  %le.i64 = zext i1 %le to i64
  %cond = trunc i64 %le.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %msg_buf7 = load i64, ptr %msg_buf, align 4
  %offset8 = load i64, ptr %offset, align 4
  %call9 = call i64 @_poly1305_block(i64 %call2, i64 %call, i64 %msg_buf7, i64 %offset8, i64 16)
  %offset10 = load i64, ptr %offset, align 4
  %add11 = add i64 %offset10, 16
  store i64 %add11, ptr %offset, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %offset12 = load i64, ptr %offset, align 4
  %msg_len13 = load i64, ptr %msg_len, align 4
  %lt = icmp slt i64 %offset12, %msg_len13
  %lt.i64 = zext i1 %lt to i64
  %cond14 = trunc i64 %lt.i64 to i1
  br i1 %cond14, label %then, label %else

then:                                             ; preds = %while.end
  %msg_buf15 = load i64, ptr %msg_buf, align 4
  %offset16 = load i64, ptr %offset, align 4
  %msg_len17 = load i64, ptr %msg_len, align 4
  %offset18 = load i64, ptr %offset, align 4
  %sub = sub i64 %msg_len17, %offset18
  %call19 = call i64 @_poly1305_block(i64 %call2, i64 %call, i64 %msg_buf15, i64 %offset16, i64 %sub)
  br label %merge

else:                                             ; preds = %while.end
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call19, %then ], [ 0, %else ]
  %tag20 = load i64, ptr %tag, align 4
  %call21 = call i64 @_poly1305_finish(i64 %call2, i64 %call1, i64 %tag20)
  %call22 = call i64 @free(i64 %call)
  %call23 = call i64 @free(i64 %call1)
  %call24 = call i64 @free(i64 %call2)
  ret i64 0
}
