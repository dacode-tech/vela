; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/fe25519.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/fe25519.vl"
target triple = "arm64-apple-darwin24.6.0"

@P0 = constant i64 -19
@P1 = constant i64 -1
@P2 = constant i64 -1
@P3 = constant i64 9223372036854775807

declare i64 @calloc(i64, i64)

declare i64 @free(i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

declare i64 @__vela_crypto_umul_hi(i64, i64)

declare i64 @__vela_crypto_adc(i64, i64, i64, i64)

declare i64 @__vela_crypto_sbb(i64, i64, i64, i64)

declare i64 @__vela_crypto_ct_select(i64, i64, i64)

declare i64 @__vela_crypto_lshr(i64, i64)

define internal i64 @_fe25519_w_get(i64 %0, i64 %1) {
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

define internal i64 @_fe25519_w_set(i64 %0, i64 %1, i64 %2) {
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

define internal i64 @_fe25519_alloc() {
entry:
  %call = call i64 @calloc(i64 4, i64 8)
  ret i64 %call
}

define internal i64 @_fe25519_copy(i64 %0, i64 %1) {
entry:
  %dst = alloca i64, align 8
  store i64 %0, ptr %dst, align 4
  %src = alloca i64, align 8
  store i64 %1, ptr %src, align 4
  %dst1 = load i64, ptr %dst, align 4
  %src2 = load i64, ptr %src, align 4
  %call = call i64 @_fe25519_w_get(i64 %src2, i64 0)
  %call3 = call i64 @_fe25519_w_set(i64 %dst1, i64 0, i64 %call)
  %dst4 = load i64, ptr %dst, align 4
  %src5 = load i64, ptr %src, align 4
  %call6 = call i64 @_fe25519_w_get(i64 %src5, i64 1)
  %call7 = call i64 @_fe25519_w_set(i64 %dst4, i64 1, i64 %call6)
  %dst8 = load i64, ptr %dst, align 4
  %src9 = load i64, ptr %src, align 4
  %call10 = call i64 @_fe25519_w_get(i64 %src9, i64 2)
  %call11 = call i64 @_fe25519_w_set(i64 %dst8, i64 2, i64 %call10)
  %dst12 = load i64, ptr %dst, align 4
  %src13 = load i64, ptr %src, align 4
  %call14 = call i64 @_fe25519_w_get(i64 %src13, i64 3)
  %call15 = call i64 @_fe25519_w_set(i64 %dst12, i64 3, i64 %call14)
  ret i64 0
}

define internal i64 @_fe25519_set4(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) {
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
  %call = call i64 @_fe25519_w_set(i64 %fe1, i64 0, i64 %v02)
  %fe3 = load i64, ptr %fe, align 4
  %v14 = load i64, ptr %v1, align 4
  %call5 = call i64 @_fe25519_w_set(i64 %fe3, i64 1, i64 %v14)
  %fe6 = load i64, ptr %fe, align 4
  %v27 = load i64, ptr %v2, align 4
  %call8 = call i64 @_fe25519_w_set(i64 %fe6, i64 2, i64 %v27)
  %fe9 = load i64, ptr %fe, align 4
  %v310 = load i64, ptr %v3, align 4
  %call11 = call i64 @_fe25519_w_set(i64 %fe9, i64 3, i64 %v310)
  ret i64 0
}

define internal i64 @_fe25519_eq(i64 %0, i64 %1) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @_fe25519_w_get(i64 %a1, i64 0)
  %b2 = load i64, ptr %b, align 4
  %call3 = call i64 @_fe25519_w_get(i64 %b2, i64 0)
  %xor = xor i64 %call, %call3
  %a4 = load i64, ptr %a, align 4
  %call5 = call i64 @_fe25519_w_get(i64 %a4, i64 1)
  %b6 = load i64, ptr %b, align 4
  %call7 = call i64 @_fe25519_w_get(i64 %b6, i64 1)
  %xor8 = xor i64 %call5, %call7
  %a9 = load i64, ptr %a, align 4
  %call10 = call i64 @_fe25519_w_get(i64 %a9, i64 2)
  %b11 = load i64, ptr %b, align 4
  %call12 = call i64 @_fe25519_w_get(i64 %b11, i64 2)
  %xor13 = xor i64 %call10, %call12
  %a14 = load i64, ptr %a, align 4
  %call15 = call i64 @_fe25519_w_get(i64 %a14, i64 3)
  %b16 = load i64, ptr %b, align 4
  %call17 = call i64 @_fe25519_w_get(i64 %b16, i64 3)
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

define i64 @crypto_fe25519_add(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %2, ptr %b, align 4
  %call = call i64 @calloc(i64 1, i64 8)
  %a1 = load i64, ptr %a, align 4
  %call2 = call i64 @_fe25519_w_get(i64 %a1, i64 0)
  %b3 = load i64, ptr %b, align 4
  %call4 = call i64 @_fe25519_w_get(i64 %b3, i64 0)
  %call5 = call i64 @__vela_crypto_adc(i64 %call2, i64 %call4, i64 0, i64 %call)
  %call6 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %a7 = load i64, ptr %a, align 4
  %call8 = call i64 @_fe25519_w_get(i64 %a7, i64 1)
  %b9 = load i64, ptr %b, align 4
  %call10 = call i64 @_fe25519_w_get(i64 %b9, i64 1)
  %call11 = call i64 @__vela_crypto_adc(i64 %call8, i64 %call10, i64 %call6, i64 %call)
  %call12 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %a13 = load i64, ptr %a, align 4
  %call14 = call i64 @_fe25519_w_get(i64 %a13, i64 2)
  %b15 = load i64, ptr %b, align 4
  %call16 = call i64 @_fe25519_w_get(i64 %b15, i64 2)
  %call17 = call i64 @__vela_crypto_adc(i64 %call14, i64 %call16, i64 %call12, i64 %call)
  %call18 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %a19 = load i64, ptr %a, align 4
  %call20 = call i64 @_fe25519_w_get(i64 %a19, i64 3)
  %b21 = load i64, ptr %b, align 4
  %call22 = call i64 @_fe25519_w_get(i64 %b21, i64 3)
  %call23 = call i64 @__vela_crypto_adc(i64 %call20, i64 %call22, i64 %call18, i64 %call)
  %call24 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call25 = call i64 @__vela_crypto_sbb(i64 %call5, i64 -19, i64 0, i64 %call)
  %call26 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call27 = call i64 @__vela_crypto_sbb(i64 %call11, i64 -1, i64 %call26, i64 %call)
  %call28 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call29 = call i64 @__vela_crypto_sbb(i64 %call17, i64 -1, i64 %call28, i64 %call)
  %call30 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call31 = call i64 @__vela_crypto_sbb(i64 %call23, i64 9223372036854775807, i64 %call30, i64 %call)
  %call32 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call33 = call i64 @__vela_crypto_sbb(i64 %call24, i64 0, i64 %call32, i64 %call)
  %call34 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %r35 = load i64, ptr %r, align 4
  %call36 = call i64 @__vela_crypto_ct_select(i64 %call34, i64 %call5, i64 %call25)
  %call37 = call i64 @_fe25519_w_set(i64 %r35, i64 0, i64 %call36)
  %r38 = load i64, ptr %r, align 4
  %call39 = call i64 @__vela_crypto_ct_select(i64 %call34, i64 %call11, i64 %call27)
  %call40 = call i64 @_fe25519_w_set(i64 %r38, i64 1, i64 %call39)
  %r41 = load i64, ptr %r, align 4
  %call42 = call i64 @__vela_crypto_ct_select(i64 %call34, i64 %call17, i64 %call29)
  %call43 = call i64 @_fe25519_w_set(i64 %r41, i64 2, i64 %call42)
  %r44 = load i64, ptr %r, align 4
  %call45 = call i64 @__vela_crypto_ct_select(i64 %call34, i64 %call23, i64 %call31)
  %call46 = call i64 @_fe25519_w_set(i64 %r44, i64 3, i64 %call45)
  %call47 = call i64 @free(i64 %call)
  ret i64 0
}

define i64 @crypto_fe25519_sub(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %2, ptr %b, align 4
  %call = call i64 @calloc(i64 1, i64 8)
  %a1 = load i64, ptr %a, align 4
  %call2 = call i64 @_fe25519_w_get(i64 %a1, i64 0)
  %b3 = load i64, ptr %b, align 4
  %call4 = call i64 @_fe25519_w_get(i64 %b3, i64 0)
  %call5 = call i64 @__vela_crypto_sbb(i64 %call2, i64 %call4, i64 0, i64 %call)
  %call6 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %a7 = load i64, ptr %a, align 4
  %call8 = call i64 @_fe25519_w_get(i64 %a7, i64 1)
  %b9 = load i64, ptr %b, align 4
  %call10 = call i64 @_fe25519_w_get(i64 %b9, i64 1)
  %call11 = call i64 @__vela_crypto_sbb(i64 %call8, i64 %call10, i64 %call6, i64 %call)
  %call12 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %a13 = load i64, ptr %a, align 4
  %call14 = call i64 @_fe25519_w_get(i64 %a13, i64 2)
  %b15 = load i64, ptr %b, align 4
  %call16 = call i64 @_fe25519_w_get(i64 %b15, i64 2)
  %call17 = call i64 @__vela_crypto_sbb(i64 %call14, i64 %call16, i64 %call12, i64 %call)
  %call18 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %a19 = load i64, ptr %a, align 4
  %call20 = call i64 @_fe25519_w_get(i64 %a19, i64 3)
  %b21 = load i64, ptr %b, align 4
  %call22 = call i64 @_fe25519_w_get(i64 %b21, i64 3)
  %call23 = call i64 @__vela_crypto_sbb(i64 %call20, i64 %call22, i64 %call18, i64 %call)
  %call24 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call25 = call i64 @__vela_crypto_adc(i64 %call5, i64 -19, i64 0, i64 %call)
  %call26 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call27 = call i64 @__vela_crypto_adc(i64 %call11, i64 -1, i64 %call26, i64 %call)
  %call28 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call29 = call i64 @__vela_crypto_adc(i64 %call17, i64 -1, i64 %call28, i64 %call)
  %call30 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call31 = call i64 @__vela_crypto_adc(i64 %call23, i64 9223372036854775807, i64 %call30, i64 %call)
  %r32 = load i64, ptr %r, align 4
  %call33 = call i64 @__vela_crypto_ct_select(i64 %call24, i64 %call25, i64 %call5)
  %call34 = call i64 @_fe25519_w_set(i64 %r32, i64 0, i64 %call33)
  %r35 = load i64, ptr %r, align 4
  %call36 = call i64 @__vela_crypto_ct_select(i64 %call24, i64 %call27, i64 %call11)
  %call37 = call i64 @_fe25519_w_set(i64 %r35, i64 1, i64 %call36)
  %r38 = load i64, ptr %r, align 4
  %call39 = call i64 @__vela_crypto_ct_select(i64 %call24, i64 %call29, i64 %call17)
  %call40 = call i64 @_fe25519_w_set(i64 %r38, i64 2, i64 %call39)
  %r41 = load i64, ptr %r, align 4
  %call42 = call i64 @__vela_crypto_ct_select(i64 %call24, i64 %call31, i64 %call23)
  %call43 = call i64 @_fe25519_w_set(i64 %r41, i64 3, i64 %call42)
  %call44 = call i64 @free(i64 %call)
  ret i64 0
}

define i64 @crypto_fe25519_mul(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %2, ptr %b, align 4
  %call = call i64 @calloc(i64 1, i64 8)
  %call1 = call i64 @calloc(i64 9, i64 8)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.end8, %entry
  %i2 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i2, 4
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %a3 = load i64, ptr %a, align 4
  %i4 = load i64, ptr %i, align 4
  %call5 = call i64 @_fe25519_w_get(i64 %a3, i64 %i4)
  %carry_lo = alloca i64, align 8
  store i64 0, ptr %carry_lo, align 4
  %carry_hi = alloca i64, align 8
  store i64 0, ptr %carry_hi, align 4
  %j = alloca i64, align 8
  store i64 0, ptr %j, align 4
  br label %while.cond6

while.end:                                        ; preds = %while.cond
  %red_carry = alloca i64, align 8
  store i64 0, ptr %red_carry, align 4
  %k = alloca i64, align 8
  store i64 0, ptr %k, align 4
  br label %while.cond52

while.cond6:                                      ; preds = %while.body7, %while.body
  %j9 = load i64, ptr %j, align 4
  %lt10 = icmp slt i64 %j9, 4
  %lt.i6411 = zext i1 %lt10 to i64
  %cond12 = trunc i64 %lt.i6411 to i1
  br i1 %cond12, label %while.body7, label %while.end8

while.body7:                                      ; preds = %while.cond6
  %b13 = load i64, ptr %b, align 4
  %j14 = load i64, ptr %j, align 4
  %call15 = call i64 @_fe25519_w_get(i64 %b13, i64 %j14)
  %mul = mul i64 %call5, %call15
  %call16 = call i64 @__vela_crypto_umul_hi(i64 %call5, i64 %call15)
  %i17 = load i64, ptr %i, align 4
  %j18 = load i64, ptr %j, align 4
  %add = add i64 %i17, %j18
  %call19 = call i64 @_fe25519_w_get(i64 %call1, i64 %add)
  %carry_lo20 = load i64, ptr %carry_lo, align 4
  %call21 = call i64 @__vela_crypto_adc(i64 %call19, i64 %mul, i64 %carry_lo20, i64 %call)
  %call22 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %i23 = load i64, ptr %i, align 4
  %j24 = load i64, ptr %j, align 4
  %add25 = add i64 %i23, %j24
  %call26 = call i64 @_fe25519_w_set(i64 %call1, i64 %add25, i64 %call21)
  %carry_hi27 = load i64, ptr %carry_hi, align 4
  %call28 = call i64 @__vela_crypto_adc(i64 %call16, i64 %call22, i64 %carry_hi27, i64 %call)
  store i64 %call28, ptr %carry_lo, align 4
  %call29 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  store i64 %call29, ptr %carry_hi, align 4
  %j30 = load i64, ptr %j, align 4
  %add31 = add i64 %j30, 1
  store i64 %add31, ptr %j, align 4
  br label %while.cond6

while.end8:                                       ; preds = %while.cond6
  %i32 = load i64, ptr %i, align 4
  %add33 = add i64 %i32, 4
  %call34 = call i64 @_fe25519_w_get(i64 %call1, i64 %add33)
  %carry_lo35 = load i64, ptr %carry_lo, align 4
  %call36 = call i64 @__vela_crypto_adc(i64 %call34, i64 %carry_lo35, i64 0, i64 %call)
  %i37 = load i64, ptr %i, align 4
  %add38 = add i64 %i37, 4
  %call39 = call i64 @_fe25519_w_set(i64 %call1, i64 %add38, i64 %call36)
  %i40 = load i64, ptr %i, align 4
  %add41 = add i64 %i40, 5
  %i42 = load i64, ptr %i, align 4
  %add43 = add i64 %i42, 5
  %call44 = call i64 @_fe25519_w_get(i64 %call1, i64 %add43)
  %carry_hi45 = load i64, ptr %carry_hi, align 4
  %add46 = add i64 %call44, %carry_hi45
  %call47 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %add48 = add i64 %add46, %call47
  %call49 = call i64 @_fe25519_w_set(i64 %call1, i64 %add41, i64 %add48)
  %i50 = load i64, ptr %i, align 4
  %add51 = add i64 %i50, 1
  store i64 %add51, ptr %i, align 4
  br label %while.cond

while.cond52:                                     ; preds = %while.body53, %while.end
  %k55 = load i64, ptr %k, align 4
  %lt56 = icmp slt i64 %k55, 4
  %lt.i6457 = zext i1 %lt56 to i64
  %cond58 = trunc i64 %lt.i6457 to i1
  br i1 %cond58, label %while.body53, label %while.end54

while.body53:                                     ; preds = %while.cond52
  %k59 = load i64, ptr %k, align 4
  %add60 = add i64 %k59, 4
  %call61 = call i64 @_fe25519_w_get(i64 %call1, i64 %add60)
  %mul62 = mul i64 %call61, 38
  %call63 = call i64 @__vela_crypto_umul_hi(i64 %call61, i64 38)
  %k64 = load i64, ptr %k, align 4
  %call65 = call i64 @_fe25519_w_get(i64 %call1, i64 %k64)
  %red_carry66 = load i64, ptr %red_carry, align 4
  %call67 = call i64 @__vela_crypto_adc(i64 %call65, i64 %mul62, i64 %red_carry66, i64 %call)
  %call68 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %r69 = load i64, ptr %r, align 4
  %k70 = load i64, ptr %k, align 4
  %call71 = call i64 @_fe25519_w_set(i64 %r69, i64 %k70, i64 %call67)
  %add72 = add i64 %call63, %call68
  store i64 %add72, ptr %red_carry, align 4
  %k73 = load i64, ptr %k, align 4
  %add74 = add i64 %k73, 1
  store i64 %add74, ptr %k, align 4
  br label %while.cond52

while.end54:                                      ; preds = %while.cond52
  %red_carry75 = load i64, ptr %red_carry, align 4
  %mul76 = mul i64 %red_carry75, 38
  %r77 = load i64, ptr %r, align 4
  %call78 = call i64 @_fe25519_w_get(i64 %r77, i64 0)
  %call79 = call i64 @__vela_crypto_adc(i64 %call78, i64 %mul76, i64 0, i64 %call)
  %call80 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %r81 = load i64, ptr %r, align 4
  %call82 = call i64 @_fe25519_w_set(i64 %r81, i64 0, i64 %call79)
  %r83 = load i64, ptr %r, align 4
  %call84 = call i64 @_fe25519_w_get(i64 %r83, i64 1)
  %call85 = call i64 @__vela_crypto_adc(i64 %call84, i64 0, i64 %call80, i64 %call)
  %call86 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %r87 = load i64, ptr %r, align 4
  %call88 = call i64 @_fe25519_w_set(i64 %r87, i64 1, i64 %call85)
  %r89 = load i64, ptr %r, align 4
  %call90 = call i64 @_fe25519_w_get(i64 %r89, i64 2)
  %call91 = call i64 @__vela_crypto_adc(i64 %call90, i64 0, i64 %call86, i64 %call)
  %call92 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %r93 = load i64, ptr %r, align 4
  %call94 = call i64 @_fe25519_w_set(i64 %r93, i64 2, i64 %call91)
  %r95 = load i64, ptr %r, align 4
  %call96 = call i64 @_fe25519_w_get(i64 %r95, i64 3)
  %call97 = call i64 @__vela_crypto_adc(i64 %call96, i64 0, i64 %call92, i64 %call)
  %call98 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %r99 = load i64, ptr %r, align 4
  %call100 = call i64 @_fe25519_w_set(i64 %r99, i64 3, i64 %call97)
  %ne = icmp ne i64 %call98, 0
  %ne.i64 = zext i1 %ne to i64
  %cond101 = trunc i64 %ne.i64 to i1
  br i1 %cond101, label %then, label %else

then:                                             ; preds = %while.end54
  %r102 = load i64, ptr %r, align 4
  %call103 = call i64 @_fe25519_w_get(i64 %r102, i64 0)
  %call104 = call i64 @__vela_crypto_adc(i64 %call103, i64 38, i64 0, i64 %call)
  %r105 = load i64, ptr %r, align 4
  %call106 = call i64 @_fe25519_w_set(i64 %r105, i64 0, i64 %call104)
  br label %merge

else:                                             ; preds = %while.end54
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call106, %then ], [ 0, %else ]
  %r107 = load i64, ptr %r, align 4
  %call108 = call i64 @_fe25519_w_get(i64 %r107, i64 0)
  %call109 = call i64 @__vela_crypto_sbb(i64 %call108, i64 -19, i64 0, i64 %call)
  %call110 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %r111 = load i64, ptr %r, align 4
  %call112 = call i64 @_fe25519_w_get(i64 %r111, i64 1)
  %call113 = call i64 @__vela_crypto_sbb(i64 %call112, i64 -1, i64 %call110, i64 %call)
  %call114 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %r115 = load i64, ptr %r, align 4
  %call116 = call i64 @_fe25519_w_get(i64 %r115, i64 2)
  %call117 = call i64 @__vela_crypto_sbb(i64 %call116, i64 -1, i64 %call114, i64 %call)
  %call118 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %r119 = load i64, ptr %r, align 4
  %call120 = call i64 @_fe25519_w_get(i64 %r119, i64 3)
  %call121 = call i64 @__vela_crypto_sbb(i64 %call120, i64 9223372036854775807, i64 %call118, i64 %call)
  %call122 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %r123 = load i64, ptr %r, align 4
  %r124 = load i64, ptr %r, align 4
  %call125 = call i64 @_fe25519_w_get(i64 %r124, i64 0)
  %call126 = call i64 @__vela_crypto_ct_select(i64 %call122, i64 %call125, i64 %call109)
  %call127 = call i64 @_fe25519_w_set(i64 %r123, i64 0, i64 %call126)
  %r128 = load i64, ptr %r, align 4
  %r129 = load i64, ptr %r, align 4
  %call130 = call i64 @_fe25519_w_get(i64 %r129, i64 1)
  %call131 = call i64 @__vela_crypto_ct_select(i64 %call122, i64 %call130, i64 %call113)
  %call132 = call i64 @_fe25519_w_set(i64 %r128, i64 1, i64 %call131)
  %r133 = load i64, ptr %r, align 4
  %r134 = load i64, ptr %r, align 4
  %call135 = call i64 @_fe25519_w_get(i64 %r134, i64 2)
  %call136 = call i64 @__vela_crypto_ct_select(i64 %call122, i64 %call135, i64 %call117)
  %call137 = call i64 @_fe25519_w_set(i64 %r133, i64 2, i64 %call136)
  %r138 = load i64, ptr %r, align 4
  %r139 = load i64, ptr %r, align 4
  %call140 = call i64 @_fe25519_w_get(i64 %r139, i64 3)
  %call141 = call i64 @__vela_crypto_ct_select(i64 %call122, i64 %call140, i64 %call121)
  %call142 = call i64 @_fe25519_w_set(i64 %r138, i64 3, i64 %call141)
  %call143 = call i64 @free(i64 %call)
  %call144 = call i64 @free(i64 %call1)
  ret i64 0
}

define i64 @crypto_fe25519_sq(i64 %0, i64 %1) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %r1 = load i64, ptr %r, align 4
  %a2 = load i64, ptr %a, align 4
  %a3 = load i64, ptr %a, align 4
  %call = call i64 @crypto_fe25519_mul(i64 %r1, i64 %a2, i64 %a3)
  ret i64 0
}

define i64 @crypto_fe25519_inv(i64 %0, i64 %1) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %call = call i64 @_fe25519_alloc()
  %a1 = load i64, ptr %a, align 4
  %call2 = call i64 @_fe25519_copy(i64 %call, i64 %a1)
  %call3 = call i64 @_fe25519_alloc()
  %call4 = call i64 @_fe25519_set4(i64 %call3, i64 1, i64 0, i64 0, i64 0)
  %call5 = call i64 @_fe25519_alloc()
  %bits = alloca i64, align 8
  store i64 -21, ptr %bits, align 4
  %bit_idx = alloca i64, align 8
  store i64 0, ptr %bit_idx, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge, %entry
  %bit_idx6 = load i64, ptr %bit_idx, align 4
  %lt = icmp slt i64 %bit_idx6, 64
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %bits7 = load i64, ptr %bits, align 4
  %and = and i64 %bits7, 1
  %eq = icmp eq i64 %and, 1
  %eq.i64 = zext i1 %eq to i64
  %cond8 = trunc i64 %eq.i64 to i1
  br i1 %cond8, label %then, label %else

while.end:                                        ; preds = %while.cond
  store i64 -1, ptr %bits, align 4
  store i64 0, ptr %bit_idx, align 4
  br label %while.cond16

then:                                             ; preds = %while.body
  %call9 = call i64 @crypto_fe25519_mul(i64 %call5, i64 %call3, i64 %call)
  %call10 = call i64 @_fe25519_copy(i64 %call3, i64 %call5)
  br label %merge

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ]
  %call11 = call i64 @crypto_fe25519_sq(i64 %call5, i64 %call)
  %call12 = call i64 @_fe25519_copy(i64 %call, i64 %call5)
  %bits13 = load i64, ptr %bits, align 4
  %call14 = call i64 @__vela_crypto_lshr(i64 %bits13, i64 1)
  store i64 %call14, ptr %bits, align 4
  %bit_idx15 = load i64, ptr %bit_idx, align 4
  %add = add i64 %bit_idx15, 1
  store i64 %add, ptr %bit_idx, align 4
  br label %while.cond

while.cond16:                                     ; preds = %merge30, %while.end
  %bit_idx19 = load i64, ptr %bit_idx, align 4
  %lt20 = icmp slt i64 %bit_idx19, 64
  %lt.i6421 = zext i1 %lt20 to i64
  %cond22 = trunc i64 %lt.i6421 to i1
  br i1 %cond22, label %while.body17, label %while.end18

while.body17:                                     ; preds = %while.cond16
  %bits23 = load i64, ptr %bits, align 4
  %and24 = and i64 %bits23, 1
  %eq25 = icmp eq i64 %and24, 1
  %eq.i6426 = zext i1 %eq25 to i64
  %cond27 = trunc i64 %eq.i6426 to i1
  br i1 %cond27, label %then28, label %else29

while.end18:                                      ; preds = %while.cond16
  store i64 -1, ptr %bits, align 4
  store i64 0, ptr %bit_idx, align 4
  br label %while.cond40

then28:                                           ; preds = %while.body17
  %call31 = call i64 @crypto_fe25519_mul(i64 %call5, i64 %call3, i64 %call)
  %call32 = call i64 @_fe25519_copy(i64 %call3, i64 %call5)
  br label %merge30

else29:                                           ; preds = %while.body17
  br label %merge30

merge30:                                          ; preds = %else29, %then28
  %ifval33 = phi i64 [ %call32, %then28 ], [ 0, %else29 ]
  %call34 = call i64 @crypto_fe25519_sq(i64 %call5, i64 %call)
  %call35 = call i64 @_fe25519_copy(i64 %call, i64 %call5)
  %bits36 = load i64, ptr %bits, align 4
  %call37 = call i64 @__vela_crypto_lshr(i64 %bits36, i64 1)
  store i64 %call37, ptr %bits, align 4
  %bit_idx38 = load i64, ptr %bit_idx, align 4
  %add39 = add i64 %bit_idx38, 1
  store i64 %add39, ptr %bit_idx, align 4
  br label %while.cond16

while.cond40:                                     ; preds = %merge54, %while.end18
  %bit_idx43 = load i64, ptr %bit_idx, align 4
  %lt44 = icmp slt i64 %bit_idx43, 64
  %lt.i6445 = zext i1 %lt44 to i64
  %cond46 = trunc i64 %lt.i6445 to i1
  br i1 %cond46, label %while.body41, label %while.end42

while.body41:                                     ; preds = %while.cond40
  %bits47 = load i64, ptr %bits, align 4
  %and48 = and i64 %bits47, 1
  %eq49 = icmp eq i64 %and48, 1
  %eq.i6450 = zext i1 %eq49 to i64
  %cond51 = trunc i64 %eq.i6450 to i1
  br i1 %cond51, label %then52, label %else53

while.end42:                                      ; preds = %while.cond40
  store i64 9223372036854775807, ptr %bits, align 4
  store i64 0, ptr %bit_idx, align 4
  br label %while.cond64

then52:                                           ; preds = %while.body41
  %call55 = call i64 @crypto_fe25519_mul(i64 %call5, i64 %call3, i64 %call)
  %call56 = call i64 @_fe25519_copy(i64 %call3, i64 %call5)
  br label %merge54

else53:                                           ; preds = %while.body41
  br label %merge54

merge54:                                          ; preds = %else53, %then52
  %ifval57 = phi i64 [ %call56, %then52 ], [ 0, %else53 ]
  %call58 = call i64 @crypto_fe25519_sq(i64 %call5, i64 %call)
  %call59 = call i64 @_fe25519_copy(i64 %call, i64 %call5)
  %bits60 = load i64, ptr %bits, align 4
  %call61 = call i64 @__vela_crypto_lshr(i64 %bits60, i64 1)
  store i64 %call61, ptr %bits, align 4
  %bit_idx62 = load i64, ptr %bit_idx, align 4
  %add63 = add i64 %bit_idx62, 1
  store i64 %add63, ptr %bit_idx, align 4
  br label %while.cond40

while.cond64:                                     ; preds = %merge78, %while.end42
  %bit_idx67 = load i64, ptr %bit_idx, align 4
  %lt68 = icmp slt i64 %bit_idx67, 63
  %lt.i6469 = zext i1 %lt68 to i64
  %cond70 = trunc i64 %lt.i6469 to i1
  br i1 %cond70, label %while.body65, label %while.end66

while.body65:                                     ; preds = %while.cond64
  %bits71 = load i64, ptr %bits, align 4
  %and72 = and i64 %bits71, 1
  %eq73 = icmp eq i64 %and72, 1
  %eq.i6474 = zext i1 %eq73 to i64
  %cond75 = trunc i64 %eq.i6474 to i1
  br i1 %cond75, label %then76, label %else77

while.end66:                                      ; preds = %while.cond64
  %r88 = load i64, ptr %r, align 4
  %call89 = call i64 @_fe25519_copy(i64 %r88, i64 %call3)
  %call90 = call i64 @free(i64 %call)
  %call91 = call i64 @free(i64 %call3)
  %call92 = call i64 @free(i64 %call5)
  ret i64 0

then76:                                           ; preds = %while.body65
  %call79 = call i64 @crypto_fe25519_mul(i64 %call5, i64 %call3, i64 %call)
  %call80 = call i64 @_fe25519_copy(i64 %call3, i64 %call5)
  br label %merge78

else77:                                           ; preds = %while.body65
  br label %merge78

merge78:                                          ; preds = %else77, %then76
  %ifval81 = phi i64 [ %call80, %then76 ], [ 0, %else77 ]
  %call82 = call i64 @crypto_fe25519_sq(i64 %call5, i64 %call)
  %call83 = call i64 @_fe25519_copy(i64 %call, i64 %call5)
  %bits84 = load i64, ptr %bits, align 4
  %call85 = call i64 @__vela_crypto_lshr(i64 %bits84, i64 1)
  store i64 %call85, ptr %bits, align 4
  %bit_idx86 = load i64, ptr %bit_idx, align 4
  %add87 = add i64 %bit_idx86, 1
  store i64 %add87, ptr %bit_idx, align 4
  br label %while.cond64
}
