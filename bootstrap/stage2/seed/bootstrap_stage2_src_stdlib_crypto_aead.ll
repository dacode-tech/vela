; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/aead.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/aead.vl"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @calloc(i64, i64)

declare i64 @free(i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

declare i64 @__vela_crypto_lshr(i64, i64)

declare i64 @crypto_chacha20_block(i64, i64, i64, i64)

declare i64 @crypto_poly1305_mac(i64, i64, i64, i64)

declare i64 @crypto_aes128_encrypt_block(i64, i64, i64)

declare i64 @crypto_aes_key_expansion(i64, i64)

define internal i64 @_aead_w_get(i64 %0, i64 %1) {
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

define internal i64 @_aead_w_set(i64 %0, i64 %1, i64 %2) {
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

define internal i64 @_aead_ct_bytes_eq(i64 %0, i64 %1, i64 %2) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 4
  %len = alloca i64, align 8
  store i64 %2, ptr %len, align 4
  %diff = alloca i64, align 8
  store i64 0, ptr %diff, align 4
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
  %diff3 = load i64, ptr %diff, align 4
  %a4 = load i64, ptr %a, align 4
  %i5 = load i64, ptr %i, align 4
  %call = call i64 @_aead_w_get(i64 %a4, i64 %i5)
  %b6 = load i64, ptr %b, align 4
  %i7 = load i64, ptr %i, align 4
  %call8 = call i64 @_aead_w_get(i64 %b6, i64 %i7)
  %xor = xor i64 %call, %call8
  %or = or i64 %diff3, %xor
  store i64 %or, ptr %diff, align 4
  %i9 = load i64, ptr %i, align 4
  %add = add i64 %i9, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %diff10 = load i64, ptr %diff, align 4
  %sub = sub i64 0, %diff10
  %diff11 = load i64, ptr %diff, align 4
  %or12 = or i64 %diff11, %sub
  %call13 = call i64 @__vela_crypto_lshr(i64 %or12, i64 63)
  %sub14 = sub i64 1, %call13
  ret i64 %sub14
}

define internal i64 @_aead_chacha20_xor(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) {
entry:
  %key_buf = alloca i64, align 8
  store i64 %0, ptr %key_buf, align 4
  %nonce_buf = alloca i64, align 8
  store i64 %1, ptr %nonce_buf, align 4
  %counter = alloca i64, align 8
  store i64 %2, ptr %counter, align 4
  %input = alloca i64, align 8
  store i64 %3, ptr %input, align 4
  %output = alloca i64, align 8
  store i64 %4, ptr %output, align 4
  %len = alloca i64, align 8
  store i64 %5, ptr %len, align 4
  %call = call i64 @calloc(i64 64, i64 8)
  %ctr = alloca i64, align 8
  %counter1 = load i64, ptr %counter, align 4
  store i64 %counter1, ptr %ctr, align 4
  %offset = alloca i64, align 8
  store i64 0, ptr %offset, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.end10, %entry
  %offset2 = load i64, ptr %offset, align 4
  %len3 = load i64, ptr %len, align 4
  %lt = icmp slt i64 %offset2, %len3
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %key_buf4 = load i64, ptr %key_buf, align 4
  %ctr5 = load i64, ptr %ctr, align 4
  %nonce_buf6 = load i64, ptr %nonce_buf, align 4
  %call7 = call i64 @crypto_chacha20_block(i64 %key_buf4, i64 %ctr5, i64 %nonce_buf6, i64 %call)
  %j = alloca i64, align 8
  store i64 0, ptr %j, align 4
  br label %while.cond8

while.end:                                        ; preds = %while.cond
  %call40 = call i64 @free(i64 %call)
  ret i64 0

while.cond8:                                      ; preds = %merge, %while.body
  %j11 = load i64, ptr %j, align 4
  %lt12 = icmp slt i64 %j11, 64
  %lt.i6413 = zext i1 %lt12 to i64
  %cond14 = trunc i64 %lt.i6413 to i1
  br i1 %cond14, label %while.body9, label %while.end10

while.body9:                                      ; preds = %while.cond8
  %offset15 = load i64, ptr %offset, align 4
  %j16 = load i64, ptr %j, align 4
  %add = add i64 %offset15, %j16
  %len17 = load i64, ptr %len, align 4
  %lt18 = icmp slt i64 %add, %len17
  %lt.i6419 = zext i1 %lt18 to i64
  %cond20 = trunc i64 %lt.i6419 to i1
  br i1 %cond20, label %then, label %else

while.end10:                                      ; preds = %while.cond8
  %ctr36 = load i64, ptr %ctr, align 4
  %add37 = add i64 %ctr36, 1
  store i64 %add37, ptr %ctr, align 4
  %offset38 = load i64, ptr %offset, align 4
  %add39 = add i64 %offset38, 64
  store i64 %add39, ptr %offset, align 4
  br label %while.cond

then:                                             ; preds = %while.body9
  %output21 = load i64, ptr %output, align 4
  %offset22 = load i64, ptr %offset, align 4
  %j23 = load i64, ptr %j, align 4
  %add24 = add i64 %offset22, %j23
  %input25 = load i64, ptr %input, align 4
  %offset26 = load i64, ptr %offset, align 4
  %j27 = load i64, ptr %j, align 4
  %add28 = add i64 %offset26, %j27
  %call29 = call i64 @_aead_w_get(i64 %input25, i64 %add28)
  %and = and i64 %call29, 255
  %j30 = load i64, ptr %j, align 4
  %call31 = call i64 @_aead_w_get(i64 %call, i64 %j30)
  %and32 = and i64 %call31, 255
  %xor = xor i64 %and, %and32
  %call33 = call i64 @_aead_w_set(i64 %output21, i64 %add24, i64 %xor)
  br label %merge

else:                                             ; preds = %while.body9
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call33, %then ], [ 0, %else ]
  %j34 = load i64, ptr %j, align 4
  %add35 = add i64 %j34, 1
  store i64 %add35, ptr %j, align 4
  br label %while.cond8
}

define internal i64 @_aead_build_mac_data(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %aad = alloca i64, align 8
  store i64 %0, ptr %aad, align 4
  %aad_len = alloca i64, align 8
  store i64 %1, ptr %aad_len, align 4
  %ct = alloca i64, align 8
  store i64 %2, ptr %ct, align 4
  %ct_len = alloca i64, align 8
  store i64 %3, ptr %ct_len, align 4
  %aad_padded = alloca i64, align 8
  %aad_len1 = load i64, ptr %aad_len, align 4
  store i64 %aad_len1, ptr %aad_padded, align 4
  %aad_len2 = load i64, ptr %aad_len, align 4
  %aad_len3 = load i64, ptr %aad_len, align 4
  %div = sdiv i64 %aad_len3, 16
  %mul = mul i64 %div, 16
  %sub = sub i64 %aad_len2, %mul
  %ne = icmp ne i64 %sub, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %aad_len4 = load i64, ptr %aad_len, align 4
  %div5 = sdiv i64 %aad_len4, 16
  %add = add i64 %div5, 1
  %mul6 = mul i64 %add, 16
  store i64 %mul6, ptr %aad_padded, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %mul6, %then ], [ 0, %else ]
  %ct_padded = alloca i64, align 8
  %ct_len7 = load i64, ptr %ct_len, align 4
  store i64 %ct_len7, ptr %ct_padded, align 4
  %ct_len8 = load i64, ptr %ct_len, align 4
  %ct_len9 = load i64, ptr %ct_len, align 4
  %div10 = sdiv i64 %ct_len9, 16
  %mul11 = mul i64 %div10, 16
  %sub12 = sub i64 %ct_len8, %mul11
  %ne13 = icmp ne i64 %sub12, 0
  %ne.i6414 = zext i1 %ne13 to i64
  %cond15 = trunc i64 %ne.i6414 to i1
  br i1 %cond15, label %then16, label %else17

then16:                                           ; preds = %merge
  %ct_len19 = load i64, ptr %ct_len, align 4
  %div20 = sdiv i64 %ct_len19, 16
  %add21 = add i64 %div20, 1
  %mul22 = mul i64 %add21, 16
  store i64 %mul22, ptr %ct_padded, align 4
  br label %merge18

else17:                                           ; preds = %merge
  br label %merge18

merge18:                                          ; preds = %else17, %then16
  %ifval23 = phi i64 [ %mul22, %then16 ], [ 0, %else17 ]
  %aad_padded24 = load i64, ptr %aad_padded, align 4
  %ct_padded25 = load i64, ptr %ct_padded, align 4
  %add26 = add i64 %aad_padded24, %ct_padded25
  %add27 = add i64 %add26, 16
  %call = call i64 @calloc(i64 %add27, i64 8)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %merge18
  %i28 = load i64, ptr %i, align 4
  %aad_len29 = load i64, ptr %aad_len, align 4
  %lt = icmp slt i64 %i28, %aad_len29
  %lt.i64 = zext i1 %lt to i64
  %cond30 = trunc i64 %lt.i64 to i1
  br i1 %cond30, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i31 = load i64, ptr %i, align 4
  %aad32 = load i64, ptr %aad, align 4
  %i33 = load i64, ptr %i, align 4
  %call34 = call i64 @_aead_w_get(i64 %aad32, i64 %i33)
  %call35 = call i64 @_aead_w_set(i64 %call, i64 %i31, i64 %call34)
  %i36 = load i64, ptr %i, align 4
  %add37 = add i64 %i36, 1
  store i64 %add37, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 4
  br label %while.cond38

while.cond38:                                     ; preds = %while.body39, %while.end
  %i41 = load i64, ptr %i, align 4
  %ct_len42 = load i64, ptr %ct_len, align 4
  %lt43 = icmp slt i64 %i41, %ct_len42
  %lt.i6444 = zext i1 %lt43 to i64
  %cond45 = trunc i64 %lt.i6444 to i1
  br i1 %cond45, label %while.body39, label %while.end40

while.body39:                                     ; preds = %while.cond38
  %aad_padded46 = load i64, ptr %aad_padded, align 4
  %i47 = load i64, ptr %i, align 4
  %add48 = add i64 %aad_padded46, %i47
  %ct49 = load i64, ptr %ct, align 4
  %i50 = load i64, ptr %i, align 4
  %call51 = call i64 @_aead_w_get(i64 %ct49, i64 %i50)
  %call52 = call i64 @_aead_w_set(i64 %call, i64 %add48, i64 %call51)
  %i53 = load i64, ptr %i, align 4
  %add54 = add i64 %i53, 1
  store i64 %add54, ptr %i, align 4
  br label %while.cond38

while.end40:                                      ; preds = %while.cond38
  %aad_padded55 = load i64, ptr %aad_padded, align 4
  %ct_padded56 = load i64, ptr %ct_padded, align 4
  %add57 = add i64 %aad_padded55, %ct_padded56
  store i64 0, ptr %i, align 4
  br label %while.cond58

while.cond58:                                     ; preds = %while.body59, %while.end40
  %i61 = load i64, ptr %i, align 4
  %lt62 = icmp slt i64 %i61, 8
  %lt.i6463 = zext i1 %lt62 to i64
  %cond64 = trunc i64 %lt.i6463 to i1
  br i1 %cond64, label %while.body59, label %while.end60

while.body59:                                     ; preds = %while.cond58
  %i65 = load i64, ptr %i, align 4
  %mul66 = mul i64 %i65, 8
  %i67 = load i64, ptr %i, align 4
  %add68 = add i64 %add57, %i67
  %aad_len69 = load i64, ptr %aad_len, align 4
  %shr = ashr i64 %aad_len69, %mul66
  %and = and i64 %shr, 255
  %call70 = call i64 @_aead_w_set(i64 %call, i64 %add68, i64 %and)
  %add71 = add i64 %add57, 8
  %i72 = load i64, ptr %i, align 4
  %add73 = add i64 %add71, %i72
  %ct_len74 = load i64, ptr %ct_len, align 4
  %shr75 = ashr i64 %ct_len74, %mul66
  %and76 = and i64 %shr75, 255
  %call77 = call i64 @_aead_w_set(i64 %call, i64 %add73, i64 %and76)
  %i78 = load i64, ptr %i, align 4
  %add79 = add i64 %i78, 1
  store i64 %add79, ptr %i, align 4
  br label %while.cond58

while.end60:                                      ; preds = %while.cond58
  ret i64 %call
}

define internal i64 @_aead_compute_mac_len(i64 %0, i64 %1) {
entry:
  %aad_len = alloca i64, align 8
  store i64 %0, ptr %aad_len, align 4
  %ct_len = alloca i64, align 8
  store i64 %1, ptr %ct_len, align 4
  %aad_padded = alloca i64, align 8
  %aad_len1 = load i64, ptr %aad_len, align 4
  store i64 %aad_len1, ptr %aad_padded, align 4
  %aad_len2 = load i64, ptr %aad_len, align 4
  %aad_len3 = load i64, ptr %aad_len, align 4
  %div = sdiv i64 %aad_len3, 16
  %mul = mul i64 %div, 16
  %sub = sub i64 %aad_len2, %mul
  %ne = icmp ne i64 %sub, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %aad_len4 = load i64, ptr %aad_len, align 4
  %div5 = sdiv i64 %aad_len4, 16
  %add = add i64 %div5, 1
  %mul6 = mul i64 %add, 16
  store i64 %mul6, ptr %aad_padded, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %mul6, %then ], [ 0, %else ]
  %ct_padded = alloca i64, align 8
  %ct_len7 = load i64, ptr %ct_len, align 4
  store i64 %ct_len7, ptr %ct_padded, align 4
  %ct_len8 = load i64, ptr %ct_len, align 4
  %ct_len9 = load i64, ptr %ct_len, align 4
  %div10 = sdiv i64 %ct_len9, 16
  %mul11 = mul i64 %div10, 16
  %sub12 = sub i64 %ct_len8, %mul11
  %ne13 = icmp ne i64 %sub12, 0
  %ne.i6414 = zext i1 %ne13 to i64
  %cond15 = trunc i64 %ne.i6414 to i1
  br i1 %cond15, label %then16, label %else17

then16:                                           ; preds = %merge
  %ct_len19 = load i64, ptr %ct_len, align 4
  %div20 = sdiv i64 %ct_len19, 16
  %add21 = add i64 %div20, 1
  %mul22 = mul i64 %add21, 16
  store i64 %mul22, ptr %ct_padded, align 4
  br label %merge18

else17:                                           ; preds = %merge
  br label %merge18

merge18:                                          ; preds = %else17, %then16
  %ifval23 = phi i64 [ %mul22, %then16 ], [ 0, %else17 ]
  %aad_padded24 = load i64, ptr %aad_padded, align 4
  %ct_padded25 = load i64, ptr %ct_padded, align 4
  %add26 = add i64 %aad_padded24, %ct_padded25
  %add27 = add i64 %add26, 16
  ret i64 %add27
}

define internal i64 @_aead_ghash_mul(i64 %0, i64 %1, i64 %2) {
entry:
  %x = alloca i64, align 8
  store i64 %0, ptr %x, align 4
  %y = alloca i64, align 8
  store i64 %1, ptr %y, align 4
  %out = alloca i64, align 8
  store i64 %2, ptr %out, align 4
  %call = call i64 @calloc(i64 16, i64 8)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i1, 16
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 4
  %y3 = load i64, ptr %y, align 4
  %i4 = load i64, ptr %i, align 4
  %call5 = call i64 @_aead_w_get(i64 %y3, i64 %i4)
  %and = and i64 %call5, 255
  %call6 = call i64 @_aead_w_set(i64 %call, i64 %i2, i64 %and)
  %out7 = load i64, ptr %out, align 4
  %i8 = load i64, ptr %i, align 4
  %call9 = call i64 @_aead_w_set(i64 %out7, i64 %i8, i64 0)
  %i10 = load i64, ptr %i, align 4
  %add = add i64 %i10, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 4
  br label %while.cond11

while.cond11:                                     ; preds = %merge74, %while.end
  %i14 = load i64, ptr %i, align 4
  %lt15 = icmp slt i64 %i14, 128
  %lt.i6416 = zext i1 %lt15 to i64
  %cond17 = trunc i64 %lt.i6416 to i1
  br i1 %cond17, label %while.body12, label %while.end13

while.body12:                                     ; preds = %while.cond11
  %i18 = load i64, ptr %i, align 4
  %div = sdiv i64 %i18, 8
  %i19 = load i64, ptr %i, align 4
  %i20 = load i64, ptr %i, align 4
  %div21 = sdiv i64 %i20, 8
  %mul = mul i64 %div21, 8
  %sub = sub i64 %i19, %mul
  %sub22 = sub i64 7, %sub
  %x23 = load i64, ptr %x, align 4
  %call24 = call i64 @_aead_w_get(i64 %x23, i64 %div)
  %call25 = call i64 @__vela_crypto_lshr(i64 %call24, i64 %sub22)
  %and26 = and i64 %call25, 1
  %eq = icmp eq i64 %and26, 1
  %eq.i64 = zext i1 %eq to i64
  %cond27 = trunc i64 %eq.i64 to i1
  br i1 %cond27, label %then, label %else

while.end13:                                      ; preds = %while.cond11
  %call82 = call i64 @free(i64 %call)
  ret i64 0

then:                                             ; preds = %while.body12
  %j = alloca i64, align 8
  store i64 0, ptr %j, align 4
  br label %while.cond28

else:                                             ; preds = %while.body12
  br label %merge

merge:                                            ; preds = %else, %while.end30
  %ifval = phi i64 [ 0, %while.end30 ], [ 0, %else ]
  %call46 = call i64 @_aead_w_get(i64 %call, i64 15)
  %and47 = and i64 %call46, 1
  %k = alloca i64, align 8
  store i64 15, ptr %k, align 4
  br label %while.cond48

while.cond28:                                     ; preds = %while.body29, %then
  %j31 = load i64, ptr %j, align 4
  %lt32 = icmp slt i64 %j31, 16
  %lt.i6433 = zext i1 %lt32 to i64
  %cond34 = trunc i64 %lt.i6433 to i1
  br i1 %cond34, label %while.body29, label %while.end30

while.body29:                                     ; preds = %while.cond28
  %out35 = load i64, ptr %out, align 4
  %j36 = load i64, ptr %j, align 4
  %out37 = load i64, ptr %out, align 4
  %j38 = load i64, ptr %j, align 4
  %call39 = call i64 @_aead_w_get(i64 %out37, i64 %j38)
  %j40 = load i64, ptr %j, align 4
  %call41 = call i64 @_aead_w_get(i64 %call, i64 %j40)
  %xor = xor i64 %call39, %call41
  %and42 = and i64 %xor, 255
  %call43 = call i64 @_aead_w_set(i64 %out35, i64 %j36, i64 %and42)
  %j44 = load i64, ptr %j, align 4
  %add45 = add i64 %j44, 1
  store i64 %add45, ptr %j, align 4
  br label %while.cond28

while.end30:                                      ; preds = %while.cond28
  br label %merge

while.cond48:                                     ; preds = %while.body49, %merge
  %k51 = load i64, ptr %k, align 4
  %gt = icmp sgt i64 %k51, 0
  %gt.i64 = zext i1 %gt to i64
  %cond52 = trunc i64 %gt.i64 to i1
  br i1 %cond52, label %while.body49, label %while.end50

while.body49:                                     ; preds = %while.cond48
  %k53 = load i64, ptr %k, align 4
  %k54 = load i64, ptr %k, align 4
  %call55 = call i64 @_aead_w_get(i64 %call, i64 %k54)
  %call56 = call i64 @__vela_crypto_lshr(i64 %call55, i64 1)
  %k57 = load i64, ptr %k, align 4
  %sub58 = sub i64 %k57, 1
  %call59 = call i64 @_aead_w_get(i64 %call, i64 %sub58)
  %and60 = and i64 %call59, 1
  %shl = shl i64 %and60, 7
  %or = or i64 %call56, %shl
  %and61 = and i64 %or, 255
  %call62 = call i64 @_aead_w_set(i64 %call, i64 %k53, i64 %and61)
  %k63 = load i64, ptr %k, align 4
  %sub64 = sub i64 %k63, 1
  store i64 %sub64, ptr %k, align 4
  br label %while.cond48

while.end50:                                      ; preds = %while.cond48
  %call65 = call i64 @_aead_w_get(i64 %call, i64 0)
  %call66 = call i64 @__vela_crypto_lshr(i64 %call65, i64 1)
  %and67 = and i64 %call66, 255
  %call68 = call i64 @_aead_w_set(i64 %call, i64 0, i64 %and67)
  %eq69 = icmp eq i64 %and47, 1
  %eq.i6470 = zext i1 %eq69 to i64
  %cond71 = trunc i64 %eq.i6470 to i1
  br i1 %cond71, label %then72, label %else73

then72:                                           ; preds = %while.end50
  %call75 = call i64 @_aead_w_get(i64 %call, i64 0)
  %xor76 = xor i64 %call75, 225
  %and77 = and i64 %xor76, 255
  %call78 = call i64 @_aead_w_set(i64 %call, i64 0, i64 %and77)
  br label %merge74

else73:                                           ; preds = %while.end50
  br label %merge74

merge74:                                          ; preds = %else73, %then72
  %ifval79 = phi i64 [ %call78, %then72 ], [ 0, %else73 ]
  %i80 = load i64, ptr %i, align 4
  %add81 = add i64 %i80, 1
  store i64 %add81, ptr %i, align 4
  br label %while.cond11
}

define internal i64 @_aead_ghash(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) {
entry:
  %h = alloca i64, align 8
  store i64 %0, ptr %h, align 4
  %aad = alloca i64, align 8
  store i64 %1, ptr %aad, align 4
  %aad_len = alloca i64, align 8
  store i64 %2, ptr %aad_len, align 4
  %ct = alloca i64, align 8
  store i64 %3, ptr %ct, align 4
  %ct_len = alloca i64, align 8
  store i64 %4, ptr %ct_len, align 4
  %out = alloca i64, align 8
  store i64 %5, ptr %out, align 4
  %call = call i64 @calloc(i64 16, i64 8)
  %call1 = call i64 @calloc(i64 16, i64 8)
  %call2 = call i64 @calloc(i64 16, i64 8)
  %offset = alloca i64, align 8
  store i64 0, ptr %offset, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.end58, %entry
  %offset3 = load i64, ptr %offset, align 4
  %aad_len4 = load i64, ptr %aad_len, align 4
  %lt = icmp slt i64 %offset3, %aad_len4
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %j = alloca i64, align 8
  store i64 0, ptr %j, align 4
  br label %while.cond5

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %offset, align 4
  br label %while.cond71

while.cond5:                                      ; preds = %merge32, %while.body
  %j8 = load i64, ptr %j, align 4
  %lt9 = icmp slt i64 %j8, 16
  %lt.i6410 = zext i1 %lt9 to i64
  %cond11 = trunc i64 %lt.i6410 to i1
  br i1 %cond11, label %while.body6, label %while.end7

while.body6:                                      ; preds = %while.cond5
  %offset12 = load i64, ptr %offset, align 4
  %j13 = load i64, ptr %j, align 4
  %add = add i64 %offset12, %j13
  %aad_len14 = load i64, ptr %aad_len, align 4
  %lt15 = icmp slt i64 %add, %aad_len14
  %lt.i6416 = zext i1 %lt15 to i64
  %cond17 = trunc i64 %lt.i6416 to i1
  br i1 %cond17, label %then, label %else

while.end7:                                       ; preds = %while.cond5
  store i64 0, ptr %j, align 4
  br label %while.cond38

then:                                             ; preds = %while.body6
  %j18 = load i64, ptr %j, align 4
  %aad19 = load i64, ptr %aad, align 4
  %offset20 = load i64, ptr %offset, align 4
  %j21 = load i64, ptr %j, align 4
  %add22 = add i64 %offset20, %j21
  %call23 = call i64 @_aead_w_get(i64 %aad19, i64 %add22)
  %and = and i64 %call23, 255
  %call24 = call i64 @_aead_w_set(i64 %call2, i64 %j18, i64 %and)
  br label %merge

else:                                             ; preds = %while.body6
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call24, %then ], [ 0, %else ]
  %offset25 = load i64, ptr %offset, align 4
  %j26 = load i64, ptr %j, align 4
  %add27 = add i64 %offset25, %j26
  %aad_len28 = load i64, ptr %aad_len, align 4
  %ge = icmp sge i64 %add27, %aad_len28
  %ge.i64 = zext i1 %ge to i64
  %cond29 = trunc i64 %ge.i64 to i1
  br i1 %cond29, label %then30, label %else31

then30:                                           ; preds = %merge
  %j33 = load i64, ptr %j, align 4
  %call34 = call i64 @_aead_w_set(i64 %call2, i64 %j33, i64 0)
  br label %merge32

else31:                                           ; preds = %merge
  br label %merge32

merge32:                                          ; preds = %else31, %then30
  %ifval35 = phi i64 [ %call34, %then30 ], [ 0, %else31 ]
  %j36 = load i64, ptr %j, align 4
  %add37 = add i64 %j36, 1
  store i64 %add37, ptr %j, align 4
  br label %while.cond5

while.cond38:                                     ; preds = %while.body39, %while.end7
  %j41 = load i64, ptr %j, align 4
  %lt42 = icmp slt i64 %j41, 16
  %lt.i6443 = zext i1 %lt42 to i64
  %cond44 = trunc i64 %lt.i6443 to i1
  br i1 %cond44, label %while.body39, label %while.end40

while.body39:                                     ; preds = %while.cond38
  %j45 = load i64, ptr %j, align 4
  %j46 = load i64, ptr %j, align 4
  %call47 = call i64 @_aead_w_get(i64 %call, i64 %j46)
  %j48 = load i64, ptr %j, align 4
  %call49 = call i64 @_aead_w_get(i64 %call2, i64 %j48)
  %xor = xor i64 %call47, %call49
  %and50 = and i64 %xor, 255
  %call51 = call i64 @_aead_w_set(i64 %call, i64 %j45, i64 %and50)
  %j52 = load i64, ptr %j, align 4
  %add53 = add i64 %j52, 1
  store i64 %add53, ptr %j, align 4
  br label %while.cond38

while.end40:                                      ; preds = %while.cond38
  %h54 = load i64, ptr %h, align 4
  %call55 = call i64 @_aead_ghash_mul(i64 %call, i64 %h54, i64 %call1)
  store i64 0, ptr %j, align 4
  br label %while.cond56

while.cond56:                                     ; preds = %while.body57, %while.end40
  %j59 = load i64, ptr %j, align 4
  %lt60 = icmp slt i64 %j59, 16
  %lt.i6461 = zext i1 %lt60 to i64
  %cond62 = trunc i64 %lt.i6461 to i1
  br i1 %cond62, label %while.body57, label %while.end58

while.body57:                                     ; preds = %while.cond56
  %j63 = load i64, ptr %j, align 4
  %j64 = load i64, ptr %j, align 4
  %call65 = call i64 @_aead_w_get(i64 %call1, i64 %j64)
  %call66 = call i64 @_aead_w_set(i64 %call, i64 %j63, i64 %call65)
  %j67 = load i64, ptr %j, align 4
  %add68 = add i64 %j67, 1
  store i64 %add68, ptr %j, align 4
  br label %while.cond56

while.end58:                                      ; preds = %while.cond56
  %offset69 = load i64, ptr %offset, align 4
  %add70 = add i64 %offset69, 16
  store i64 %add70, ptr %offset, align 4
  br label %while.cond

while.cond71:                                     ; preds = %while.end142, %while.end
  %offset74 = load i64, ptr %offset, align 4
  %ct_len75 = load i64, ptr %ct_len, align 4
  %lt76 = icmp slt i64 %offset74, %ct_len75
  %lt.i6477 = zext i1 %lt76 to i64
  %cond78 = trunc i64 %lt.i6477 to i1
  br i1 %cond78, label %while.body72, label %while.end73

while.body72:                                     ; preds = %while.cond71
  %j79 = alloca i64, align 8
  store i64 0, ptr %j79, align 4
  br label %while.cond80

while.end73:                                      ; preds = %while.cond71
  %j155 = alloca i64, align 8
  store i64 0, ptr %j155, align 4
  br label %while.cond156

while.cond80:                                     ; preds = %merge115, %while.body72
  %j83 = load i64, ptr %j79, align 4
  %lt84 = icmp slt i64 %j83, 16
  %lt.i6485 = zext i1 %lt84 to i64
  %cond86 = trunc i64 %lt.i6485 to i1
  br i1 %cond86, label %while.body81, label %while.end82

while.body81:                                     ; preds = %while.cond80
  %offset87 = load i64, ptr %offset, align 4
  %j88 = load i64, ptr %j79, align 4
  %add89 = add i64 %offset87, %j88
  %ct_len90 = load i64, ptr %ct_len, align 4
  %lt91 = icmp slt i64 %add89, %ct_len90
  %lt.i6492 = zext i1 %lt91 to i64
  %cond93 = trunc i64 %lt.i6492 to i1
  br i1 %cond93, label %then94, label %else95

while.end82:                                      ; preds = %while.cond80
  store i64 0, ptr %j79, align 4
  br label %while.cond121

then94:                                           ; preds = %while.body81
  %j97 = load i64, ptr %j79, align 4
  %ct98 = load i64, ptr %ct, align 4
  %offset99 = load i64, ptr %offset, align 4
  %j100 = load i64, ptr %j79, align 4
  %add101 = add i64 %offset99, %j100
  %call102 = call i64 @_aead_w_get(i64 %ct98, i64 %add101)
  %and103 = and i64 %call102, 255
  %call104 = call i64 @_aead_w_set(i64 %call2, i64 %j97, i64 %and103)
  br label %merge96

else95:                                           ; preds = %while.body81
  br label %merge96

merge96:                                          ; preds = %else95, %then94
  %ifval105 = phi i64 [ %call104, %then94 ], [ 0, %else95 ]
  %offset106 = load i64, ptr %offset, align 4
  %j107 = load i64, ptr %j79, align 4
  %add108 = add i64 %offset106, %j107
  %ct_len109 = load i64, ptr %ct_len, align 4
  %ge110 = icmp sge i64 %add108, %ct_len109
  %ge.i64111 = zext i1 %ge110 to i64
  %cond112 = trunc i64 %ge.i64111 to i1
  br i1 %cond112, label %then113, label %else114

then113:                                          ; preds = %merge96
  %j116 = load i64, ptr %j79, align 4
  %call117 = call i64 @_aead_w_set(i64 %call2, i64 %j116, i64 0)
  br label %merge115

else114:                                          ; preds = %merge96
  br label %merge115

merge115:                                         ; preds = %else114, %then113
  %ifval118 = phi i64 [ %call117, %then113 ], [ 0, %else114 ]
  %j119 = load i64, ptr %j79, align 4
  %add120 = add i64 %j119, 1
  store i64 %add120, ptr %j79, align 4
  br label %while.cond80

while.cond121:                                    ; preds = %while.body122, %while.end82
  %j124 = load i64, ptr %j79, align 4
  %lt125 = icmp slt i64 %j124, 16
  %lt.i64126 = zext i1 %lt125 to i64
  %cond127 = trunc i64 %lt.i64126 to i1
  br i1 %cond127, label %while.body122, label %while.end123

while.body122:                                    ; preds = %while.cond121
  %j128 = load i64, ptr %j79, align 4
  %j129 = load i64, ptr %j79, align 4
  %call130 = call i64 @_aead_w_get(i64 %call, i64 %j129)
  %j131 = load i64, ptr %j79, align 4
  %call132 = call i64 @_aead_w_get(i64 %call2, i64 %j131)
  %xor133 = xor i64 %call130, %call132
  %and134 = and i64 %xor133, 255
  %call135 = call i64 @_aead_w_set(i64 %call, i64 %j128, i64 %and134)
  %j136 = load i64, ptr %j79, align 4
  %add137 = add i64 %j136, 1
  store i64 %add137, ptr %j79, align 4
  br label %while.cond121

while.end123:                                     ; preds = %while.cond121
  %h138 = load i64, ptr %h, align 4
  %call139 = call i64 @_aead_ghash_mul(i64 %call, i64 %h138, i64 %call1)
  store i64 0, ptr %j79, align 4
  br label %while.cond140

while.cond140:                                    ; preds = %while.body141, %while.end123
  %j143 = load i64, ptr %j79, align 4
  %lt144 = icmp slt i64 %j143, 16
  %lt.i64145 = zext i1 %lt144 to i64
  %cond146 = trunc i64 %lt.i64145 to i1
  br i1 %cond146, label %while.body141, label %while.end142

while.body141:                                    ; preds = %while.cond140
  %j147 = load i64, ptr %j79, align 4
  %j148 = load i64, ptr %j79, align 4
  %call149 = call i64 @_aead_w_get(i64 %call1, i64 %j148)
  %call150 = call i64 @_aead_w_set(i64 %call, i64 %j147, i64 %call149)
  %j151 = load i64, ptr %j79, align 4
  %add152 = add i64 %j151, 1
  store i64 %add152, ptr %j79, align 4
  br label %while.cond140

while.end142:                                     ; preds = %while.cond140
  %offset153 = load i64, ptr %offset, align 4
  %add154 = add i64 %offset153, 16
  store i64 %add154, ptr %offset, align 4
  br label %while.cond71

while.cond156:                                    ; preds = %while.body157, %while.end73
  %j159 = load i64, ptr %j155, align 4
  %lt160 = icmp slt i64 %j159, 16
  %lt.i64161 = zext i1 %lt160 to i64
  %cond162 = trunc i64 %lt.i64161 to i1
  br i1 %cond162, label %while.body157, label %while.end158

while.body157:                                    ; preds = %while.cond156
  %j163 = load i64, ptr %j155, align 4
  %call164 = call i64 @_aead_w_set(i64 %call2, i64 %j163, i64 0)
  %j165 = load i64, ptr %j155, align 4
  %add166 = add i64 %j165, 1
  store i64 %add166, ptr %j155, align 4
  br label %while.cond156

while.end158:                                     ; preds = %while.cond156
  %aad_len167 = load i64, ptr %aad_len, align 4
  %mul = mul i64 %aad_len167, 8
  %ct_len168 = load i64, ptr %ct_len, align 4
  %mul169 = mul i64 %ct_len168, 8
  %and170 = and i64 %mul, 255
  %call171 = call i64 @_aead_w_set(i64 %call2, i64 3, i64 %and170)
  %call172 = call i64 @__vela_crypto_lshr(i64 %mul, i64 8)
  %and173 = and i64 %call172, 255
  %call174 = call i64 @_aead_w_set(i64 %call2, i64 2, i64 %and173)
  %call175 = call i64 @__vela_crypto_lshr(i64 %mul, i64 16)
  %and176 = and i64 %call175, 255
  %call177 = call i64 @_aead_w_set(i64 %call2, i64 1, i64 %and176)
  %call178 = call i64 @__vela_crypto_lshr(i64 %mul, i64 24)
  %and179 = and i64 %call178, 255
  %call180 = call i64 @_aead_w_set(i64 %call2, i64 0, i64 %and179)
  %and181 = and i64 %mul169, 255
  %call182 = call i64 @_aead_w_set(i64 %call2, i64 11, i64 %and181)
  %call183 = call i64 @__vela_crypto_lshr(i64 %mul169, i64 8)
  %and184 = and i64 %call183, 255
  %call185 = call i64 @_aead_w_set(i64 %call2, i64 10, i64 %and184)
  %call186 = call i64 @__vela_crypto_lshr(i64 %mul169, i64 16)
  %and187 = and i64 %call186, 255
  %call188 = call i64 @_aead_w_set(i64 %call2, i64 9, i64 %and187)
  %call189 = call i64 @__vela_crypto_lshr(i64 %mul169, i64 24)
  %and190 = and i64 %call189, 255
  %call191 = call i64 @_aead_w_set(i64 %call2, i64 8, i64 %and190)
  store i64 0, ptr %j155, align 4
  br label %while.cond192

while.cond192:                                    ; preds = %while.body193, %while.end158
  %j195 = load i64, ptr %j155, align 4
  %lt196 = icmp slt i64 %j195, 16
  %lt.i64197 = zext i1 %lt196 to i64
  %cond198 = trunc i64 %lt.i64197 to i1
  br i1 %cond198, label %while.body193, label %while.end194

while.body193:                                    ; preds = %while.cond192
  %j199 = load i64, ptr %j155, align 4
  %j200 = load i64, ptr %j155, align 4
  %call201 = call i64 @_aead_w_get(i64 %call, i64 %j200)
  %j202 = load i64, ptr %j155, align 4
  %call203 = call i64 @_aead_w_get(i64 %call2, i64 %j202)
  %xor204 = xor i64 %call201, %call203
  %and205 = and i64 %xor204, 255
  %call206 = call i64 @_aead_w_set(i64 %call, i64 %j199, i64 %and205)
  %j207 = load i64, ptr %j155, align 4
  %add208 = add i64 %j207, 1
  store i64 %add208, ptr %j155, align 4
  br label %while.cond192

while.end194:                                     ; preds = %while.cond192
  %h209 = load i64, ptr %h, align 4
  %call210 = call i64 @_aead_ghash_mul(i64 %call, i64 %h209, i64 %call1)
  store i64 0, ptr %j155, align 4
  br label %while.cond211

while.cond211:                                    ; preds = %while.body212, %while.end194
  %j214 = load i64, ptr %j155, align 4
  %lt215 = icmp slt i64 %j214, 16
  %lt.i64216 = zext i1 %lt215 to i64
  %cond217 = trunc i64 %lt.i64216 to i1
  br i1 %cond217, label %while.body212, label %while.end213

while.body212:                                    ; preds = %while.cond211
  %out218 = load i64, ptr %out, align 4
  %j219 = load i64, ptr %j155, align 4
  %j220 = load i64, ptr %j155, align 4
  %call221 = call i64 @_aead_w_get(i64 %call1, i64 %j220)
  %call222 = call i64 @_aead_w_set(i64 %out218, i64 %j219, i64 %call221)
  %j223 = load i64, ptr %j155, align 4
  %add224 = add i64 %j223, 1
  store i64 %add224, ptr %j155, align 4
  br label %while.cond211

while.end213:                                     ; preds = %while.cond211
  %call225 = call i64 @free(i64 %call)
  %call226 = call i64 @free(i64 %call1)
  %call227 = call i64 @free(i64 %call2)
  ret i64 0
}

define internal i64 @_aead_aes_ctr_inc(i64 %0) {
entry:
  %ctr = alloca i64, align 8
  store i64 %0, ptr %ctr, align 4
  %i = alloca i64, align 8
  store i64 15, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 4
  %ge = icmp sge i64 %i1, 12
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %ctr2 = load i64, ptr %ctr, align 4
  %i3 = load i64, ptr %i, align 4
  %call = call i64 @_aead_w_get(i64 %ctr2, i64 %i3)
  %add = add i64 %call, 1
  %and = and i64 %add, 255
  %ctr4 = load i64, ptr %ctr, align 4
  %i5 = load i64, ptr %i, align 4
  %call6 = call i64 @_aead_w_set(i64 %ctr4, i64 %i5, i64 %and)
  %ne = icmp ne i64 %and, 0
  %ne.i64 = zext i1 %ne to i64
  %cond7 = trunc i64 %ne.i64 to i1
  br i1 %cond7, label %then, label %else

while.end:                                        ; preds = %while.cond
  ret i64 0

then:                                             ; preds = %while.body
  ret i64 0

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 4
  %sub = sub i64 %i8, 1
  store i64 %sub, ptr %i, align 4
  br label %while.cond
}

define i64 @crypto_chacha20_poly1305_encrypt(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7) {
entry:
  %key = alloca i64, align 8
  store i64 %0, ptr %key, align 4
  %nonce = alloca i64, align 8
  store i64 %1, ptr %nonce, align 4
  %aad = alloca i64, align 8
  store i64 %2, ptr %aad, align 4
  %aad_len = alloca i64, align 8
  store i64 %3, ptr %aad_len, align 4
  %pt = alloca i64, align 8
  store i64 %4, ptr %pt, align 4
  %pt_len = alloca i64, align 8
  store i64 %5, ptr %pt_len, align 4
  %ct = alloca i64, align 8
  store i64 %6, ptr %ct, align 4
  %tag = alloca i64, align 8
  store i64 %7, ptr %tag, align 4
  %call = call i64 @calloc(i64 64, i64 8)
  %key1 = load i64, ptr %key, align 4
  %nonce2 = load i64, ptr %nonce, align 4
  %call3 = call i64 @crypto_chacha20_block(i64 %key1, i64 0, i64 %nonce2, i64 %call)
  %call4 = call i64 @calloc(i64 32, i64 8)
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
  %i7 = load i64, ptr %i, align 4
  %call8 = call i64 @_aead_w_get(i64 %call, i64 %i7)
  %call9 = call i64 @_aead_w_set(i64 %call4, i64 %i6, i64 %call8)
  %i10 = load i64, ptr %i, align 4
  %add = add i64 %i10, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %call11 = call i64 @free(i64 %call)
  %key12 = load i64, ptr %key, align 4
  %nonce13 = load i64, ptr %nonce, align 4
  %pt14 = load i64, ptr %pt, align 4
  %ct15 = load i64, ptr %ct, align 4
  %pt_len16 = load i64, ptr %pt_len, align 4
  %call17 = call i64 @_aead_chacha20_xor(i64 %key12, i64 %nonce13, i64 1, i64 %pt14, i64 %ct15, i64 %pt_len16)
  %aad18 = load i64, ptr %aad, align 4
  %aad_len19 = load i64, ptr %aad_len, align 4
  %ct20 = load i64, ptr %ct, align 4
  %pt_len21 = load i64, ptr %pt_len, align 4
  %call22 = call i64 @_aead_build_mac_data(i64 %aad18, i64 %aad_len19, i64 %ct20, i64 %pt_len21)
  %aad_len23 = load i64, ptr %aad_len, align 4
  %pt_len24 = load i64, ptr %pt_len, align 4
  %call25 = call i64 @_aead_compute_mac_len(i64 %aad_len23, i64 %pt_len24)
  %tag26 = load i64, ptr %tag, align 4
  %call27 = call i64 @crypto_poly1305_mac(i64 %call4, i64 %call22, i64 %call25, i64 %tag26)
  %call28 = call i64 @free(i64 %call4)
  %call29 = call i64 @free(i64 %call22)
  ret i64 0
}

define i64 @crypto_chacha20_poly1305_decrypt(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7) {
entry:
  %key = alloca i64, align 8
  store i64 %0, ptr %key, align 4
  %nonce = alloca i64, align 8
  store i64 %1, ptr %nonce, align 4
  %aad = alloca i64, align 8
  store i64 %2, ptr %aad, align 4
  %aad_len = alloca i64, align 8
  store i64 %3, ptr %aad_len, align 4
  %ct = alloca i64, align 8
  store i64 %4, ptr %ct, align 4
  %ct_len = alloca i64, align 8
  store i64 %5, ptr %ct_len, align 4
  %tag = alloca i64, align 8
  store i64 %6, ptr %tag, align 4
  %pt = alloca i64, align 8
  store i64 %7, ptr %pt, align 4
  %call = call i64 @calloc(i64 64, i64 8)
  %key1 = load i64, ptr %key, align 4
  %nonce2 = load i64, ptr %nonce, align 4
  %call3 = call i64 @crypto_chacha20_block(i64 %key1, i64 0, i64 %nonce2, i64 %call)
  %call4 = call i64 @calloc(i64 32, i64 8)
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
  %i7 = load i64, ptr %i, align 4
  %call8 = call i64 @_aead_w_get(i64 %call, i64 %i7)
  %call9 = call i64 @_aead_w_set(i64 %call4, i64 %i6, i64 %call8)
  %i10 = load i64, ptr %i, align 4
  %add = add i64 %i10, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %call11 = call i64 @free(i64 %call)
  %aad12 = load i64, ptr %aad, align 4
  %aad_len13 = load i64, ptr %aad_len, align 4
  %ct14 = load i64, ptr %ct, align 4
  %ct_len15 = load i64, ptr %ct_len, align 4
  %call16 = call i64 @_aead_build_mac_data(i64 %aad12, i64 %aad_len13, i64 %ct14, i64 %ct_len15)
  %aad_len17 = load i64, ptr %aad_len, align 4
  %ct_len18 = load i64, ptr %ct_len, align 4
  %call19 = call i64 @_aead_compute_mac_len(i64 %aad_len17, i64 %ct_len18)
  %call20 = call i64 @calloc(i64 16, i64 8)
  %call21 = call i64 @crypto_poly1305_mac(i64 %call4, i64 %call16, i64 %call19, i64 %call20)
  %call22 = call i64 @free(i64 %call4)
  %call23 = call i64 @free(i64 %call16)
  %tag24 = load i64, ptr %tag, align 4
  %call25 = call i64 @_aead_ct_bytes_eq(i64 %call20, i64 %tag24, i64 16)
  %call26 = call i64 @free(i64 %call20)
  %eq = icmp eq i64 %call25, 0
  %eq.i64 = zext i1 %eq to i64
  %cond27 = trunc i64 %eq.i64 to i1
  br i1 %cond27, label %then, label %else

then:                                             ; preds = %while.end
  store i64 0, ptr %i, align 4
  br label %while.cond28

else:                                             ; preds = %while.end
  br label %merge

merge:                                            ; preds = %else
  %key41 = load i64, ptr %key, align 4
  %nonce42 = load i64, ptr %nonce, align 4
  %ct43 = load i64, ptr %ct, align 4
  %pt44 = load i64, ptr %pt, align 4
  %ct_len45 = load i64, ptr %ct_len, align 4
  %call46 = call i64 @_aead_chacha20_xor(i64 %key41, i64 %nonce42, i64 1, i64 %ct43, i64 %pt44, i64 %ct_len45)
  ret i64 1

while.cond28:                                     ; preds = %while.body29, %then
  %i31 = load i64, ptr %i, align 4
  %ct_len32 = load i64, ptr %ct_len, align 4
  %lt33 = icmp slt i64 %i31, %ct_len32
  %lt.i6434 = zext i1 %lt33 to i64
  %cond35 = trunc i64 %lt.i6434 to i1
  br i1 %cond35, label %while.body29, label %while.end30

while.body29:                                     ; preds = %while.cond28
  %pt36 = load i64, ptr %pt, align 4
  %i37 = load i64, ptr %i, align 4
  %call38 = call i64 @_aead_w_set(i64 %pt36, i64 %i37, i64 0)
  %i39 = load i64, ptr %i, align 4
  %add40 = add i64 %i39, 1
  store i64 %add40, ptr %i, align 4
  br label %while.cond28

while.end30:                                      ; preds = %while.cond28
  ret i64 0
}

define i64 @crypto_aes_gcm_encrypt(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7) {
entry:
  %exp_key = alloca i64, align 8
  store i64 %0, ptr %exp_key, align 4
  %iv = alloca i64, align 8
  store i64 %1, ptr %iv, align 4
  %aad = alloca i64, align 8
  store i64 %2, ptr %aad, align 4
  %aad_len = alloca i64, align 8
  store i64 %3, ptr %aad_len, align 4
  %pt = alloca i64, align 8
  store i64 %4, ptr %pt, align 4
  %pt_len = alloca i64, align 8
  store i64 %5, ptr %pt_len, align 4
  %ct = alloca i64, align 8
  store i64 %6, ptr %ct, align 4
  %tag = alloca i64, align 8
  store i64 %7, ptr %tag, align 4
  %call = call i64 @calloc(i64 16, i64 8)
  %call1 = call i64 @calloc(i64 16, i64 8)
  %exp_key2 = load i64, ptr %exp_key, align 4
  %call3 = call i64 @crypto_aes128_encrypt_block(i64 %exp_key2, i64 %call, i64 %call1)
  %call4 = call i64 @calloc(i64 16, i64 8)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i5 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i5, 12
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i6 = load i64, ptr %i, align 4
  %iv7 = load i64, ptr %iv, align 4
  %i8 = load i64, ptr %i, align 4
  %call9 = call i64 @_aead_w_get(i64 %iv7, i64 %i8)
  %and = and i64 %call9, 255
  %call10 = call i64 @_aead_w_set(i64 %call4, i64 %i6, i64 %and)
  %i11 = load i64, ptr %i, align 4
  %add = add i64 %i11, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %call12 = call i64 @_aead_w_set(i64 %call4, i64 15, i64 1)
  %call13 = call i64 @calloc(i64 16, i64 8)
  store i64 0, ptr %i, align 4
  br label %while.cond14

while.cond14:                                     ; preds = %while.body15, %while.end
  %i17 = load i64, ptr %i, align 4
  %lt18 = icmp slt i64 %i17, 16
  %lt.i6419 = zext i1 %lt18 to i64
  %cond20 = trunc i64 %lt.i6419 to i1
  br i1 %cond20, label %while.body15, label %while.end16

while.body15:                                     ; preds = %while.cond14
  %i21 = load i64, ptr %i, align 4
  %i22 = load i64, ptr %i, align 4
  %call23 = call i64 @_aead_w_get(i64 %call4, i64 %i22)
  %call24 = call i64 @_aead_w_set(i64 %call13, i64 %i21, i64 %call23)
  %i25 = load i64, ptr %i, align 4
  %add26 = add i64 %i25, 1
  store i64 %add26, ptr %i, align 4
  br label %while.cond14

while.end16:                                      ; preds = %while.cond14
  %call27 = call i64 @_aead_aes_ctr_inc(i64 %call13)
  %call28 = call i64 @calloc(i64 16, i64 8)
  %offset = alloca i64, align 8
  store i64 0, ptr %offset, align 4
  br label %while.cond29

while.cond29:                                     ; preds = %while.end41, %while.end16
  %offset32 = load i64, ptr %offset, align 4
  %pt_len33 = load i64, ptr %pt_len, align 4
  %lt34 = icmp slt i64 %offset32, %pt_len33
  %lt.i6435 = zext i1 %lt34 to i64
  %cond36 = trunc i64 %lt.i6435 to i1
  br i1 %cond36, label %while.body30, label %while.end31

while.body30:                                     ; preds = %while.cond29
  %exp_key37 = load i64, ptr %exp_key, align 4
  %call38 = call i64 @crypto_aes128_encrypt_block(i64 %exp_key37, i64 %call13, i64 %call28)
  %j = alloca i64, align 8
  store i64 0, ptr %j, align 4
  br label %while.cond39

while.end31:                                      ; preds = %while.cond29
  %call71 = call i64 @calloc(i64 16, i64 8)
  %aad72 = load i64, ptr %aad, align 4
  %aad_len73 = load i64, ptr %aad_len, align 4
  %ct74 = load i64, ptr %ct, align 4
  %pt_len75 = load i64, ptr %pt_len, align 4
  %call76 = call i64 @_aead_ghash(i64 %call1, i64 %aad72, i64 %aad_len73, i64 %ct74, i64 %pt_len75, i64 %call71)
  %call77 = call i64 @calloc(i64 16, i64 8)
  %exp_key78 = load i64, ptr %exp_key, align 4
  %call79 = call i64 @crypto_aes128_encrypt_block(i64 %exp_key78, i64 %call4, i64 %call77)
  store i64 0, ptr %i, align 4
  br label %while.cond80

while.cond39:                                     ; preds = %merge, %while.body30
  %j42 = load i64, ptr %j, align 4
  %lt43 = icmp slt i64 %j42, 16
  %lt.i6444 = zext i1 %lt43 to i64
  %cond45 = trunc i64 %lt.i6444 to i1
  br i1 %cond45, label %while.body40, label %while.end41

while.body40:                                     ; preds = %while.cond39
  %offset46 = load i64, ptr %offset, align 4
  %j47 = load i64, ptr %j, align 4
  %add48 = add i64 %offset46, %j47
  %pt_len49 = load i64, ptr %pt_len, align 4
  %lt50 = icmp slt i64 %add48, %pt_len49
  %lt.i6451 = zext i1 %lt50 to i64
  %cond52 = trunc i64 %lt.i6451 to i1
  br i1 %cond52, label %then, label %else

while.end41:                                      ; preds = %while.cond39
  %call68 = call i64 @_aead_aes_ctr_inc(i64 %call13)
  %offset69 = load i64, ptr %offset, align 4
  %add70 = add i64 %offset69, 16
  store i64 %add70, ptr %offset, align 4
  br label %while.cond29

then:                                             ; preds = %while.body40
  %ct53 = load i64, ptr %ct, align 4
  %offset54 = load i64, ptr %offset, align 4
  %j55 = load i64, ptr %j, align 4
  %add56 = add i64 %offset54, %j55
  %pt57 = load i64, ptr %pt, align 4
  %offset58 = load i64, ptr %offset, align 4
  %j59 = load i64, ptr %j, align 4
  %add60 = add i64 %offset58, %j59
  %call61 = call i64 @_aead_w_get(i64 %pt57, i64 %add60)
  %j62 = load i64, ptr %j, align 4
  %call63 = call i64 @_aead_w_get(i64 %call28, i64 %j62)
  %xor = xor i64 %call61, %call63
  %and64 = and i64 %xor, 255
  %call65 = call i64 @_aead_w_set(i64 %ct53, i64 %add56, i64 %and64)
  br label %merge

else:                                             ; preds = %while.body40
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call65, %then ], [ 0, %else ]
  %j66 = load i64, ptr %j, align 4
  %add67 = add i64 %j66, 1
  store i64 %add67, ptr %j, align 4
  br label %while.cond39

while.cond80:                                     ; preds = %while.body81, %while.end31
  %i83 = load i64, ptr %i, align 4
  %lt84 = icmp slt i64 %i83, 16
  %lt.i6485 = zext i1 %lt84 to i64
  %cond86 = trunc i64 %lt.i6485 to i1
  br i1 %cond86, label %while.body81, label %while.end82

while.body81:                                     ; preds = %while.cond80
  %tag87 = load i64, ptr %tag, align 4
  %i88 = load i64, ptr %i, align 4
  %i89 = load i64, ptr %i, align 4
  %call90 = call i64 @_aead_w_get(i64 %call71, i64 %i89)
  %i91 = load i64, ptr %i, align 4
  %call92 = call i64 @_aead_w_get(i64 %call77, i64 %i91)
  %xor93 = xor i64 %call90, %call92
  %and94 = and i64 %xor93, 255
  %call95 = call i64 @_aead_w_set(i64 %tag87, i64 %i88, i64 %and94)
  %i96 = load i64, ptr %i, align 4
  %add97 = add i64 %i96, 1
  store i64 %add97, ptr %i, align 4
  br label %while.cond80

while.end82:                                      ; preds = %while.cond80
  %call98 = call i64 @free(i64 %call)
  %call99 = call i64 @free(i64 %call1)
  %call100 = call i64 @free(i64 %call4)
  %call101 = call i64 @free(i64 %call13)
  %call102 = call i64 @free(i64 %call28)
  %call103 = call i64 @free(i64 %call71)
  %call104 = call i64 @free(i64 %call77)
  ret i64 0
}

define i64 @crypto_aes_gcm_decrypt(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7) {
entry:
  %exp_key = alloca i64, align 8
  store i64 %0, ptr %exp_key, align 4
  %iv = alloca i64, align 8
  store i64 %1, ptr %iv, align 4
  %aad = alloca i64, align 8
  store i64 %2, ptr %aad, align 4
  %aad_len = alloca i64, align 8
  store i64 %3, ptr %aad_len, align 4
  %ct = alloca i64, align 8
  store i64 %4, ptr %ct, align 4
  %ct_len = alloca i64, align 8
  store i64 %5, ptr %ct_len, align 4
  %tag = alloca i64, align 8
  store i64 %6, ptr %tag, align 4
  %pt = alloca i64, align 8
  store i64 %7, ptr %pt, align 4
  %call = call i64 @calloc(i64 16, i64 8)
  %call1 = call i64 @calloc(i64 16, i64 8)
  %exp_key2 = load i64, ptr %exp_key, align 4
  %call3 = call i64 @crypto_aes128_encrypt_block(i64 %exp_key2, i64 %call, i64 %call1)
  %call4 = call i64 @calloc(i64 16, i64 8)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i5 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i5, 12
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i6 = load i64, ptr %i, align 4
  %iv7 = load i64, ptr %iv, align 4
  %i8 = load i64, ptr %i, align 4
  %call9 = call i64 @_aead_w_get(i64 %iv7, i64 %i8)
  %and = and i64 %call9, 255
  %call10 = call i64 @_aead_w_set(i64 %call4, i64 %i6, i64 %and)
  %i11 = load i64, ptr %i, align 4
  %add = add i64 %i11, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %call12 = call i64 @_aead_w_set(i64 %call4, i64 15, i64 1)
  %call13 = call i64 @calloc(i64 16, i64 8)
  %aad14 = load i64, ptr %aad, align 4
  %aad_len15 = load i64, ptr %aad_len, align 4
  %ct16 = load i64, ptr %ct, align 4
  %ct_len17 = load i64, ptr %ct_len, align 4
  %call18 = call i64 @_aead_ghash(i64 %call1, i64 %aad14, i64 %aad_len15, i64 %ct16, i64 %ct_len17, i64 %call13)
  %call19 = call i64 @calloc(i64 16, i64 8)
  %exp_key20 = load i64, ptr %exp_key, align 4
  %call21 = call i64 @crypto_aes128_encrypt_block(i64 %exp_key20, i64 %call4, i64 %call19)
  %call22 = call i64 @calloc(i64 16, i64 8)
  store i64 0, ptr %i, align 4
  br label %while.cond23

while.cond23:                                     ; preds = %while.body24, %while.end
  %i26 = load i64, ptr %i, align 4
  %lt27 = icmp slt i64 %i26, 16
  %lt.i6428 = zext i1 %lt27 to i64
  %cond29 = trunc i64 %lt.i6428 to i1
  br i1 %cond29, label %while.body24, label %while.end25

while.body24:                                     ; preds = %while.cond23
  %i30 = load i64, ptr %i, align 4
  %i31 = load i64, ptr %i, align 4
  %call32 = call i64 @_aead_w_get(i64 %call13, i64 %i31)
  %i33 = load i64, ptr %i, align 4
  %call34 = call i64 @_aead_w_get(i64 %call19, i64 %i33)
  %xor = xor i64 %call32, %call34
  %and35 = and i64 %xor, 255
  %call36 = call i64 @_aead_w_set(i64 %call22, i64 %i30, i64 %and35)
  %i37 = load i64, ptr %i, align 4
  %add38 = add i64 %i37, 1
  store i64 %add38, ptr %i, align 4
  br label %while.cond23

while.end25:                                      ; preds = %while.cond23
  %tag39 = load i64, ptr %tag, align 4
  %call40 = call i64 @_aead_ct_bytes_eq(i64 %call22, i64 %tag39, i64 16)
  %call41 = call i64 @free(i64 %call)
  %call42 = call i64 @free(i64 %call1)
  %call43 = call i64 @free(i64 %call4)
  %call44 = call i64 @free(i64 %call13)
  %call45 = call i64 @free(i64 %call19)
  %call46 = call i64 @free(i64 %call22)
  %eq = icmp eq i64 %call40, 0
  %eq.i64 = zext i1 %eq to i64
  %cond47 = trunc i64 %eq.i64 to i1
  br i1 %cond47, label %then, label %else

then:                                             ; preds = %while.end25
  store i64 0, ptr %i, align 4
  br label %while.cond48

else:                                             ; preds = %while.end25
  br label %merge

merge:                                            ; preds = %else
  %call61 = call i64 @calloc(i64 16, i64 8)
  %call62 = call i64 @calloc(i64 16, i64 8)
  store i64 0, ptr %i, align 4
  br label %while.cond63

while.cond48:                                     ; preds = %while.body49, %then
  %i51 = load i64, ptr %i, align 4
  %ct_len52 = load i64, ptr %ct_len, align 4
  %lt53 = icmp slt i64 %i51, %ct_len52
  %lt.i6454 = zext i1 %lt53 to i64
  %cond55 = trunc i64 %lt.i6454 to i1
  br i1 %cond55, label %while.body49, label %while.end50

while.body49:                                     ; preds = %while.cond48
  %pt56 = load i64, ptr %pt, align 4
  %i57 = load i64, ptr %i, align 4
  %call58 = call i64 @_aead_w_set(i64 %pt56, i64 %i57, i64 0)
  %i59 = load i64, ptr %i, align 4
  %add60 = add i64 %i59, 1
  store i64 %add60, ptr %i, align 4
  br label %while.cond48

while.end50:                                      ; preds = %while.cond48
  ret i64 0

while.cond63:                                     ; preds = %while.body64, %merge
  %i66 = load i64, ptr %i, align 4
  %lt67 = icmp slt i64 %i66, 12
  %lt.i6468 = zext i1 %lt67 to i64
  %cond69 = trunc i64 %lt.i6468 to i1
  br i1 %cond69, label %while.body64, label %while.end65

while.body64:                                     ; preds = %while.cond63
  %i70 = load i64, ptr %i, align 4
  %iv71 = load i64, ptr %iv, align 4
  %i72 = load i64, ptr %i, align 4
  %call73 = call i64 @_aead_w_get(i64 %iv71, i64 %i72)
  %and74 = and i64 %call73, 255
  %call75 = call i64 @_aead_w_set(i64 %call62, i64 %i70, i64 %and74)
  %i76 = load i64, ptr %i, align 4
  %add77 = add i64 %i76, 1
  store i64 %add77, ptr %i, align 4
  br label %while.cond63

while.end65:                                      ; preds = %while.cond63
  %call78 = call i64 @_aead_w_set(i64 %call62, i64 15, i64 1)
  store i64 0, ptr %i, align 4
  br label %while.cond79

while.cond79:                                     ; preds = %while.body80, %while.end65
  %i82 = load i64, ptr %i, align 4
  %lt83 = icmp slt i64 %i82, 16
  %lt.i6484 = zext i1 %lt83 to i64
  %cond85 = trunc i64 %lt.i6484 to i1
  br i1 %cond85, label %while.body80, label %while.end81

while.body80:                                     ; preds = %while.cond79
  %i86 = load i64, ptr %i, align 4
  %i87 = load i64, ptr %i, align 4
  %call88 = call i64 @_aead_w_get(i64 %call62, i64 %i87)
  %call89 = call i64 @_aead_w_set(i64 %call61, i64 %i86, i64 %call88)
  %i90 = load i64, ptr %i, align 4
  %add91 = add i64 %i90, 1
  store i64 %add91, ptr %i, align 4
  br label %while.cond79

while.end81:                                      ; preds = %while.cond79
  %call92 = call i64 @_aead_aes_ctr_inc(i64 %call61)
  %call93 = call i64 @calloc(i64 16, i64 8)
  %offset = alloca i64, align 8
  store i64 0, ptr %offset, align 4
  br label %while.cond94

while.cond94:                                     ; preds = %while.end106, %while.end81
  %offset97 = load i64, ptr %offset, align 4
  %ct_len98 = load i64, ptr %ct_len, align 4
  %lt99 = icmp slt i64 %offset97, %ct_len98
  %lt.i64100 = zext i1 %lt99 to i64
  %cond101 = trunc i64 %lt.i64100 to i1
  br i1 %cond101, label %while.body95, label %while.end96

while.body95:                                     ; preds = %while.cond94
  %exp_key102 = load i64, ptr %exp_key, align 4
  %call103 = call i64 @crypto_aes128_encrypt_block(i64 %exp_key102, i64 %call61, i64 %call93)
  %j = alloca i64, align 8
  store i64 0, ptr %j, align 4
  br label %while.cond104

while.end96:                                      ; preds = %while.cond94
  %call140 = call i64 @free(i64 %call61)
  %call141 = call i64 @free(i64 %call62)
  %call142 = call i64 @free(i64 %call93)
  ret i64 1

while.cond104:                                    ; preds = %merge120, %while.body95
  %j107 = load i64, ptr %j, align 4
  %lt108 = icmp slt i64 %j107, 16
  %lt.i64109 = zext i1 %lt108 to i64
  %cond110 = trunc i64 %lt.i64109 to i1
  br i1 %cond110, label %while.body105, label %while.end106

while.body105:                                    ; preds = %while.cond104
  %offset111 = load i64, ptr %offset, align 4
  %j112 = load i64, ptr %j, align 4
  %add113 = add i64 %offset111, %j112
  %ct_len114 = load i64, ptr %ct_len, align 4
  %lt115 = icmp slt i64 %add113, %ct_len114
  %lt.i64116 = zext i1 %lt115 to i64
  %cond117 = trunc i64 %lt.i64116 to i1
  br i1 %cond117, label %then118, label %else119

while.end106:                                     ; preds = %while.cond104
  %call137 = call i64 @_aead_aes_ctr_inc(i64 %call61)
  %offset138 = load i64, ptr %offset, align 4
  %add139 = add i64 %offset138, 16
  store i64 %add139, ptr %offset, align 4
  br label %while.cond94

then118:                                          ; preds = %while.body105
  %pt121 = load i64, ptr %pt, align 4
  %offset122 = load i64, ptr %offset, align 4
  %j123 = load i64, ptr %j, align 4
  %add124 = add i64 %offset122, %j123
  %ct125 = load i64, ptr %ct, align 4
  %offset126 = load i64, ptr %offset, align 4
  %j127 = load i64, ptr %j, align 4
  %add128 = add i64 %offset126, %j127
  %call129 = call i64 @_aead_w_get(i64 %ct125, i64 %add128)
  %j130 = load i64, ptr %j, align 4
  %call131 = call i64 @_aead_w_get(i64 %call93, i64 %j130)
  %xor132 = xor i64 %call129, %call131
  %and133 = and i64 %xor132, 255
  %call134 = call i64 @_aead_w_set(i64 %pt121, i64 %add124, i64 %and133)
  br label %merge120

else119:                                          ; preds = %while.body105
  br label %merge120

merge120:                                         ; preds = %else119, %then118
  %ifval = phi i64 [ %call134, %then118 ], [ 0, %else119 ]
  %j135 = load i64, ptr %j, align 4
  %add136 = add i64 %j135, 1
  store i64 %add136, ptr %j, align 4
  br label %while.cond104
}

define internal i64 @_aead_hex_val(i64 %0) {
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
  ret i64 0

then19:                                           ; preds = %then12
  %c22 = load i64, ptr %c, align 4
  %sub23 = sub i64 %c22, 87
  ret i64 %sub23

else20:                                           ; preds = %then12
  br label %merge21

merge21:                                          ; preds = %else20
  br label %merge14
}

define internal i64 @_aead_hex_to_buf(i64 %0, i64 %1, i64 %2) {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 4
  %buf = alloca i64, align 8
  store i64 %1, ptr %buf, align 4
  %len = alloca i64, align 8
  store i64 %2, ptr %len, align 4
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
  %s3 = load i64, ptr %s, align 4
  %i4 = load i64, ptr %i, align 4
  %mul = mul i64 %i4, 2
  %chr = call i64 @byte_at(i64 %s3, i64 %mul)
  %call = call i64 @_aead_hex_val(i64 %chr)
  %s5 = load i64, ptr %s, align 4
  %i6 = load i64, ptr %i, align 4
  %mul7 = mul i64 %i6, 2
  %add = add i64 %mul7, 1
  %chr8 = call i64 @byte_at(i64 %s5, i64 %add)
  %call9 = call i64 @_aead_hex_val(i64 %chr8)
  %buf10 = load i64, ptr %buf, align 4
  %i11 = load i64, ptr %i, align 4
  %shl = shl i64 %call, 4
  %or = or i64 %shl, %call9
  %call12 = call i64 @_aead_w_set(i64 %buf10, i64 %i11, i64 %or)
  %i13 = load i64, ptr %i, align 4
  %add14 = add i64 %i13, 1
  store i64 %add14, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  ret i64 0
}

declare i64 @byte_at(i64, i64)
