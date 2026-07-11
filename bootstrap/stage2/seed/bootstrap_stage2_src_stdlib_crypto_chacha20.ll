; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/chacha20.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/chacha20.vl"
target triple = "arm64-apple-darwin24.6.0"

@_chacha20_mask32 = constant i64 4294967295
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

define internal i64 @_chacha20_w_get(i64 %0, i64 %1) {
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

define internal i64 @_chacha20_w_set(i64 %0, i64 %1, i64 %2) {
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

define internal i64 @_chacha20_u32_add(i64 %0, i64 %1) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 4
  %a1 = load i64, ptr %a, align 4
  %b2 = load i64, ptr %b, align 4
  %add = add i64 %a1, %b2
  %and = and i64 %add, 4294967295
  ret i64 %and
}

define internal i64 @_chacha20_u32_rotl(i64 %0, i64 %1) {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 4
  %n = alloca i64, align 8
  store i64 %1, ptr %n, align 4
  %val1 = load i64, ptr %val, align 4
  %and = and i64 %val1, 4294967295
  %n2 = load i64, ptr %n, align 4
  %and3 = and i64 %n2, 31
  %shl = shl i64 %and, %and3
  %sub = sub i64 32, %and3
  %shr = ashr i64 %and, %sub
  %or = or i64 %shl, %shr
  %and4 = and i64 %or, 4294967295
  ret i64 %and4
}

define internal i64 @_chacha20_qr(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 4
  %ai = alloca i64, align 8
  store i64 %1, ptr %ai, align 4
  %bi = alloca i64, align 8
  store i64 %2, ptr %bi, align 4
  %ci = alloca i64, align 8
  store i64 %3, ptr %ci, align 4
  %di = alloca i64, align 8
  store i64 %4, ptr %di, align 4
  %a = alloca i64, align 8
  %state1 = load i64, ptr %state, align 4
  %ai2 = load i64, ptr %ai, align 4
  %call = call i64 @_chacha20_w_get(i64 %state1, i64 %ai2)
  store i64 %call, ptr %a, align 4
  %b = alloca i64, align 8
  %state3 = load i64, ptr %state, align 4
  %bi4 = load i64, ptr %bi, align 4
  %call5 = call i64 @_chacha20_w_get(i64 %state3, i64 %bi4)
  store i64 %call5, ptr %b, align 4
  %c = alloca i64, align 8
  %state6 = load i64, ptr %state, align 4
  %ci7 = load i64, ptr %ci, align 4
  %call8 = call i64 @_chacha20_w_get(i64 %state6, i64 %ci7)
  store i64 %call8, ptr %c, align 4
  %d = alloca i64, align 8
  %state9 = load i64, ptr %state, align 4
  %di10 = load i64, ptr %di, align 4
  %call11 = call i64 @_chacha20_w_get(i64 %state9, i64 %di10)
  store i64 %call11, ptr %d, align 4
  %a12 = load i64, ptr %a, align 4
  %b13 = load i64, ptr %b, align 4
  %call14 = call i64 @_chacha20_u32_add(i64 %a12, i64 %b13)
  store i64 %call14, ptr %a, align 4
  %d15 = load i64, ptr %d, align 4
  %a16 = load i64, ptr %a, align 4
  %xor = xor i64 %d15, %a16
  %call17 = call i64 @_chacha20_u32_rotl(i64 %xor, i64 16)
  store i64 %call17, ptr %d, align 4
  %c18 = load i64, ptr %c, align 4
  %d19 = load i64, ptr %d, align 4
  %call20 = call i64 @_chacha20_u32_add(i64 %c18, i64 %d19)
  store i64 %call20, ptr %c, align 4
  %b21 = load i64, ptr %b, align 4
  %c22 = load i64, ptr %c, align 4
  %xor23 = xor i64 %b21, %c22
  %call24 = call i64 @_chacha20_u32_rotl(i64 %xor23, i64 12)
  store i64 %call24, ptr %b, align 4
  %a25 = load i64, ptr %a, align 4
  %b26 = load i64, ptr %b, align 4
  %call27 = call i64 @_chacha20_u32_add(i64 %a25, i64 %b26)
  store i64 %call27, ptr %a, align 4
  %d28 = load i64, ptr %d, align 4
  %a29 = load i64, ptr %a, align 4
  %xor30 = xor i64 %d28, %a29
  %call31 = call i64 @_chacha20_u32_rotl(i64 %xor30, i64 8)
  store i64 %call31, ptr %d, align 4
  %c32 = load i64, ptr %c, align 4
  %d33 = load i64, ptr %d, align 4
  %call34 = call i64 @_chacha20_u32_add(i64 %c32, i64 %d33)
  store i64 %call34, ptr %c, align 4
  %b35 = load i64, ptr %b, align 4
  %c36 = load i64, ptr %c, align 4
  %xor37 = xor i64 %b35, %c36
  %call38 = call i64 @_chacha20_u32_rotl(i64 %xor37, i64 7)
  store i64 %call38, ptr %b, align 4
  %state39 = load i64, ptr %state, align 4
  %ai40 = load i64, ptr %ai, align 4
  %a41 = load i64, ptr %a, align 4
  %call42 = call i64 @_chacha20_w_set(i64 %state39, i64 %ai40, i64 %a41)
  %state43 = load i64, ptr %state, align 4
  %bi44 = load i64, ptr %bi, align 4
  %b45 = load i64, ptr %b, align 4
  %call46 = call i64 @_chacha20_w_set(i64 %state43, i64 %bi44, i64 %b45)
  %state47 = load i64, ptr %state, align 4
  %ci48 = load i64, ptr %ci, align 4
  %c49 = load i64, ptr %c, align 4
  %call50 = call i64 @_chacha20_w_set(i64 %state47, i64 %ci48, i64 %c49)
  %state51 = load i64, ptr %state, align 4
  %di52 = load i64, ptr %di, align 4
  %d53 = load i64, ptr %d, align 4
  %call54 = call i64 @_chacha20_w_set(i64 %state51, i64 %di52, i64 %d53)
  ret i64 0
}

define i64 @crypto_chacha20_block(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %key = alloca i64, align 8
  store i64 %0, ptr %key, align 4
  %counter = alloca i64, align 8
  store i64 %1, ptr %counter, align 4
  %nonce = alloca i64, align 8
  store i64 %2, ptr %nonce, align 4
  %output = alloca i64, align 8
  store i64 %3, ptr %output, align 4
  %call = call i64 @calloc(i64 16, i64 8)
  %call1 = call i64 @_chacha20_w_set(i64 %call, i64 0, i64 1634760805)
  %call2 = call i64 @_chacha20_w_set(i64 %call, i64 1, i64 857760878)
  %call3 = call i64 @_chacha20_w_set(i64 %call, i64 2, i64 2036477234)
  %call4 = call i64 @_chacha20_w_set(i64 %call, i64 3, i64 1797285236)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i5 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i5, 8
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i6 = load i64, ptr %i, align 4
  %mul = mul i64 %i6, 4
  %key7 = load i64, ptr %key, align 4
  %call8 = call i64 @_chacha20_w_get(i64 %key7, i64 %mul)
  %and = and i64 %call8, 255
  %key9 = load i64, ptr %key, align 4
  %add = add i64 %mul, 1
  %call10 = call i64 @_chacha20_w_get(i64 %key9, i64 %add)
  %and11 = and i64 %call10, 255
  %shl = shl i64 %and11, 8
  %or = or i64 %and, %shl
  %key12 = load i64, ptr %key, align 4
  %add13 = add i64 %mul, 2
  %call14 = call i64 @_chacha20_w_get(i64 %key12, i64 %add13)
  %and15 = and i64 %call14, 255
  %shl16 = shl i64 %and15, 16
  %or17 = or i64 %or, %shl16
  %key18 = load i64, ptr %key, align 4
  %add19 = add i64 %mul, 3
  %call20 = call i64 @_chacha20_w_get(i64 %key18, i64 %add19)
  %and21 = and i64 %call20, 255
  %shl22 = shl i64 %and21, 24
  %or23 = or i64 %or17, %shl22
  %i24 = load i64, ptr %i, align 4
  %add25 = add i64 4, %i24
  %and26 = and i64 %or23, 4294967295
  %call27 = call i64 @_chacha20_w_set(i64 %call, i64 %add25, i64 %and26)
  %i28 = load i64, ptr %i, align 4
  %add29 = add i64 %i28, 1
  store i64 %add29, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %counter30 = load i64, ptr %counter, align 4
  %and31 = and i64 %counter30, 4294967295
  %call32 = call i64 @_chacha20_w_set(i64 %call, i64 12, i64 %and31)
  store i64 0, ptr %i, align 4
  br label %while.cond33

while.cond33:                                     ; preds = %while.body34, %while.end
  %i36 = load i64, ptr %i, align 4
  %lt37 = icmp slt i64 %i36, 3
  %lt.i6438 = zext i1 %lt37 to i64
  %cond39 = trunc i64 %lt.i6438 to i1
  br i1 %cond39, label %while.body34, label %while.end35

while.body34:                                     ; preds = %while.cond33
  %i40 = load i64, ptr %i, align 4
  %mul41 = mul i64 %i40, 4
  %nonce42 = load i64, ptr %nonce, align 4
  %call43 = call i64 @_chacha20_w_get(i64 %nonce42, i64 %mul41)
  %and44 = and i64 %call43, 255
  %nonce45 = load i64, ptr %nonce, align 4
  %add46 = add i64 %mul41, 1
  %call47 = call i64 @_chacha20_w_get(i64 %nonce45, i64 %add46)
  %and48 = and i64 %call47, 255
  %shl49 = shl i64 %and48, 8
  %or50 = or i64 %and44, %shl49
  %nonce51 = load i64, ptr %nonce, align 4
  %add52 = add i64 %mul41, 2
  %call53 = call i64 @_chacha20_w_get(i64 %nonce51, i64 %add52)
  %and54 = and i64 %call53, 255
  %shl55 = shl i64 %and54, 16
  %or56 = or i64 %or50, %shl55
  %nonce57 = load i64, ptr %nonce, align 4
  %add58 = add i64 %mul41, 3
  %call59 = call i64 @_chacha20_w_get(i64 %nonce57, i64 %add58)
  %and60 = and i64 %call59, 255
  %shl61 = shl i64 %and60, 24
  %or62 = or i64 %or56, %shl61
  %i63 = load i64, ptr %i, align 4
  %add64 = add i64 13, %i63
  %and65 = and i64 %or62, 4294967295
  %call66 = call i64 @_chacha20_w_set(i64 %call, i64 %add64, i64 %and65)
  %i67 = load i64, ptr %i, align 4
  %add68 = add i64 %i67, 1
  store i64 %add68, ptr %i, align 4
  br label %while.cond33

while.end35:                                      ; preds = %while.cond33
  %call69 = call i64 @calloc(i64 16, i64 8)
  store i64 0, ptr %i, align 4
  br label %while.cond70

while.cond70:                                     ; preds = %while.body71, %while.end35
  %i73 = load i64, ptr %i, align 4
  %lt74 = icmp slt i64 %i73, 16
  %lt.i6475 = zext i1 %lt74 to i64
  %cond76 = trunc i64 %lt.i6475 to i1
  br i1 %cond76, label %while.body71, label %while.end72

while.body71:                                     ; preds = %while.cond70
  %i77 = load i64, ptr %i, align 4
  %i78 = load i64, ptr %i, align 4
  %call79 = call i64 @_chacha20_w_get(i64 %call, i64 %i78)
  %call80 = call i64 @_chacha20_w_set(i64 %call69, i64 %i77, i64 %call79)
  %i81 = load i64, ptr %i, align 4
  %add82 = add i64 %i81, 1
  store i64 %add82, ptr %i, align 4
  br label %while.cond70

while.end72:                                      ; preds = %while.cond70
  %round = alloca i64, align 8
  store i64 0, ptr %round, align 4
  br label %while.cond83

while.cond83:                                     ; preds = %while.body84, %while.end72
  %round86 = load i64, ptr %round, align 4
  %lt87 = icmp slt i64 %round86, 10
  %lt.i6488 = zext i1 %lt87 to i64
  %cond89 = trunc i64 %lt.i6488 to i1
  br i1 %cond89, label %while.body84, label %while.end85

while.body84:                                     ; preds = %while.cond83
  %call90 = call i64 @_chacha20_qr(i64 %call, i64 0, i64 4, i64 8, i64 12)
  %call91 = call i64 @_chacha20_qr(i64 %call, i64 1, i64 5, i64 9, i64 13)
  %call92 = call i64 @_chacha20_qr(i64 %call, i64 2, i64 6, i64 10, i64 14)
  %call93 = call i64 @_chacha20_qr(i64 %call, i64 3, i64 7, i64 11, i64 15)
  %call94 = call i64 @_chacha20_qr(i64 %call, i64 0, i64 5, i64 10, i64 15)
  %call95 = call i64 @_chacha20_qr(i64 %call, i64 1, i64 6, i64 11, i64 12)
  %call96 = call i64 @_chacha20_qr(i64 %call, i64 2, i64 7, i64 8, i64 13)
  %call97 = call i64 @_chacha20_qr(i64 %call, i64 3, i64 4, i64 9, i64 14)
  %round98 = load i64, ptr %round, align 4
  %add99 = add i64 %round98, 1
  store i64 %add99, ptr %round, align 4
  br label %while.cond83

while.end85:                                      ; preds = %while.cond83
  store i64 0, ptr %i, align 4
  br label %while.cond100

while.cond100:                                    ; preds = %while.body101, %while.end85
  %i103 = load i64, ptr %i, align 4
  %lt104 = icmp slt i64 %i103, 16
  %lt.i64105 = zext i1 %lt104 to i64
  %cond106 = trunc i64 %lt.i64105 to i1
  br i1 %cond106, label %while.body101, label %while.end102

while.body101:                                    ; preds = %while.cond100
  %i107 = load i64, ptr %i, align 4
  %call108 = call i64 @_chacha20_w_get(i64 %call, i64 %i107)
  %i109 = load i64, ptr %i, align 4
  %call110 = call i64 @_chacha20_w_get(i64 %call69, i64 %i109)
  %call111 = call i64 @_chacha20_u32_add(i64 %call108, i64 %call110)
  %i112 = load i64, ptr %i, align 4
  %mul113 = mul i64 %i112, 4
  %output114 = load i64, ptr %output, align 4
  %and115 = and i64 %call111, 255
  %call116 = call i64 @_chacha20_w_set(i64 %output114, i64 %mul113, i64 %and115)
  %output117 = load i64, ptr %output, align 4
  %add118 = add i64 %mul113, 1
  %shr = ashr i64 %call111, 8
  %and119 = and i64 %shr, 255
  %call120 = call i64 @_chacha20_w_set(i64 %output117, i64 %add118, i64 %and119)
  %output121 = load i64, ptr %output, align 4
  %add122 = add i64 %mul113, 2
  %shr123 = ashr i64 %call111, 16
  %and124 = and i64 %shr123, 255
  %call125 = call i64 @_chacha20_w_set(i64 %output121, i64 %add122, i64 %and124)
  %output126 = load i64, ptr %output, align 4
  %add127 = add i64 %mul113, 3
  %shr128 = ashr i64 %call111, 24
  %and129 = and i64 %shr128, 255
  %call130 = call i64 @_chacha20_w_set(i64 %output126, i64 %add127, i64 %and129)
  %i131 = load i64, ptr %i, align 4
  %add132 = add i64 %i131, 1
  store i64 %add132, ptr %i, align 4
  br label %while.cond100

while.end102:                                     ; preds = %while.cond100
  %call133 = call i64 @free(i64 %call)
  %call134 = call i64 @free(i64 %call69)
  ret i64 0
}

define internal i64 @_chacha20_hex_nibble(i64 %0) {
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

define i64 @crypto_chacha20_bytes_to_hex(i64 %0, i64 %1) {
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
  %call = call i64 @_chacha20_w_get(i64 %buf3, i64 %i4)
  %and = and i64 %call, 255
  %shr = ashr i64 %and, 4
  %and5 = and i64 %shr, 15
  %call6 = call i64 @_chacha20_hex_nibble(i64 %and5)
  %and7 = and i64 %and, 15
  %call8 = call i64 @_chacha20_hex_nibble(i64 %and7)
  store i64 0, ptr %result, align 4
  %i9 = load i64, ptr %i, align 4
  %add = add i64 %i9, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %result10 = load i64, ptr %result, align 4
  ret i64 %result10
}
