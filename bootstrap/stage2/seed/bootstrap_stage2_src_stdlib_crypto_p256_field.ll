; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/p256_field.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/p256_field.vl"
target triple = "arm64-apple-darwin24.6.0"

@_P256_P0 = constant i64 -1
@_P256_P1 = constant i64 4294967295
@_P256_P2 = constant i64 0
@_P256_P3 = constant i64 -4294967295
@_P256_K0 = constant i64 1

declare i64 @calloc(i64, i64)

declare i64 @free(i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

declare i64 @__vela_crypto_umul_hi(i64, i64)

declare i64 @__vela_crypto_adc(i64, i64, i64, i64)

declare i64 @__vela_crypto_sbb(i64, i64, i64, i64)

declare i64 @__vela_crypto_lshr(i64, i64)

declare i64 @__vela_crypto_ct_select(i64, i64, i64)

define internal i64 @_p256_fe_set(i64 %0, i64 %1, i64 %2) {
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

define i64 @crypto_p256_fe_get(i64 %0, i64 %1) {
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

define i64 @crypto_p256_fe_alloc() {
entry:
  %call = call i64 @calloc(i64 4, i64 8)
  ret i64 %call
}

define i64 @crypto_p256_fe_copy(i64 %0, i64 %1) {
entry:
  %dst = alloca i64, align 8
  store i64 %0, ptr %dst, align 4
  %src = alloca i64, align 8
  store i64 %1, ptr %src, align 4
  %dst1 = load i64, ptr %dst, align 4
  %src2 = load i64, ptr %src, align 4
  %call = call i64 @crypto_p256_fe_get(i64 %src2, i64 0)
  %call3 = call i64 @_p256_fe_set(i64 %dst1, i64 0, i64 %call)
  %dst4 = load i64, ptr %dst, align 4
  %src5 = load i64, ptr %src, align 4
  %call6 = call i64 @crypto_p256_fe_get(i64 %src5, i64 1)
  %call7 = call i64 @_p256_fe_set(i64 %dst4, i64 1, i64 %call6)
  %dst8 = load i64, ptr %dst, align 4
  %src9 = load i64, ptr %src, align 4
  %call10 = call i64 @crypto_p256_fe_get(i64 %src9, i64 2)
  %call11 = call i64 @_p256_fe_set(i64 %dst8, i64 2, i64 %call10)
  %dst12 = load i64, ptr %dst, align 4
  %src13 = load i64, ptr %src, align 4
  %call14 = call i64 @crypto_p256_fe_get(i64 %src13, i64 3)
  %call15 = call i64 @_p256_fe_set(i64 %dst12, i64 3, i64 %call14)
  ret i64 0
}

define i64 @crypto_p256_fe_set4(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) {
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
  %call = call i64 @_p256_fe_set(i64 %fe1, i64 0, i64 %v02)
  %fe3 = load i64, ptr %fe, align 4
  %v14 = load i64, ptr %v1, align 4
  %call5 = call i64 @_p256_fe_set(i64 %fe3, i64 1, i64 %v14)
  %fe6 = load i64, ptr %fe, align 4
  %v27 = load i64, ptr %v2, align 4
  %call8 = call i64 @_p256_fe_set(i64 %fe6, i64 2, i64 %v27)
  %fe9 = load i64, ptr %fe, align 4
  %v310 = load i64, ptr %v3, align 4
  %call11 = call i64 @_p256_fe_set(i64 %fe9, i64 3, i64 %v310)
  ret i64 0
}

define i64 @crypto_p256_fe_eq(i64 %0, i64 %1) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @crypto_p256_fe_get(i64 %a1, i64 0)
  %b2 = load i64, ptr %b, align 4
  %call3 = call i64 @crypto_p256_fe_get(i64 %b2, i64 0)
  %xor = xor i64 %call, %call3
  %a4 = load i64, ptr %a, align 4
  %call5 = call i64 @crypto_p256_fe_get(i64 %a4, i64 1)
  %b6 = load i64, ptr %b, align 4
  %call7 = call i64 @crypto_p256_fe_get(i64 %b6, i64 1)
  %xor8 = xor i64 %call5, %call7
  %a9 = load i64, ptr %a, align 4
  %call10 = call i64 @crypto_p256_fe_get(i64 %a9, i64 2)
  %b11 = load i64, ptr %b, align 4
  %call12 = call i64 @crypto_p256_fe_get(i64 %b11, i64 2)
  %xor13 = xor i64 %call10, %call12
  %a14 = load i64, ptr %a, align 4
  %call15 = call i64 @crypto_p256_fe_get(i64 %a14, i64 3)
  %b16 = load i64, ptr %b, align 4
  %call17 = call i64 @crypto_p256_fe_get(i64 %b16, i64 3)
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

define i64 @crypto_p256_fe_is_zero(i64 %0) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @crypto_p256_fe_get(i64 %a1, i64 0)
  %a2 = load i64, ptr %a, align 4
  %call3 = call i64 @crypto_p256_fe_get(i64 %a2, i64 1)
  %or = or i64 %call, %call3
  %a4 = load i64, ptr %a, align 4
  %call5 = call i64 @crypto_p256_fe_get(i64 %a4, i64 2)
  %or6 = or i64 %or, %call5
  %a7 = load i64, ptr %a, align 4
  %call8 = call i64 @crypto_p256_fe_get(i64 %a7, i64 3)
  %or9 = or i64 %or6, %call8
  %eq = icmp eq i64 %or9, 0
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

define i64 @crypto_p256_field_add(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %2, ptr %b, align 4
  %call = call i64 @calloc(i64 1, i64 8)
  %a1 = load i64, ptr %a, align 4
  %call2 = call i64 @crypto_p256_fe_get(i64 %a1, i64 0)
  %b3 = load i64, ptr %b, align 4
  %call4 = call i64 @crypto_p256_fe_get(i64 %b3, i64 0)
  %call5 = call i64 @__vela_crypto_adc(i64 %call2, i64 %call4, i64 0, i64 %call)
  %call6 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %a7 = load i64, ptr %a, align 4
  %call8 = call i64 @crypto_p256_fe_get(i64 %a7, i64 1)
  %b9 = load i64, ptr %b, align 4
  %call10 = call i64 @crypto_p256_fe_get(i64 %b9, i64 1)
  %call11 = call i64 @__vela_crypto_adc(i64 %call8, i64 %call10, i64 %call6, i64 %call)
  %call12 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %a13 = load i64, ptr %a, align 4
  %call14 = call i64 @crypto_p256_fe_get(i64 %a13, i64 2)
  %b15 = load i64, ptr %b, align 4
  %call16 = call i64 @crypto_p256_fe_get(i64 %b15, i64 2)
  %call17 = call i64 @__vela_crypto_adc(i64 %call14, i64 %call16, i64 %call12, i64 %call)
  %call18 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %a19 = load i64, ptr %a, align 4
  %call20 = call i64 @crypto_p256_fe_get(i64 %a19, i64 3)
  %b21 = load i64, ptr %b, align 4
  %call22 = call i64 @crypto_p256_fe_get(i64 %b21, i64 3)
  %call23 = call i64 @__vela_crypto_adc(i64 %call20, i64 %call22, i64 %call18, i64 %call)
  %call24 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call25 = call i64 @__vela_crypto_sbb(i64 %call5, i64 -1, i64 0, i64 %call)
  %call26 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call27 = call i64 @__vela_crypto_sbb(i64 %call11, i64 4294967295, i64 %call26, i64 %call)
  %call28 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call29 = call i64 @__vela_crypto_sbb(i64 %call17, i64 0, i64 %call28, i64 %call)
  %call30 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call31 = call i64 @__vela_crypto_sbb(i64 %call23, i64 -4294967295, i64 %call30, i64 %call)
  %call32 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %sub = sub i64 1, %call24
  %and = and i64 %call32, %sub
  %r33 = load i64, ptr %r, align 4
  %call34 = call i64 @__vela_crypto_ct_select(i64 %and, i64 %call5, i64 %call25)
  %call35 = call i64 @_p256_fe_set(i64 %r33, i64 0, i64 %call34)
  %r36 = load i64, ptr %r, align 4
  %call37 = call i64 @__vela_crypto_ct_select(i64 %and, i64 %call11, i64 %call27)
  %call38 = call i64 @_p256_fe_set(i64 %r36, i64 1, i64 %call37)
  %r39 = load i64, ptr %r, align 4
  %call40 = call i64 @__vela_crypto_ct_select(i64 %and, i64 %call17, i64 %call29)
  %call41 = call i64 @_p256_fe_set(i64 %r39, i64 2, i64 %call40)
  %r42 = load i64, ptr %r, align 4
  %call43 = call i64 @__vela_crypto_ct_select(i64 %and, i64 %call23, i64 %call31)
  %call44 = call i64 @_p256_fe_set(i64 %r42, i64 3, i64 %call43)
  %call45 = call i64 @free(i64 %call)
  ret i64 0
}

define i64 @crypto_p256_field_sub(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %2, ptr %b, align 4
  %call = call i64 @calloc(i64 1, i64 8)
  %a1 = load i64, ptr %a, align 4
  %call2 = call i64 @crypto_p256_fe_get(i64 %a1, i64 0)
  %b3 = load i64, ptr %b, align 4
  %call4 = call i64 @crypto_p256_fe_get(i64 %b3, i64 0)
  %call5 = call i64 @__vela_crypto_sbb(i64 %call2, i64 %call4, i64 0, i64 %call)
  %call6 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %a7 = load i64, ptr %a, align 4
  %call8 = call i64 @crypto_p256_fe_get(i64 %a7, i64 1)
  %b9 = load i64, ptr %b, align 4
  %call10 = call i64 @crypto_p256_fe_get(i64 %b9, i64 1)
  %call11 = call i64 @__vela_crypto_sbb(i64 %call8, i64 %call10, i64 %call6, i64 %call)
  %call12 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %a13 = load i64, ptr %a, align 4
  %call14 = call i64 @crypto_p256_fe_get(i64 %a13, i64 2)
  %b15 = load i64, ptr %b, align 4
  %call16 = call i64 @crypto_p256_fe_get(i64 %b15, i64 2)
  %call17 = call i64 @__vela_crypto_sbb(i64 %call14, i64 %call16, i64 %call12, i64 %call)
  %call18 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %a19 = load i64, ptr %a, align 4
  %call20 = call i64 @crypto_p256_fe_get(i64 %a19, i64 3)
  %b21 = load i64, ptr %b, align 4
  %call22 = call i64 @crypto_p256_fe_get(i64 %b21, i64 3)
  %call23 = call i64 @__vela_crypto_sbb(i64 %call20, i64 %call22, i64 %call18, i64 %call)
  %call24 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call25 = call i64 @__vela_crypto_adc(i64 %call5, i64 -1, i64 0, i64 %call)
  %call26 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call27 = call i64 @__vela_crypto_adc(i64 %call11, i64 4294967295, i64 %call26, i64 %call)
  %call28 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call29 = call i64 @__vela_crypto_adc(i64 %call17, i64 0, i64 %call28, i64 %call)
  %call30 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call31 = call i64 @__vela_crypto_adc(i64 %call23, i64 -4294967295, i64 %call30, i64 %call)
  %r32 = load i64, ptr %r, align 4
  %call33 = call i64 @__vela_crypto_ct_select(i64 %call24, i64 %call25, i64 %call5)
  %call34 = call i64 @_p256_fe_set(i64 %r32, i64 0, i64 %call33)
  %r35 = load i64, ptr %r, align 4
  %call36 = call i64 @__vela_crypto_ct_select(i64 %call24, i64 %call27, i64 %call11)
  %call37 = call i64 @_p256_fe_set(i64 %r35, i64 1, i64 %call36)
  %r38 = load i64, ptr %r, align 4
  %call39 = call i64 @__vela_crypto_ct_select(i64 %call24, i64 %call29, i64 %call17)
  %call40 = call i64 @_p256_fe_set(i64 %r38, i64 2, i64 %call39)
  %r41 = load i64, ptr %r, align 4
  %call42 = call i64 @__vela_crypto_ct_select(i64 %call24, i64 %call31, i64 %call23)
  %call43 = call i64 @_p256_fe_set(i64 %r41, i64 3, i64 %call42)
  %call44 = call i64 @free(i64 %call)
  ret i64 0
}

define i64 @crypto_p256_field_mul(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %2, ptr %b, align 4
  %call = call i64 @calloc(i64 1, i64 8)
  %call1 = call i64 @calloc(i64 6, i64 8)
  %round = alloca i64, align 8
  store i64 0, ptr %round, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.end8, %entry
  %round2 = load i64, ptr %round, align 4
  %lt = icmp slt i64 %round2, 4
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %a3 = load i64, ptr %a, align 4
  %round4 = load i64, ptr %round, align 4
  %call5 = call i64 @crypto_p256_fe_get(i64 %a3, i64 %round4)
  %carry_lo = alloca i64, align 8
  store i64 0, ptr %carry_lo, align 4
  %carry_hi = alloca i64, align 8
  store i64 0, ptr %carry_hi, align 4
  %j = alloca i64, align 8
  store i64 0, ptr %j, align 4
  br label %while.cond6

while.end:                                        ; preds = %while.cond
  %call80 = call i64 @crypto_p256_fe_get(i64 %call1, i64 0)
  %call81 = call i64 @__vela_crypto_sbb(i64 %call80, i64 -1, i64 0, i64 %call)
  %call82 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call83 = call i64 @crypto_p256_fe_get(i64 %call1, i64 1)
  %call84 = call i64 @__vela_crypto_sbb(i64 %call83, i64 4294967295, i64 %call82, i64 %call)
  %call85 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call86 = call i64 @crypto_p256_fe_get(i64 %call1, i64 2)
  %call87 = call i64 @__vela_crypto_sbb(i64 %call86, i64 0, i64 %call85, i64 %call)
  %call88 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call89 = call i64 @crypto_p256_fe_get(i64 %call1, i64 3)
  %call90 = call i64 @__vela_crypto_sbb(i64 %call89, i64 -4294967295, i64 %call88, i64 %call)
  %call91 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %call92 = call i64 @crypto_p256_fe_get(i64 %call1, i64 4)
  %call93 = call i64 @__vela_crypto_sbb(i64 %call92, i64 0, i64 %call91, i64 %call)
  %call94 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %r95 = load i64, ptr %r, align 4
  %call96 = call i64 @crypto_p256_fe_get(i64 %call1, i64 0)
  %call97 = call i64 @__vela_crypto_ct_select(i64 %call94, i64 %call96, i64 %call81)
  %call98 = call i64 @_p256_fe_set(i64 %r95, i64 0, i64 %call97)
  %r99 = load i64, ptr %r, align 4
  %call100 = call i64 @crypto_p256_fe_get(i64 %call1, i64 1)
  %call101 = call i64 @__vela_crypto_ct_select(i64 %call94, i64 %call100, i64 %call84)
  %call102 = call i64 @_p256_fe_set(i64 %r99, i64 1, i64 %call101)
  %r103 = load i64, ptr %r, align 4
  %call104 = call i64 @crypto_p256_fe_get(i64 %call1, i64 2)
  %call105 = call i64 @__vela_crypto_ct_select(i64 %call94, i64 %call104, i64 %call87)
  %call106 = call i64 @_p256_fe_set(i64 %r103, i64 2, i64 %call105)
  %r107 = load i64, ptr %r, align 4
  %call108 = call i64 @crypto_p256_fe_get(i64 %call1, i64 3)
  %call109 = call i64 @__vela_crypto_ct_select(i64 %call94, i64 %call108, i64 %call90)
  %call110 = call i64 @_p256_fe_set(i64 %r107, i64 3, i64 %call109)
  %call111 = call i64 @free(i64 %call)
  %call112 = call i64 @free(i64 %call1)
  ret i64 0

while.cond6:                                      ; preds = %while.body7, %while.body
  %j9 = load i64, ptr %j, align 4
  %lt10 = icmp slt i64 %j9, 4
  %lt.i6411 = zext i1 %lt10 to i64
  %cond12 = trunc i64 %lt.i6411 to i1
  br i1 %cond12, label %while.body7, label %while.end8

while.body7:                                      ; preds = %while.cond6
  %b13 = load i64, ptr %b, align 4
  %j14 = load i64, ptr %j, align 4
  %call15 = call i64 @crypto_p256_fe_get(i64 %b13, i64 %j14)
  %mul = mul i64 %call5, %call15
  %call16 = call i64 @__vela_crypto_umul_hi(i64 %call5, i64 %call15)
  %j17 = load i64, ptr %j, align 4
  %call18 = call i64 @crypto_p256_fe_get(i64 %call1, i64 %j17)
  %carry_lo19 = load i64, ptr %carry_lo, align 4
  %call20 = call i64 @__vela_crypto_adc(i64 %call18, i64 %mul, i64 %carry_lo19, i64 %call)
  %call21 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %j22 = load i64, ptr %j, align 4
  %call23 = call i64 @_p256_fe_set(i64 %call1, i64 %j22, i64 %call20)
  %carry_hi24 = load i64, ptr %carry_hi, align 4
  %call25 = call i64 @__vela_crypto_adc(i64 %call16, i64 %call21, i64 %carry_hi24, i64 %call)
  store i64 %call25, ptr %carry_lo, align 4
  %call26 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  store i64 %call26, ptr %carry_hi, align 4
  %j27 = load i64, ptr %j, align 4
  %add = add i64 %j27, 1
  store i64 %add, ptr %j, align 4
  br label %while.cond6

while.end8:                                       ; preds = %while.cond6
  %call28 = call i64 @crypto_p256_fe_get(i64 %call1, i64 4)
  %carry_lo29 = load i64, ptr %carry_lo, align 4
  %call30 = call i64 @__vela_crypto_adc(i64 %call28, i64 %carry_lo29, i64 0, i64 %call)
  %call31 = call i64 @_p256_fe_set(i64 %call1, i64 4, i64 %call30)
  %call32 = call i64 @crypto_p256_fe_get(i64 %call1, i64 5)
  %carry_hi33 = load i64, ptr %carry_hi, align 4
  %add34 = add i64 %call32, %carry_hi33
  %call35 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %add36 = add i64 %add34, %call35
  %call37 = call i64 @_p256_fe_set(i64 %call1, i64 5, i64 %add36)
  %call38 = call i64 @crypto_p256_fe_get(i64 %call1, i64 0)
  %mul39 = mul i64 %call38, -1
  %call40 = call i64 @__vela_crypto_umul_hi(i64 %call38, i64 -1)
  %call41 = call i64 @crypto_p256_fe_get(i64 %call1, i64 0)
  %call42 = call i64 @__vela_crypto_adc(i64 %call41, i64 %mul39, i64 0, i64 %call)
  %mc = alloca i64, align 8
  %call43 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  store i64 %call43, ptr %mc, align 4
  %mc44 = load i64, ptr %mc, align 4
  %add45 = add i64 %mc44, %call40
  store i64 %add45, ptr %mc, align 4
  %mul46 = mul i64 %call38, 4294967295
  %call47 = call i64 @__vela_crypto_umul_hi(i64 %call38, i64 4294967295)
  %call48 = call i64 @crypto_p256_fe_get(i64 %call1, i64 1)
  %mc49 = load i64, ptr %mc, align 4
  %call50 = call i64 @__vela_crypto_adc(i64 %call48, i64 %mul46, i64 %mc49, i64 %call)
  %call51 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  store i64 %call51, ptr %mc, align 4
  %mc52 = load i64, ptr %mc, align 4
  %add53 = add i64 %mc52, %call47
  store i64 %add53, ptr %mc, align 4
  %call54 = call i64 @_p256_fe_set(i64 %call1, i64 0, i64 %call50)
  %call55 = call i64 @crypto_p256_fe_get(i64 %call1, i64 2)
  %mc56 = load i64, ptr %mc, align 4
  %call57 = call i64 @__vela_crypto_adc(i64 %call55, i64 0, i64 %mc56, i64 %call)
  %call58 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  store i64 %call58, ptr %mc, align 4
  %call59 = call i64 @_p256_fe_set(i64 %call1, i64 1, i64 %call57)
  %mul60 = mul i64 %call38, -4294967295
  %call61 = call i64 @__vela_crypto_umul_hi(i64 %call38, i64 -4294967295)
  %call62 = call i64 @crypto_p256_fe_get(i64 %call1, i64 3)
  %mc63 = load i64, ptr %mc, align 4
  %call64 = call i64 @__vela_crypto_adc(i64 %call62, i64 %mul60, i64 %mc63, i64 %call)
  %call65 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  store i64 %call65, ptr %mc, align 4
  %mc66 = load i64, ptr %mc, align 4
  %add67 = add i64 %mc66, %call61
  store i64 %add67, ptr %mc, align 4
  %call68 = call i64 @_p256_fe_set(i64 %call1, i64 2, i64 %call64)
  %call69 = call i64 @crypto_p256_fe_get(i64 %call1, i64 4)
  %mc70 = load i64, ptr %mc, align 4
  %call71 = call i64 @__vela_crypto_adc(i64 %call69, i64 %mc70, i64 0, i64 %call)
  %call72 = call i64 @_p256_fe_set(i64 %call1, i64 3, i64 %call71)
  %call73 = call i64 @crypto_p256_fe_get(i64 %call1, i64 5)
  %call74 = call i64 @__vela_atomic_load_u64(i64 %call, i64 0)
  %add75 = add i64 %call73, %call74
  %call76 = call i64 @_p256_fe_set(i64 %call1, i64 4, i64 %add75)
  %call77 = call i64 @_p256_fe_set(i64 %call1, i64 5, i64 0)
  %round78 = load i64, ptr %round, align 4
  %add79 = add i64 %round78, 1
  store i64 %add79, ptr %round, align 4
  br label %while.cond
}

define i64 @crypto_p256_field_sqr(i64 %0, i64 %1) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %r1 = load i64, ptr %r, align 4
  %a2 = load i64, ptr %a, align 4
  %a3 = load i64, ptr %a, align 4
  %call = call i64 @crypto_p256_field_mul(i64 %r1, i64 %a2, i64 %a3)
  ret i64 0
}

define i64 @crypto_p256_field_from_mont(i64 %0, i64 %1) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %call = call i64 @crypto_p256_fe_alloc()
  %call1 = call i64 @crypto_p256_fe_set4(i64 %call, i64 1, i64 0, i64 0, i64 0)
  %r2 = load i64, ptr %r, align 4
  %a3 = load i64, ptr %a, align 4
  %call4 = call i64 @crypto_p256_field_mul(i64 %r2, i64 %a3, i64 %call)
  %call5 = call i64 @free(i64 %call)
  ret i64 0
}

define i64 @crypto_p256_field_to_mont(i64 %0, i64 %1) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %call = call i64 @crypto_p256_fe_alloc()
  %call1 = call i64 @crypto_p256_fe_set4(i64 %call, i64 3, i64 -17179869185, i64 -2, i64 21474836477)
  %r2 = load i64, ptr %r, align 4
  %a3 = load i64, ptr %a, align 4
  %call4 = call i64 @crypto_p256_field_mul(i64 %r2, i64 %a3, i64 %call)
  %call5 = call i64 @free(i64 %call)
  ret i64 0
}

define i64 @crypto_p256_field_inv(i64 %0, i64 %1) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %call = call i64 @crypto_p256_fe_alloc()
  %call1 = call i64 @crypto_p256_fe_set4(i64 %call, i64 1, i64 -4294967296, i64 -1, i64 4294967294)
  %call2 = call i64 @crypto_p256_fe_alloc()
  %bit = alloca i64, align 8
  store i64 63, ptr %bit, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge16, %entry
  %bit3 = load i64, ptr %bit, align 4
  %ge = icmp sge i64 %bit3, 0
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %call4 = call i64 @crypto_p256_field_sqr(i64 %call2, i64 %call)
  %bit5 = load i64, ptr %bit, align 4
  %call6 = call i64 @__vela_crypto_lshr(i64 -4294967295, i64 %bit5)
  %call7 = call i64 @__vela_crypto_lshr(i64 %call6, i64 1)
  %mul = mul i64 %call7, 2
  %sub = sub i64 %call6, %mul
  %eq = icmp eq i64 %sub, 1
  %eq.i64 = zext i1 %eq to i64
  %cond8 = trunc i64 %eq.i64 to i1
  br i1 %cond8, label %then, label %else

while.end:                                        ; preds = %while.cond
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond25

then:                                             ; preds = %while.body
  %a9 = load i64, ptr %a, align 4
  %call10 = call i64 @crypto_p256_field_mul(i64 %call, i64 %call2, i64 %a9)
  br label %merge

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ]
  %eq11 = icmp eq i64 %sub, 0
  %eq.i6412 = zext i1 %eq11 to i64
  %cond13 = trunc i64 %eq.i6412 to i1
  br i1 %cond13, label %then14, label %else15

then14:                                           ; preds = %merge
  %call17 = call i64 @crypto_p256_fe_get(i64 %call2, i64 0)
  %call18 = call i64 @crypto_p256_fe_get(i64 %call2, i64 1)
  %call19 = call i64 @crypto_p256_fe_get(i64 %call2, i64 2)
  %call20 = call i64 @crypto_p256_fe_get(i64 %call2, i64 3)
  %call21 = call i64 @crypto_p256_fe_set4(i64 %call, i64 %call17, i64 %call18, i64 %call19, i64 %call20)
  br label %merge16

else15:                                           ; preds = %merge
  br label %merge16

merge16:                                          ; preds = %else15, %then14
  %ifval22 = phi i64 [ %call21, %then14 ], [ 0, %else15 ]
  %bit23 = load i64, ptr %bit, align 4
  %sub24 = sub i64 %bit23, 1
  store i64 %sub24, ptr %bit, align 4
  br label %while.cond

while.cond25:                                     ; preds = %while.body26, %while.end
  %i28 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i28, 64
  %lt.i64 = zext i1 %lt to i64
  %cond29 = trunc i64 %lt.i64 to i1
  br i1 %cond29, label %while.body26, label %while.end27

while.body26:                                     ; preds = %while.cond25
  %call30 = call i64 @crypto_p256_field_sqr(i64 %call2, i64 %call)
  %call31 = call i64 @crypto_p256_fe_get(i64 %call2, i64 0)
  %call32 = call i64 @crypto_p256_fe_get(i64 %call2, i64 1)
  %call33 = call i64 @crypto_p256_fe_get(i64 %call2, i64 2)
  %call34 = call i64 @crypto_p256_fe_get(i64 %call2, i64 3)
  %call35 = call i64 @crypto_p256_fe_set4(i64 %call, i64 %call31, i64 %call32, i64 %call33, i64 %call34)
  %i36 = load i64, ptr %i, align 4
  %add = add i64 %i36, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond25

while.end27:                                      ; preds = %while.cond25
  store i64 63, ptr %bit, align 4
  br label %while.cond37

while.cond37:                                     ; preds = %merge64, %while.end27
  %bit40 = load i64, ptr %bit, align 4
  %ge41 = icmp sge i64 %bit40, 0
  %ge.i6442 = zext i1 %ge41 to i64
  %cond43 = trunc i64 %ge.i6442 to i1
  br i1 %cond43, label %while.body38, label %while.end39

while.body38:                                     ; preds = %while.cond37
  %call44 = call i64 @crypto_p256_field_sqr(i64 %call2, i64 %call)
  %bit45 = load i64, ptr %bit, align 4
  %call46 = call i64 @__vela_crypto_lshr(i64 4294967295, i64 %bit45)
  %call47 = call i64 @__vela_crypto_lshr(i64 %call46, i64 1)
  %mul48 = mul i64 %call47, 2
  %sub49 = sub i64 %call46, %mul48
  %eq50 = icmp eq i64 %sub49, 1
  %eq.i6451 = zext i1 %eq50 to i64
  %cond52 = trunc i64 %eq.i6451 to i1
  br i1 %cond52, label %then53, label %else54

while.end39:                                      ; preds = %while.cond37
  store i64 63, ptr %bit, align 4
  br label %while.cond73

then53:                                           ; preds = %while.body38
  %a56 = load i64, ptr %a, align 4
  %call57 = call i64 @crypto_p256_field_mul(i64 %call, i64 %call2, i64 %a56)
  br label %merge55

else54:                                           ; preds = %while.body38
  br label %merge55

merge55:                                          ; preds = %else54, %then53
  %ifval58 = phi i64 [ %call57, %then53 ], [ 0, %else54 ]
  %eq59 = icmp eq i64 %sub49, 0
  %eq.i6460 = zext i1 %eq59 to i64
  %cond61 = trunc i64 %eq.i6460 to i1
  br i1 %cond61, label %then62, label %else63

then62:                                           ; preds = %merge55
  %call65 = call i64 @crypto_p256_fe_get(i64 %call2, i64 0)
  %call66 = call i64 @crypto_p256_fe_get(i64 %call2, i64 1)
  %call67 = call i64 @crypto_p256_fe_get(i64 %call2, i64 2)
  %call68 = call i64 @crypto_p256_fe_get(i64 %call2, i64 3)
  %call69 = call i64 @crypto_p256_fe_set4(i64 %call, i64 %call65, i64 %call66, i64 %call67, i64 %call68)
  br label %merge64

else63:                                           ; preds = %merge55
  br label %merge64

merge64:                                          ; preds = %else63, %then62
  %ifval70 = phi i64 [ %call69, %then62 ], [ 0, %else63 ]
  %bit71 = load i64, ptr %bit, align 4
  %sub72 = sub i64 %bit71, 1
  store i64 %sub72, ptr %bit, align 4
  br label %while.cond37

while.cond73:                                     ; preds = %merge100, %while.end39
  %bit76 = load i64, ptr %bit, align 4
  %ge77 = icmp sge i64 %bit76, 0
  %ge.i6478 = zext i1 %ge77 to i64
  %cond79 = trunc i64 %ge.i6478 to i1
  br i1 %cond79, label %while.body74, label %while.end75

while.body74:                                     ; preds = %while.cond73
  %call80 = call i64 @crypto_p256_field_sqr(i64 %call2, i64 %call)
  %bit81 = load i64, ptr %bit, align 4
  %call82 = call i64 @__vela_crypto_lshr(i64 -3, i64 %bit81)
  %call83 = call i64 @__vela_crypto_lshr(i64 %call82, i64 1)
  %mul84 = mul i64 %call83, 2
  %sub85 = sub i64 %call82, %mul84
  %eq86 = icmp eq i64 %sub85, 1
  %eq.i6487 = zext i1 %eq86 to i64
  %cond88 = trunc i64 %eq.i6487 to i1
  br i1 %cond88, label %then89, label %else90

while.end75:                                      ; preds = %while.cond73
  %r109 = load i64, ptr %r, align 4
  %call110 = call i64 @crypto_p256_fe_get(i64 %call, i64 0)
  %call111 = call i64 @crypto_p256_fe_get(i64 %call, i64 1)
  %call112 = call i64 @crypto_p256_fe_get(i64 %call, i64 2)
  %call113 = call i64 @crypto_p256_fe_get(i64 %call, i64 3)
  %call114 = call i64 @crypto_p256_fe_set4(i64 %r109, i64 %call110, i64 %call111, i64 %call112, i64 %call113)
  %call115 = call i64 @free(i64 %call)
  %call116 = call i64 @free(i64 %call2)
  ret i64 0

then89:                                           ; preds = %while.body74
  %a92 = load i64, ptr %a, align 4
  %call93 = call i64 @crypto_p256_field_mul(i64 %call, i64 %call2, i64 %a92)
  br label %merge91

else90:                                           ; preds = %while.body74
  br label %merge91

merge91:                                          ; preds = %else90, %then89
  %ifval94 = phi i64 [ %call93, %then89 ], [ 0, %else90 ]
  %eq95 = icmp eq i64 %sub85, 0
  %eq.i6496 = zext i1 %eq95 to i64
  %cond97 = trunc i64 %eq.i6496 to i1
  br i1 %cond97, label %then98, label %else99

then98:                                           ; preds = %merge91
  %call101 = call i64 @crypto_p256_fe_get(i64 %call2, i64 0)
  %call102 = call i64 @crypto_p256_fe_get(i64 %call2, i64 1)
  %call103 = call i64 @crypto_p256_fe_get(i64 %call2, i64 2)
  %call104 = call i64 @crypto_p256_fe_get(i64 %call2, i64 3)
  %call105 = call i64 @crypto_p256_fe_set4(i64 %call, i64 %call101, i64 %call102, i64 %call103, i64 %call104)
  br label %merge100

else99:                                           ; preds = %merge91
  br label %merge100

merge100:                                         ; preds = %else99, %then98
  %ifval106 = phi i64 [ %call105, %then98 ], [ 0, %else99 ]
  %bit107 = load i64, ptr %bit, align 4
  %sub108 = sub i64 %bit107, 1
  store i64 %sub108, ptr %bit, align 4
  br label %while.cond73
}
