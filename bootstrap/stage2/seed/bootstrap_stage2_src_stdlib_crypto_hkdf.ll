; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/hkdf.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/hkdf.vl"
target triple = "arm64-apple-darwin24.6.0"

@_hkdf_digest_size = constant i64 32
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

declare i64 @calloc(i64, i64)

declare i64 @free(i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

declare i64 @crypto_hmac_sha256_buf(i64, i64, i64, i64)

define internal i64 @_hkdf_w_get(i64 %0, i64 %1) {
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

define internal i64 @_hkdf_w_set(i64 %0, i64 %1, i64 %2) {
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

define internal i64 @_hkdf_hex_nibble(i64 %0) {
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

define internal i64 @_hkdf_hex_val(i64 %0) {
entry:
  %c = alloca i64, align 8
  store i64 %0, ptr %c, align 4
  %c1 = load i64, ptr %c, align 4
  %ge = icmp sge i64 %c1, 48
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %c2 = load i64, ptr %c, align 4
  %le = icmp sle i64 %c2, 57
  %le.i64 = zext i1 %le to i64
  %cond3 = trunc i64 %le.i64 to i1
  br i1 %cond3, label %then4, label %else5

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ]
  %c8 = load i64, ptr %c, align 4
  %ge9 = icmp sge i64 %c8, 97
  %ge.i6410 = zext i1 %ge9 to i64
  %cond11 = trunc i64 %ge.i6410 to i1
  br i1 %cond11, label %then12, label %else13

then4:                                            ; preds = %then
  %c7 = load i64, ptr %c, align 4
  %sub = sub i64 %c7, 48
  ret i64 %sub

else5:                                            ; preds = %then
  br label %merge6

merge6:                                           ; preds = %else5
  br label %merge

then12:                                           ; preds = %merge
  %c15 = load i64, ptr %c, align 4
  %le16 = icmp sle i64 %c15, 102
  %le.i6417 = zext i1 %le16 to i64
  %cond18 = trunc i64 %le.i6417 to i1
  br i1 %cond18, label %then19, label %else20

else13:                                           ; preds = %merge
  br label %merge14

merge14:                                          ; preds = %else13, %merge21
  %ifval24 = phi i64 [ 0, %merge21 ], [ 0, %else13 ]
  %c25 = load i64, ptr %c, align 4
  %ge26 = icmp sge i64 %c25, 65
  %ge.i6427 = zext i1 %ge26 to i64
  %cond28 = trunc i64 %ge.i6427 to i1
  br i1 %cond28, label %then29, label %else30

then19:                                           ; preds = %then12
  %c22 = load i64, ptr %c, align 4
  %sub23 = sub i64 %c22, 97
  %add = add i64 %sub23, 10
  ret i64 %add

else20:                                           ; preds = %then12
  br label %merge21

merge21:                                          ; preds = %else20
  br label %merge14

then29:                                           ; preds = %merge14
  %c32 = load i64, ptr %c, align 4
  %le33 = icmp sle i64 %c32, 70
  %le.i6434 = zext i1 %le33 to i64
  %cond35 = trunc i64 %le.i6434 to i1
  br i1 %cond35, label %then36, label %else37

else30:                                           ; preds = %merge14
  br label %merge31

merge31:                                          ; preds = %else30, %merge38
  %ifval42 = phi i64 [ 0, %merge38 ], [ 0, %else30 ]
  ret i64 0

then36:                                           ; preds = %then29
  %c39 = load i64, ptr %c, align 4
  %sub40 = sub i64 %c39, 65
  %add41 = add i64 %sub40, 10
  ret i64 %add41

else37:                                           ; preds = %then29
  br label %merge38

merge38:                                          ; preds = %else37
  br label %merge31
}

define internal i64 @_hkdf_bytes_to_hex(i64 %0, i64 %1) {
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
  %call = call i64 @_hkdf_w_get(i64 %buf3, i64 %i4)
  %and = and i64 %call, 255
  %shr = ashr i64 %and, 4
  %and5 = and i64 %shr, 15
  %call6 = call i64 @_hkdf_hex_nibble(i64 %and5)
  %and7 = and i64 %and, 15
  %call8 = call i64 @_hkdf_hex_nibble(i64 %and7)
  store i64 0, ptr %result, align 4
  %i9 = load i64, ptr %i, align 4
  %add = add i64 %i9, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %result10 = load i64, ptr %result, align 4
  ret i64 %result10
}

define internal i64 @_hkdf_hmac_sha256(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) {
entry:
  %key_buf = alloca i64, align 8
  store i64 %0, ptr %key_buf, align 4
  %key_len = alloca i64, align 8
  store i64 %1, ptr %key_len, align 4
  %msg_buf = alloca i64, align 8
  store i64 %2, ptr %msg_buf, align 4
  %msg_len = alloca i64, align 8
  store i64 %3, ptr %msg_len, align 4
  %out_buf = alloca i64, align 8
  store i64 %4, ptr %out_buf, align 4
  %key_buf1 = load i64, ptr %key_buf, align 4
  %key_len2 = load i64, ptr %key_len, align 4
  %msg_buf3 = load i64, ptr %msg_buf, align 4
  %msg_len4 = load i64, ptr %msg_len, align 4
  %call = call i64 @crypto_hmac_sha256_buf(i64 %key_buf1, i64 %key_len2, i64 %msg_buf3, i64 %msg_len4)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i5 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i5, 32
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i6 = load i64, ptr %i, align 4
  %mul = mul i64 %i6, 2
  %chr = call i64 @byte_at(i64 %call, i64 %mul)
  %call7 = call i64 @_hkdf_hex_val(i64 %chr)
  %add = add i64 %mul, 1
  %chr8 = call i64 @byte_at(i64 %call, i64 %add)
  %call9 = call i64 @_hkdf_hex_val(i64 %chr8)
  %out_buf10 = load i64, ptr %out_buf, align 4
  %i11 = load i64, ptr %i, align 4
  %shl = shl i64 %call7, 4
  %or = or i64 %shl, %call9
  %call12 = call i64 @_hkdf_w_set(i64 %out_buf10, i64 %i11, i64 %or)
  %i13 = load i64, ptr %i, align 4
  %add14 = add i64 %i13, 1
  store i64 %add14, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  ret i64 0
}

declare i64 @byte_at(i64, i64)

define i64 @crypto_hkdf_sha256_extract(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) {
entry:
  %salt_buf = alloca i64, align 8
  store i64 %0, ptr %salt_buf, align 4
  %salt_len = alloca i64, align 8
  store i64 %1, ptr %salt_len, align 4
  %ikm_buf = alloca i64, align 8
  store i64 %2, ptr %ikm_buf, align 4
  %ikm_len = alloca i64, align 8
  store i64 %3, ptr %ikm_len, align 4
  %prk_out = alloca i64, align 8
  store i64 %4, ptr %prk_out, align 4
  %salt_len1 = load i64, ptr %salt_len, align 4
  %eq = icmp eq i64 %salt_len1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %call = call i64 @calloc(i64 32, i64 8)
  %ikm_buf2 = load i64, ptr %ikm_buf, align 4
  %ikm_len3 = load i64, ptr %ikm_len, align 4
  %prk_out4 = load i64, ptr %prk_out, align 4
  %call5 = call i64 @_hkdf_hmac_sha256(i64 %call, i64 32, i64 %ikm_buf2, i64 %ikm_len3, i64 %prk_out4)
  %call6 = call i64 @free(i64 %call)
  br label %merge

else:                                             ; preds = %entry
  %salt_buf7 = load i64, ptr %salt_buf, align 4
  %salt_len8 = load i64, ptr %salt_len, align 4
  %ikm_buf9 = load i64, ptr %ikm_buf, align 4
  %ikm_len10 = load i64, ptr %ikm_len, align 4
  %prk_out11 = load i64, ptr %prk_out, align 4
  %call12 = call i64 @_hkdf_hmac_sha256(i64 %salt_buf7, i64 %salt_len8, i64 %ikm_buf9, i64 %ikm_len10, i64 %prk_out11)
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call12, %else ]
  ret i64 0
}

define i64 @crypto_hkdf_sha256_expand(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) {
entry:
  %prk_buf = alloca i64, align 8
  store i64 %0, ptr %prk_buf, align 4
  %info_buf = alloca i64, align 8
  store i64 %1, ptr %info_buf, align 4
  %info_len = alloca i64, align 8
  store i64 %2, ptr %info_len, align 4
  %length = alloca i64, align 8
  store i64 %3, ptr %length, align 4
  %okm_out = alloca i64, align 8
  store i64 %4, ptr %okm_out, align 4
  %length1 = load i64, ptr %length, align 4
  %add = add i64 %length1, 32
  %sub = sub i64 %add, 1
  %div = sdiv i64 %sub, 32
  %call = call i64 @calloc(i64 32, i64 8)
  %t_prev_len = alloca i64, align 8
  store i64 0, ptr %t_prev_len, align 4
  %offset = alloca i64, align 8
  store i64 0, ptr %offset, align 4
  %iter = alloca i64, align 8
  store i64 1, ptr %iter, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.end70, %entry
  %iter2 = load i64, ptr %iter, align 4
  %le = icmp sle i64 %iter2, %div
  %le.i64 = zext i1 %le to i64
  %cond = trunc i64 %le.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %t_prev_len3 = load i64, ptr %t_prev_len, align 4
  %info_len4 = load i64, ptr %info_len, align 4
  %add5 = add i64 %t_prev_len3, %info_len4
  %add6 = add i64 %add5, 1
  %call7 = call i64 @calloc(i64 %add6, i64 8)
  %j = alloca i64, align 8
  store i64 0, ptr %j, align 4
  br label %while.cond8

while.end:                                        ; preds = %while.cond
  %call87 = call i64 @free(i64 %call)
  ret i64 0

while.cond8:                                      ; preds = %while.body9, %while.body
  %j11 = load i64, ptr %j, align 4
  %t_prev_len12 = load i64, ptr %t_prev_len, align 4
  %lt = icmp slt i64 %j11, %t_prev_len12
  %lt.i64 = zext i1 %lt to i64
  %cond13 = trunc i64 %lt.i64 to i1
  br i1 %cond13, label %while.body9, label %while.end10

while.body9:                                      ; preds = %while.cond8
  %j14 = load i64, ptr %j, align 4
  %j15 = load i64, ptr %j, align 4
  %call16 = call i64 @_hkdf_w_get(i64 %call, i64 %j15)
  %call17 = call i64 @_hkdf_w_set(i64 %call7, i64 %j14, i64 %call16)
  %j18 = load i64, ptr %j, align 4
  %add19 = add i64 %j18, 1
  store i64 %add19, ptr %j, align 4
  br label %while.cond8

while.end10:                                      ; preds = %while.cond8
  store i64 0, ptr %j, align 4
  br label %while.cond20

while.cond20:                                     ; preds = %while.body21, %while.end10
  %j23 = load i64, ptr %j, align 4
  %info_len24 = load i64, ptr %info_len, align 4
  %lt25 = icmp slt i64 %j23, %info_len24
  %lt.i6426 = zext i1 %lt25 to i64
  %cond27 = trunc i64 %lt.i6426 to i1
  br i1 %cond27, label %while.body21, label %while.end22

while.body21:                                     ; preds = %while.cond20
  %t_prev_len28 = load i64, ptr %t_prev_len, align 4
  %j29 = load i64, ptr %j, align 4
  %add30 = add i64 %t_prev_len28, %j29
  %info_buf31 = load i64, ptr %info_buf, align 4
  %j32 = load i64, ptr %j, align 4
  %call33 = call i64 @_hkdf_w_get(i64 %info_buf31, i64 %j32)
  %call34 = call i64 @_hkdf_w_set(i64 %call7, i64 %add30, i64 %call33)
  %j35 = load i64, ptr %j, align 4
  %add36 = add i64 %j35, 1
  store i64 %add36, ptr %j, align 4
  br label %while.cond20

while.end22:                                      ; preds = %while.cond20
  %t_prev_len37 = load i64, ptr %t_prev_len, align 4
  %info_len38 = load i64, ptr %info_len, align 4
  %add39 = add i64 %t_prev_len37, %info_len38
  %iter40 = load i64, ptr %iter, align 4
  %and = and i64 %iter40, 255
  %call41 = call i64 @_hkdf_w_set(i64 %call7, i64 %add39, i64 %and)
  %call42 = call i64 @calloc(i64 32, i64 8)
  %prk_buf43 = load i64, ptr %prk_buf, align 4
  %call44 = call i64 @_hkdf_hmac_sha256(i64 %prk_buf43, i64 32, i64 %call7, i64 %add6, i64 %call42)
  %call45 = call i64 @free(i64 %call7)
  %remaining = alloca i64, align 8
  %length46 = load i64, ptr %length, align 4
  %offset47 = load i64, ptr %offset, align 4
  %sub48 = sub i64 %length46, %offset47
  store i64 %sub48, ptr %remaining, align 4
  %remaining49 = load i64, ptr %remaining, align 4
  %gt = icmp sgt i64 %remaining49, 32
  %gt.i64 = zext i1 %gt to i64
  %cond50 = trunc i64 %gt.i64 to i1
  br i1 %cond50, label %then, label %else

then:                                             ; preds = %while.end22
  store i64 32, ptr %remaining, align 4
  br label %merge

else:                                             ; preds = %while.end22
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 32, %then ], [ 0, %else ]
  store i64 0, ptr %j, align 4
  br label %while.cond51

while.cond51:                                     ; preds = %while.body52, %merge
  %j54 = load i64, ptr %j, align 4
  %remaining55 = load i64, ptr %remaining, align 4
  %lt56 = icmp slt i64 %j54, %remaining55
  %lt.i6457 = zext i1 %lt56 to i64
  %cond58 = trunc i64 %lt.i6457 to i1
  br i1 %cond58, label %while.body52, label %while.end53

while.body52:                                     ; preds = %while.cond51
  %okm_out59 = load i64, ptr %okm_out, align 4
  %offset60 = load i64, ptr %offset, align 4
  %j61 = load i64, ptr %j, align 4
  %add62 = add i64 %offset60, %j61
  %j63 = load i64, ptr %j, align 4
  %call64 = call i64 @_hkdf_w_get(i64 %call42, i64 %j63)
  %call65 = call i64 @_hkdf_w_set(i64 %okm_out59, i64 %add62, i64 %call64)
  %j66 = load i64, ptr %j, align 4
  %add67 = add i64 %j66, 1
  store i64 %add67, ptr %j, align 4
  br label %while.cond51

while.end53:                                      ; preds = %while.cond51
  store i64 0, ptr %j, align 4
  br label %while.cond68

while.cond68:                                     ; preds = %while.body69, %while.end53
  %j71 = load i64, ptr %j, align 4
  %lt72 = icmp slt i64 %j71, 32
  %lt.i6473 = zext i1 %lt72 to i64
  %cond74 = trunc i64 %lt.i6473 to i1
  br i1 %cond74, label %while.body69, label %while.end70

while.body69:                                     ; preds = %while.cond68
  %j75 = load i64, ptr %j, align 4
  %j76 = load i64, ptr %j, align 4
  %call77 = call i64 @_hkdf_w_get(i64 %call42, i64 %j76)
  %call78 = call i64 @_hkdf_w_set(i64 %call, i64 %j75, i64 %call77)
  %j79 = load i64, ptr %j, align 4
  %add80 = add i64 %j79, 1
  store i64 %add80, ptr %j, align 4
  br label %while.cond68

while.end70:                                      ; preds = %while.cond68
  %call81 = call i64 @free(i64 %call42)
  store i64 32, ptr %t_prev_len, align 4
  %offset82 = load i64, ptr %offset, align 4
  %remaining83 = load i64, ptr %remaining, align 4
  %add84 = add i64 %offset82, %remaining83
  store i64 %add84, ptr %offset, align 4
  %iter85 = load i64, ptr %iter, align 4
  %add86 = add i64 %iter85, 1
  store i64 %add86, ptr %iter, align 4
  br label %while.cond
}
