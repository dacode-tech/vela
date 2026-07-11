; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/x25519.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/x25519.vl"
target triple = "arm64-apple-darwin24.6.0"

@A24 = constant i64 121665

declare i64 @calloc(i64, i64)

declare i64 @free(i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

declare i64 @__vela_crypto_ct_select(i64, i64, i64)

declare i64 @__vela_crypto_lshr(i64, i64)

declare i64 @crypto_fe25519_add(i64, i64, i64)

declare i64 @crypto_fe25519_sub(i64, i64, i64)

declare i64 @crypto_fe25519_mul(i64, i64, i64)

declare i64 @crypto_fe25519_sq(i64, i64)

declare i64 @crypto_fe25519_inv(i64, i64)

define internal i64 @_x25519_w_get(i64 %0, i64 %1) {
entry:
  %fe = alloca i64, align 8
  store i64 %0, ptr %fe, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %fe1 = load i64, ptr %fe, align 4
  %idx2 = load i64, ptr %idx, align 4
  %mul = mul i64 %idx2, 8
  %add = add i64 %fe1, %mul
  %call = call i64 @__vela_atomic_load_u64(i64 %add, i64 0)
  ret i64 %call
}

define internal i64 @_x25519_w_set(i64 %0, i64 %1, i64 %2) {
entry:
  %fe = alloca i64, align 8
  store i64 %0, ptr %fe, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %val = alloca i64, align 8
  store i64 %2, ptr %val, align 4
  %fe1 = load i64, ptr %fe, align 4
  %idx2 = load i64, ptr %idx, align 4
  %mul = mul i64 %idx2, 8
  %add = add i64 %fe1, %mul
  %val3 = load i64, ptr %val, align 4
  %call = call i64 @__vela_atomic_store_u64(i64 %add, i64 %val3, i64 0)
  ret i64 0
}

define internal i64 @_x25519_alloc() {
entry:
  %call = call i64 @calloc(i64 4, i64 8)
  ret i64 %call
}

define internal i64 @_x25519_copy(i64 %0, i64 %1) {
entry:
  %dst = alloca i64, align 8
  store i64 %0, ptr %dst, align 4
  %src = alloca i64, align 8
  store i64 %1, ptr %src, align 4
  %dst1 = load i64, ptr %dst, align 4
  %src2 = load i64, ptr %src, align 4
  %call = call i64 @_x25519_w_get(i64 %src2, i64 0)
  %call3 = call i64 @_x25519_w_set(i64 %dst1, i64 0, i64 %call)
  %dst4 = load i64, ptr %dst, align 4
  %src5 = load i64, ptr %src, align 4
  %call6 = call i64 @_x25519_w_get(i64 %src5, i64 1)
  %call7 = call i64 @_x25519_w_set(i64 %dst4, i64 1, i64 %call6)
  %dst8 = load i64, ptr %dst, align 4
  %src9 = load i64, ptr %src, align 4
  %call10 = call i64 @_x25519_w_get(i64 %src9, i64 2)
  %call11 = call i64 @_x25519_w_set(i64 %dst8, i64 2, i64 %call10)
  %dst12 = load i64, ptr %dst, align 4
  %src13 = load i64, ptr %src, align 4
  %call14 = call i64 @_x25519_w_get(i64 %src13, i64 3)
  %call15 = call i64 @_x25519_w_set(i64 %dst12, i64 3, i64 %call14)
  ret i64 0
}

define internal i64 @_x25519_set4(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) {
entry:
  %fe = alloca i64, align 8
  store i64 %0, ptr %fe, align 4
  %v0 = alloca i64, align 8
  store i64 %1, ptr %v0, align 4
  %v1 = alloca i64, align 8
  store i64 %2, ptr %v1, align 4
  %v2 = alloca i64, align 8
  store i64 %3, ptr %v2, align 4
  %v3 = alloca i64, align 8
  store i64 %4, ptr %v3, align 4
  %fe1 = load i64, ptr %fe, align 4
  %v02 = load i64, ptr %v0, align 4
  %call = call i64 @_x25519_w_set(i64 %fe1, i64 0, i64 %v02)
  %fe3 = load i64, ptr %fe, align 4
  %v14 = load i64, ptr %v1, align 4
  %call5 = call i64 @_x25519_w_set(i64 %fe3, i64 1, i64 %v14)
  %fe6 = load i64, ptr %fe, align 4
  %v27 = load i64, ptr %v2, align 4
  %call8 = call i64 @_x25519_w_set(i64 %fe6, i64 2, i64 %v27)
  %fe9 = load i64, ptr %fe, align 4
  %v310 = load i64, ptr %v3, align 4
  %call11 = call i64 @_x25519_w_set(i64 %fe9, i64 3, i64 %v310)
  ret i64 0
}

define internal i64 @_x25519_eq(i64 %0, i64 %1) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @_x25519_w_get(i64 %a1, i64 0)
  %b2 = load i64, ptr %b, align 4
  %call3 = call i64 @_x25519_w_get(i64 %b2, i64 0)
  %xor = xor i64 %call, %call3
  %a4 = load i64, ptr %a, align 4
  %call5 = call i64 @_x25519_w_get(i64 %a4, i64 1)
  %b6 = load i64, ptr %b, align 4
  %call7 = call i64 @_x25519_w_get(i64 %b6, i64 1)
  %xor8 = xor i64 %call5, %call7
  %a9 = load i64, ptr %a, align 4
  %call10 = call i64 @_x25519_w_get(i64 %a9, i64 2)
  %b11 = load i64, ptr %b, align 4
  %call12 = call i64 @_x25519_w_get(i64 %b11, i64 2)
  %xor13 = xor i64 %call10, %call12
  %a14 = load i64, ptr %a, align 4
  %call15 = call i64 @_x25519_w_get(i64 %a14, i64 3)
  %b16 = load i64, ptr %b, align 4
  %call17 = call i64 @_x25519_w_get(i64 %b16, i64 3)
  %xor18 = xor i64 %call15, %call17
  %or = or i64 %xor, %xor8
  %or19 = or i64 %or, %xor13
  %or20 = or i64 %or19, %xor18
  %eq = icmp eq i64 %or20, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 1

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  ret i64 0
}

define internal i64 @_x25519_cswap(i64 %0, i64 %1, i64 %2) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 4
  %cond = alloca i64, align 8
  store i64 %2, ptr %cond, align 4
  %idx = alloca i64, align 8
  store i64 0, ptr %idx, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %idx1 = load i64, ptr %idx, align 4
  %lt = icmp slt i64 %idx1, 4
  %lt.i64 = zext i1 %lt to i64
  %cond2 = trunc i64 %lt.i64 to i1
  br i1 %cond2, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %a3 = load i64, ptr %a, align 4
  %idx4 = load i64, ptr %idx, align 4
  %call = call i64 @_x25519_w_get(i64 %a3, i64 %idx4)
  %b5 = load i64, ptr %b, align 4
  %idx6 = load i64, ptr %idx, align 4
  %call7 = call i64 @_x25519_w_get(i64 %b5, i64 %idx6)
  %a8 = load i64, ptr %a, align 4
  %idx9 = load i64, ptr %idx, align 4
  %cond10 = load i64, ptr %cond, align 4
  %call11 = call i64 @__vela_crypto_ct_select(i64 %cond10, i64 %call7, i64 %call)
  %call12 = call i64 @_x25519_w_set(i64 %a8, i64 %idx9, i64 %call11)
  %b13 = load i64, ptr %b, align 4
  %idx14 = load i64, ptr %idx, align 4
  %cond15 = load i64, ptr %cond, align 4
  %call16 = call i64 @__vela_crypto_ct_select(i64 %cond15, i64 %call, i64 %call7)
  %call17 = call i64 @_x25519_w_set(i64 %b13, i64 %idx14, i64 %call16)
  %idx18 = load i64, ptr %idx, align 4
  %add = add i64 %idx18, 1
  store i64 %add, ptr %idx, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  ret i64 0
}

define internal i64 @_x25519_mul_small(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %small = alloca i64, align 8
  store i64 %2, ptr %small, align 4
  %call = call i64 @_x25519_alloc()
  %small1 = load i64, ptr %small, align 4
  %call2 = call i64 @_x25519_set4(i64 %call, i64 %small1, i64 0, i64 0, i64 0)
  %r3 = load i64, ptr %r, align 4
  %a4 = load i64, ptr %a, align 4
  %call5 = call i64 @crypto_fe25519_mul(i64 %r3, i64 %a4, i64 %call)
  %call6 = call i64 @free(i64 %call)
  ret i64 0
}

define internal i64 @_x25519_scalar_mult(i64 %0, i64 %1, i64 %2) {
entry:
  %result = alloca i64, align 8
  store i64 %0, ptr %result, align 4
  %scalar = alloca i64, align 8
  store i64 %1, ptr %scalar, align 4
  %u_point = alloca i64, align 8
  store i64 %2, ptr %u_point, align 4
  %call = call i64 @_x25519_alloc()
  %call1 = call i64 @_x25519_alloc()
  %call2 = call i64 @_x25519_alloc()
  %call3 = call i64 @_x25519_alloc()
  %call4 = call i64 @_x25519_set4(i64 %call, i64 1, i64 0, i64 0, i64 0)
  %call5 = call i64 @_x25519_set4(i64 %call1, i64 0, i64 0, i64 0, i64 0)
  %u_point6 = load i64, ptr %u_point, align 4
  %call7 = call i64 @_x25519_copy(i64 %call2, i64 %u_point6)
  %call8 = call i64 @_x25519_set4(i64 %call3, i64 1, i64 0, i64 0, i64 0)
  %call9 = call i64 @_x25519_alloc()
  %call10 = call i64 @_x25519_alloc()
  %call11 = call i64 @_x25519_alloc()
  %call12 = call i64 @_x25519_alloc()
  %call13 = call i64 @_x25519_alloc()
  %call14 = call i64 @_x25519_alloc()
  %call15 = call i64 @_x25519_alloc()
  %call16 = call i64 @_x25519_alloc()
  %call17 = call i64 @_x25519_alloc()
  %call18 = call i64 @_x25519_alloc()
  %prev_bit = alloca i64, align 8
  store i64 0, ptr %prev_bit, align 4
  %bit_pos = alloca i64, align 8
  store i64 254, ptr %bit_pos, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %bit_pos19 = load i64, ptr %bit_pos, align 4
  %ge = icmp sge i64 %bit_pos19, 0
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %bit_pos20 = load i64, ptr %bit_pos, align 4
  %call21 = call i64 @__vela_crypto_lshr(i64 %bit_pos20, i64 6)
  %bit_pos22 = load i64, ptr %bit_pos, align 4
  %and = and i64 %bit_pos22, 63
  %scalar23 = load i64, ptr %scalar, align 4
  %call24 = call i64 @_x25519_w_get(i64 %scalar23, i64 %call21)
  %call25 = call i64 @__vela_crypto_lshr(i64 %call24, i64 %and)
  %and26 = and i64 %call25, 1
  %prev_bit27 = load i64, ptr %prev_bit, align 4
  %xor = xor i64 %and26, %prev_bit27
  store i64 %and26, ptr %prev_bit, align 4
  %call28 = call i64 @_x25519_cswap(i64 %call, i64 %call2, i64 %xor)
  %call29 = call i64 @_x25519_cswap(i64 %call1, i64 %call3, i64 %xor)
  %call30 = call i64 @crypto_fe25519_add(i64 %call16, i64 %call, i64 %call1)
  %call31 = call i64 @crypto_fe25519_sub(i64 %call17, i64 %call, i64 %call1)
  %call32 = call i64 @crypto_fe25519_sq(i64 %call9, i64 %call16)
  %call33 = call i64 @crypto_fe25519_sq(i64 %call10, i64 %call17)
  %call34 = call i64 @crypto_fe25519_sub(i64 %call11, i64 %call9, i64 %call10)
  %call35 = call i64 @crypto_fe25519_add(i64 %call12, i64 %call2, i64 %call3)
  %call36 = call i64 @crypto_fe25519_sub(i64 %call13, i64 %call2, i64 %call3)
  %call37 = call i64 @crypto_fe25519_mul(i64 %call14, i64 %call13, i64 %call16)
  %call38 = call i64 @crypto_fe25519_mul(i64 %call15, i64 %call12, i64 %call17)
  %call39 = call i64 @crypto_fe25519_add(i64 %call18, i64 %call14, i64 %call15)
  %call40 = call i64 @crypto_fe25519_sq(i64 %call2, i64 %call18)
  %call41 = call i64 @crypto_fe25519_sub(i64 %call18, i64 %call14, i64 %call15)
  %call42 = call i64 @crypto_fe25519_sq(i64 %call18, i64 %call18)
  %u_point43 = load i64, ptr %u_point, align 4
  %call44 = call i64 @crypto_fe25519_mul(i64 %call3, i64 %u_point43, i64 %call18)
  %call45 = call i64 @crypto_fe25519_mul(i64 %call, i64 %call9, i64 %call10)
  %call46 = call i64 @_x25519_mul_small(i64 %call18, i64 %call11, i64 121665)
  %call47 = call i64 @crypto_fe25519_add(i64 %call18, i64 %call9, i64 %call18)
  %call48 = call i64 @crypto_fe25519_mul(i64 %call1, i64 %call11, i64 %call18)
  %bit_pos49 = load i64, ptr %bit_pos, align 4
  %sub = sub i64 %bit_pos49, 1
  store i64 %sub, ptr %bit_pos, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %prev_bit50 = load i64, ptr %prev_bit, align 4
  %call51 = call i64 @_x25519_cswap(i64 %call, i64 %call2, i64 %prev_bit50)
  %prev_bit52 = load i64, ptr %prev_bit, align 4
  %call53 = call i64 @_x25519_cswap(i64 %call1, i64 %call3, i64 %prev_bit52)
  %call54 = call i64 @crypto_fe25519_inv(i64 %call16, i64 %call1)
  %result55 = load i64, ptr %result, align 4
  %call56 = call i64 @crypto_fe25519_mul(i64 %result55, i64 %call, i64 %call16)
  %call57 = call i64 @free(i64 %call)
  %call58 = call i64 @free(i64 %call1)
  %call59 = call i64 @free(i64 %call2)
  %call60 = call i64 @free(i64 %call3)
  %call61 = call i64 @free(i64 %call9)
  %call62 = call i64 @free(i64 %call10)
  %call63 = call i64 @free(i64 %call11)
  %call64 = call i64 @free(i64 %call12)
  %call65 = call i64 @free(i64 %call13)
  %call66 = call i64 @free(i64 %call14)
  %call67 = call i64 @free(i64 %call15)
  %call68 = call i64 @free(i64 %call16)
  %call69 = call i64 @free(i64 %call17)
  %call70 = call i64 @free(i64 %call18)
  ret i64 0
}

define internal i64 @_x25519_clamp_scalar(i64 %0) {
entry:
  %scalar = alloca i64, align 8
  store i64 %0, ptr %scalar, align 4
  %scalar1 = load i64, ptr %scalar, align 4
  %call = call i64 @_x25519_w_get(i64 %scalar1, i64 0)
  %scalar2 = load i64, ptr %scalar, align 4
  %and = and i64 %call, -8
  %call3 = call i64 @_x25519_w_set(i64 %scalar2, i64 0, i64 %and)
  %scalar4 = load i64, ptr %scalar, align 4
  %call5 = call i64 @_x25519_w_get(i64 %scalar4, i64 3)
  %and6 = and i64 %call5, 9223372036854775807
  %or = or i64 %and6, 4611686018427387904
  %scalar7 = load i64, ptr %scalar, align 4
  %call8 = call i64 @_x25519_w_set(i64 %scalar7, i64 3, i64 %or)
  ret i64 0
}

define i64 @crypto_x25519(i64 %0, i64 %1, i64 %2) {
entry:
  %result = alloca i64, align 8
  store i64 %0, ptr %result, align 4
  %scalar = alloca i64, align 8
  store i64 %1, ptr %scalar, align 4
  %u_point = alloca i64, align 8
  store i64 %2, ptr %u_point, align 4
  %scalar1 = load i64, ptr %scalar, align 4
  %call = call i64 @_x25519_clamp_scalar(i64 %scalar1)
  %result2 = load i64, ptr %result, align 4
  %scalar3 = load i64, ptr %scalar, align 4
  %u_point4 = load i64, ptr %u_point, align 4
  %call5 = call i64 @_x25519_scalar_mult(i64 %result2, i64 %scalar3, i64 %u_point4)
  ret i64 0
}
