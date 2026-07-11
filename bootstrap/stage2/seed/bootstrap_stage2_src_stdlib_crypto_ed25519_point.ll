; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/ed25519_point.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/ed25519_point.vl"
target triple = "arm64-apple-darwin24.6.0"

@D0 = constant i64 8496970652267935907
@D1 = constant i64 31536524315187371
@D2 = constant i64 -8302596497594521448
@D3 = constant i64 5909686906226998899
@BX0 = constant i64 -3938910931347188454
@BX1 = constant i64 7578651490590762930
@BX2 = constant i64 -4565275417906848676
@BX3 = constant i64 2407515759118799870
@BY0 = constant i64 7378697629483820632
@BY1 = constant i64 7378697629483820646
@BY2 = constant i64 7378697629483820646
@BY3 = constant i64 7378697629483820646
@BT0 = constant i64 7916917699147980195
@BT1 = constant i64 2373572377730700021
@BT2 = constant i64 7415826109900252029
@BT3 = constant i64 7460035829407905381
@I0 = constant i64 -4256434742258392912
@I1 = constant i64 3405592160176694392
@I2 = constant i64 3120150775007532967
@I3 = constant i64 3135389899092516619
@L0 = constant i64 6346243789798364141
@L1 = constant i64 1503914060200516822
@L2 = constant i64 0
@L3 = constant i64 1152921504606846976

declare i64 @calloc(i64, i64)

declare i64 @free(i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

declare i64 @__vela_crypto_adc(i64, i64, i64, i64)

declare i64 @__vela_crypto_sbb(i64, i64, i64, i64)

declare i64 @__vela_crypto_ct_select(i64, i64, i64)

declare i64 @__vela_crypto_lshr(i64, i64)

declare i64 @crypto_fe25519_add(i64, i64, i64)

declare i64 @crypto_fe25519_sub(i64, i64, i64)

declare i64 @crypto_fe25519_mul(i64, i64, i64)

declare i64 @crypto_fe25519_sq(i64, i64)

declare i64 @crypto_fe25519_inv(i64, i64)

define internal i64 @_ed25519_w_get(i64 %0, i64 %1) {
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

define internal i64 @_ed25519_w_set(i64 %0, i64 %1, i64 %2) {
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

define internal i64 @_ed25519_fe_alloc() {
entry:
  %call = call i64 @calloc(i64 4, i64 8)
  ret i64 %call
}

define internal i64 @_ed25519_fe_get(i64 %0, i64 %1) {
entry:
  %fe = alloca i64, align 8
  store i64 %0, ptr %fe, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %fe1 = load i64, ptr %fe, align 4
  %idx2 = load i64, ptr %idx, align 4
  %call = call i64 @_ed25519_w_get(i64 %fe1, i64 %idx2)
  ret i64 %call
}

define internal i64 @_ed25519_fe_set(i64 %0, i64 %1, i64 %2) {
entry:
  %fe = alloca i64, align 8
  store i64 %0, ptr %fe, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %val = alloca i64, align 8
  store i64 %2, ptr %val, align 4
  %fe1 = load i64, ptr %fe, align 4
  %idx2 = load i64, ptr %idx, align 4
  %val3 = load i64, ptr %val, align 4
  %call = call i64 @_ed25519_w_set(i64 %fe1, i64 %idx2, i64 %val3)
  ret i64 0
}

define internal i64 @_ed25519_fe_copy(i64 %0, i64 %1) {
entry:
  %dst = alloca i64, align 8
  store i64 %0, ptr %dst, align 4
  %src = alloca i64, align 8
  store i64 %1, ptr %src, align 4
  %dst1 = load i64, ptr %dst, align 4
  %src2 = load i64, ptr %src, align 4
  %call = call i64 @_ed25519_fe_get(i64 %src2, i64 0)
  %call3 = call i64 @_ed25519_fe_set(i64 %dst1, i64 0, i64 %call)
  %dst4 = load i64, ptr %dst, align 4
  %src5 = load i64, ptr %src, align 4
  %call6 = call i64 @_ed25519_fe_get(i64 %src5, i64 1)
  %call7 = call i64 @_ed25519_fe_set(i64 %dst4, i64 1, i64 %call6)
  %dst8 = load i64, ptr %dst, align 4
  %src9 = load i64, ptr %src, align 4
  %call10 = call i64 @_ed25519_fe_get(i64 %src9, i64 2)
  %call11 = call i64 @_ed25519_fe_set(i64 %dst8, i64 2, i64 %call10)
  %dst12 = load i64, ptr %dst, align 4
  %src13 = load i64, ptr %src, align 4
  %call14 = call i64 @_ed25519_fe_get(i64 %src13, i64 3)
  %call15 = call i64 @_ed25519_fe_set(i64 %dst12, i64 3, i64 %call14)
  ret i64 0
}

define internal i64 @_ed25519_fe_set4(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) {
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
  %call = call i64 @_ed25519_fe_set(i64 %fe1, i64 0, i64 %v02)
  %fe3 = load i64, ptr %fe, align 4
  %v14 = load i64, ptr %v1, align 4
  %call5 = call i64 @_ed25519_fe_set(i64 %fe3, i64 1, i64 %v14)
  %fe6 = load i64, ptr %fe, align 4
  %v27 = load i64, ptr %v2, align 4
  %call8 = call i64 @_ed25519_fe_set(i64 %fe6, i64 2, i64 %v27)
  %fe9 = load i64, ptr %fe, align 4
  %v310 = load i64, ptr %v3, align 4
  %call11 = call i64 @_ed25519_fe_set(i64 %fe9, i64 3, i64 %v310)
  ret i64 0
}

define internal i64 @_ed25519_fe_zero(i64 %0) {
entry:
  %fe = alloca i64, align 8
  store i64 %0, ptr %fe, align 4
  %fe1 = load i64, ptr %fe, align 4
  %call = call i64 @_ed25519_fe_set4(i64 %fe1, i64 0, i64 0, i64 0, i64 0)
  ret i64 0
}

define internal i64 @_ed25519_fe_one(i64 %0) {
entry:
  %fe = alloca i64, align 8
  store i64 %0, ptr %fe, align 4
  %fe1 = load i64, ptr %fe, align 4
  %call = call i64 @_ed25519_fe_set4(i64 %fe1, i64 1, i64 0, i64 0, i64 0)
  ret i64 0
}

define internal i64 @_ed25519_fe_set_d(i64 %0) {
entry:
  %fe = alloca i64, align 8
  store i64 %0, ptr %fe, align 4
  %fe1 = load i64, ptr %fe, align 4
  %call = call i64 @_ed25519_fe_set4(i64 %fe1, i64 8496970652267935907, i64 31536524315187371, i64 -8302596497594521448, i64 5909686906226998899)
  ret i64 0
}

define internal i64 @_ed25519_fe_set_i(i64 %0) {
entry:
  %fe = alloca i64, align 8
  store i64 %0, ptr %fe, align 4
  %fe1 = load i64, ptr %fe, align 4
  %call = call i64 @_ed25519_fe_set4(i64 %fe1, i64 -4256434742258392912, i64 3405592160176694392, i64 3120150775007532967, i64 3135389899092516619)
  ret i64 0
}

define internal i64 @_ed25519_fe_eq(i64 %0, i64 %1) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @_ed25519_fe_get(i64 %a1, i64 0)
  %b2 = load i64, ptr %b, align 4
  %call3 = call i64 @_ed25519_fe_get(i64 %b2, i64 0)
  %xor = xor i64 %call, %call3
  %a4 = load i64, ptr %a, align 4
  %call5 = call i64 @_ed25519_fe_get(i64 %a4, i64 1)
  %b6 = load i64, ptr %b, align 4
  %call7 = call i64 @_ed25519_fe_get(i64 %b6, i64 1)
  %xor8 = xor i64 %call5, %call7
  %or = or i64 %xor, %xor8
  %a9 = load i64, ptr %a, align 4
  %call10 = call i64 @_ed25519_fe_get(i64 %a9, i64 2)
  %b11 = load i64, ptr %b, align 4
  %call12 = call i64 @_ed25519_fe_get(i64 %b11, i64 2)
  %xor13 = xor i64 %call10, %call12
  %or14 = or i64 %or, %xor13
  %a15 = load i64, ptr %a, align 4
  %call16 = call i64 @_ed25519_fe_get(i64 %a15, i64 3)
  %b17 = load i64, ptr %b, align 4
  %call18 = call i64 @_ed25519_fe_get(i64 %b17, i64 3)
  %xor19 = xor i64 %call16, %call18
  %or20 = or i64 %or14, %xor19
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

define internal i64 @_ed25519_fe_norm(i64 %0, i64 %1) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %call = call i64 @_ed25519_fe_alloc()
  %call1 = call i64 @_ed25519_fe_zero(i64 %call)
  %r2 = load i64, ptr %r, align 4
  %a3 = load i64, ptr %a, align 4
  %call4 = call i64 @crypto_fe25519_add(i64 %r2, i64 %a3, i64 %call)
  %call5 = call i64 @free(i64 %call)
  ret i64 0
}

define internal i64 @_ed25519_fe_neg(i64 %0, i64 %1) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %call = call i64 @_ed25519_fe_alloc()
  %call1 = call i64 @_ed25519_fe_zero(i64 %call)
  %r2 = load i64, ptr %r, align 4
  %a3 = load i64, ptr %a, align 4
  %call4 = call i64 @crypto_fe25519_sub(i64 %r2, i64 %call, i64 %a3)
  %call5 = call i64 @free(i64 %call)
  ret i64 0
}

define internal i64 @_ed25519_store_le64(i64 %0, i64 %1, i64 %2) {
entry:
  %buf = alloca i64, align 8
  store i64 %0, ptr %buf, align 4
  %off = alloca i64, align 8
  store i64 %1, ptr %off, align 4
  %v = alloca i64, align 8
  store i64 %2, ptr %v, align 4
  %buf1 = load i64, ptr %buf, align 4
  %off2 = load i64, ptr %off, align 4
  %v3 = load i64, ptr %v, align 4
  %and = and i64 %v3, 255
  %call = call i64 @_ed25519_w_set(i64 %buf1, i64 %off2, i64 %and)
  %buf4 = load i64, ptr %buf, align 4
  %off5 = load i64, ptr %off, align 4
  %add = add i64 %off5, 1
  %v6 = load i64, ptr %v, align 4
  %call7 = call i64 @__vela_crypto_lshr(i64 %v6, i64 8)
  %and8 = and i64 %call7, 255
  %call9 = call i64 @_ed25519_w_set(i64 %buf4, i64 %add, i64 %and8)
  %buf10 = load i64, ptr %buf, align 4
  %off11 = load i64, ptr %off, align 4
  %add12 = add i64 %off11, 2
  %v13 = load i64, ptr %v, align 4
  %call14 = call i64 @__vela_crypto_lshr(i64 %v13, i64 16)
  %and15 = and i64 %call14, 255
  %call16 = call i64 @_ed25519_w_set(i64 %buf10, i64 %add12, i64 %and15)
  %buf17 = load i64, ptr %buf, align 4
  %off18 = load i64, ptr %off, align 4
  %add19 = add i64 %off18, 3
  %v20 = load i64, ptr %v, align 4
  %call21 = call i64 @__vela_crypto_lshr(i64 %v20, i64 24)
  %and22 = and i64 %call21, 255
  %call23 = call i64 @_ed25519_w_set(i64 %buf17, i64 %add19, i64 %and22)
  %buf24 = load i64, ptr %buf, align 4
  %off25 = load i64, ptr %off, align 4
  %add26 = add i64 %off25, 4
  %v27 = load i64, ptr %v, align 4
  %call28 = call i64 @__vela_crypto_lshr(i64 %v27, i64 32)
  %and29 = and i64 %call28, 255
  %call30 = call i64 @_ed25519_w_set(i64 %buf24, i64 %add26, i64 %and29)
  %buf31 = load i64, ptr %buf, align 4
  %off32 = load i64, ptr %off, align 4
  %add33 = add i64 %off32, 5
  %v34 = load i64, ptr %v, align 4
  %call35 = call i64 @__vela_crypto_lshr(i64 %v34, i64 40)
  %and36 = and i64 %call35, 255
  %call37 = call i64 @_ed25519_w_set(i64 %buf31, i64 %add33, i64 %and36)
  %buf38 = load i64, ptr %buf, align 4
  %off39 = load i64, ptr %off, align 4
  %add40 = add i64 %off39, 6
  %v41 = load i64, ptr %v, align 4
  %call42 = call i64 @__vela_crypto_lshr(i64 %v41, i64 48)
  %and43 = and i64 %call42, 255
  %call44 = call i64 @_ed25519_w_set(i64 %buf38, i64 %add40, i64 %and43)
  %buf45 = load i64, ptr %buf, align 4
  %off46 = load i64, ptr %off, align 4
  %add47 = add i64 %off46, 7
  %v48 = load i64, ptr %v, align 4
  %call49 = call i64 @__vela_crypto_lshr(i64 %v48, i64 56)
  %and50 = and i64 %call49, 255
  %call51 = call i64 @_ed25519_w_set(i64 %buf45, i64 %add47, i64 %and50)
  ret i64 0
}

define internal i64 @_ed25519_load_le64(i64 %0, i64 %1) {
entry:
  %buf = alloca i64, align 8
  store i64 %0, ptr %buf, align 4
  %off = alloca i64, align 8
  store i64 %1, ptr %off, align 4
  %buf1 = load i64, ptr %buf, align 4
  %off2 = load i64, ptr %off, align 4
  %call = call i64 @_ed25519_w_get(i64 %buf1, i64 %off2)
  %and = and i64 %call, 255
  %buf3 = load i64, ptr %buf, align 4
  %off4 = load i64, ptr %off, align 4
  %add = add i64 %off4, 1
  %call5 = call i64 @_ed25519_w_get(i64 %buf3, i64 %add)
  %and6 = and i64 %call5, 255
  %shl = shl i64 %and6, 8
  %or = or i64 %and, %shl
  %buf7 = load i64, ptr %buf, align 4
  %off8 = load i64, ptr %off, align 4
  %add9 = add i64 %off8, 2
  %call10 = call i64 @_ed25519_w_get(i64 %buf7, i64 %add9)
  %and11 = and i64 %call10, 255
  %shl12 = shl i64 %and11, 16
  %or13 = or i64 %or, %shl12
  %buf14 = load i64, ptr %buf, align 4
  %off15 = load i64, ptr %off, align 4
  %add16 = add i64 %off15, 3
  %call17 = call i64 @_ed25519_w_get(i64 %buf14, i64 %add16)
  %and18 = and i64 %call17, 255
  %shl19 = shl i64 %and18, 24
  %or20 = or i64 %or13, %shl19
  %buf21 = load i64, ptr %buf, align 4
  %off22 = load i64, ptr %off, align 4
  %add23 = add i64 %off22, 4
  %call24 = call i64 @_ed25519_w_get(i64 %buf21, i64 %add23)
  %and25 = and i64 %call24, 255
  %shl26 = shl i64 %and25, 32
  %or27 = or i64 %or20, %shl26
  %buf28 = load i64, ptr %buf, align 4
  %off29 = load i64, ptr %off, align 4
  %add30 = add i64 %off29, 5
  %call31 = call i64 @_ed25519_w_get(i64 %buf28, i64 %add30)
  %and32 = and i64 %call31, 255
  %shl33 = shl i64 %and32, 40
  %or34 = or i64 %or27, %shl33
  %buf35 = load i64, ptr %buf, align 4
  %off36 = load i64, ptr %off, align 4
  %add37 = add i64 %off36, 6
  %call38 = call i64 @_ed25519_w_get(i64 %buf35, i64 %add37)
  %and39 = and i64 %call38, 255
  %shl40 = shl i64 %and39, 48
  %or41 = or i64 %or34, %shl40
  %buf42 = load i64, ptr %buf, align 4
  %off43 = load i64, ptr %off, align 4
  %add44 = add i64 %off43, 7
  %call45 = call i64 @_ed25519_w_get(i64 %buf42, i64 %add44)
  %and46 = and i64 %call45, 255
  %shl47 = shl i64 %and46, 56
  %or48 = or i64 %or41, %shl47
  ret i64 %or48
}

define internal i64 @_ed25519_fe_from_bytes(i64 %0, i64 %1) {
entry:
  %fe = alloca i64, align 8
  store i64 %0, ptr %fe, align 4
  %buf = alloca i64, align 8
  store i64 %1, ptr %buf, align 4
  %fe1 = load i64, ptr %fe, align 4
  %buf2 = load i64, ptr %buf, align 4
  %call = call i64 @_ed25519_load_le64(i64 %buf2, i64 0)
  %call3 = call i64 @_ed25519_fe_set(i64 %fe1, i64 0, i64 %call)
  %fe4 = load i64, ptr %fe, align 4
  %buf5 = load i64, ptr %buf, align 4
  %call6 = call i64 @_ed25519_load_le64(i64 %buf5, i64 8)
  %call7 = call i64 @_ed25519_fe_set(i64 %fe4, i64 1, i64 %call6)
  %fe8 = load i64, ptr %fe, align 4
  %buf9 = load i64, ptr %buf, align 4
  %call10 = call i64 @_ed25519_load_le64(i64 %buf9, i64 16)
  %call11 = call i64 @_ed25519_fe_set(i64 %fe8, i64 2, i64 %call10)
  %fe12 = load i64, ptr %fe, align 4
  %buf13 = load i64, ptr %buf, align 4
  %call14 = call i64 @_ed25519_load_le64(i64 %buf13, i64 24)
  %call15 = call i64 @_ed25519_fe_set(i64 %fe12, i64 3, i64 %call14)
  %fe16 = load i64, ptr %fe, align 4
  %fe17 = load i64, ptr %fe, align 4
  %call18 = call i64 @_ed25519_fe_norm(i64 %fe16, i64 %fe17)
  ret i64 0
}

define internal i64 @_ed25519_fe_to_bytes(i64 %0, i64 %1) {
entry:
  %buf = alloca i64, align 8
  store i64 %0, ptr %buf, align 4
  %fe = alloca i64, align 8
  store i64 %1, ptr %fe, align 4
  %call = call i64 @_ed25519_fe_alloc()
  %fe1 = load i64, ptr %fe, align 4
  %call2 = call i64 @_ed25519_fe_copy(i64 %call, i64 %fe1)
  %call3 = call i64 @_ed25519_fe_norm(i64 %call, i64 %call)
  %buf4 = load i64, ptr %buf, align 4
  %call5 = call i64 @_ed25519_fe_get(i64 %call, i64 0)
  %call6 = call i64 @_ed25519_store_le64(i64 %buf4, i64 0, i64 %call5)
  %buf7 = load i64, ptr %buf, align 4
  %call8 = call i64 @_ed25519_fe_get(i64 %call, i64 1)
  %call9 = call i64 @_ed25519_store_le64(i64 %buf7, i64 8, i64 %call8)
  %buf10 = load i64, ptr %buf, align 4
  %call11 = call i64 @_ed25519_fe_get(i64 %call, i64 2)
  %call12 = call i64 @_ed25519_store_le64(i64 %buf10, i64 16, i64 %call11)
  %buf13 = load i64, ptr %buf, align 4
  %call14 = call i64 @_ed25519_fe_get(i64 %call, i64 3)
  %call15 = call i64 @_ed25519_store_le64(i64 %buf13, i64 24, i64 %call14)
  %call16 = call i64 @free(i64 %call)
  ret i64 0
}

define internal i64 @_ed25519_fe_p58(i64 %0, i64 %1) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %call = call i64 @_ed25519_fe_alloc()
  %call1 = call i64 @_ed25519_fe_alloc()
  %call2 = call i64 @_ed25519_fe_alloc()
  %a3 = load i64, ptr %a, align 4
  %call4 = call i64 @_ed25519_fe_copy(i64 %call, i64 %a3)
  %call5 = call i64 @_ed25519_fe_one(i64 %call1)
  %bits = alloca i64, align 8
  store i64 -2, ptr %bits, align 4
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge, %entry
  %i6 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i6, 64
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
  store i64 0, ptr %i, align 4
  br label %while.cond16

then:                                             ; preds = %while.body
  %call9 = call i64 @crypto_fe25519_mul(i64 %call2, i64 %call1, i64 %call)
  %call10 = call i64 @_ed25519_fe_copy(i64 %call1, i64 %call2)
  br label %merge

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ]
  %call11 = call i64 @crypto_fe25519_sq(i64 %call2, i64 %call)
  %call12 = call i64 @_ed25519_fe_copy(i64 %call, i64 %call2)
  %bits13 = load i64, ptr %bits, align 4
  %call14 = call i64 @__vela_crypto_lshr(i64 %bits13, i64 1)
  store i64 %call14, ptr %bits, align 4
  %i15 = load i64, ptr %i, align 4
  %add = add i64 %i15, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.cond16:                                     ; preds = %merge30, %while.end
  %i19 = load i64, ptr %i, align 4
  %lt20 = icmp slt i64 %i19, 64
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
  store i64 0, ptr %i, align 4
  br label %while.cond40

then28:                                           ; preds = %while.body17
  %call31 = call i64 @crypto_fe25519_mul(i64 %call2, i64 %call1, i64 %call)
  %call32 = call i64 @_ed25519_fe_copy(i64 %call1, i64 %call2)
  br label %merge30

else29:                                           ; preds = %while.body17
  br label %merge30

merge30:                                          ; preds = %else29, %then28
  %ifval33 = phi i64 [ %call32, %then28 ], [ 0, %else29 ]
  %call34 = call i64 @crypto_fe25519_sq(i64 %call2, i64 %call)
  %call35 = call i64 @_ed25519_fe_copy(i64 %call, i64 %call2)
  %bits36 = load i64, ptr %bits, align 4
  %call37 = call i64 @__vela_crypto_lshr(i64 %bits36, i64 1)
  store i64 %call37, ptr %bits, align 4
  %i38 = load i64, ptr %i, align 4
  %add39 = add i64 %i38, 1
  store i64 %add39, ptr %i, align 4
  br label %while.cond16

while.cond40:                                     ; preds = %merge54, %while.end18
  %i43 = load i64, ptr %i, align 4
  %lt44 = icmp slt i64 %i43, 64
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
  store i64 1152921504606846975, ptr %bits, align 4
  store i64 0, ptr %i, align 4
  br label %while.cond64

then52:                                           ; preds = %while.body41
  %call55 = call i64 @crypto_fe25519_mul(i64 %call2, i64 %call1, i64 %call)
  %call56 = call i64 @_ed25519_fe_copy(i64 %call1, i64 %call2)
  br label %merge54

else53:                                           ; preds = %while.body41
  br label %merge54

merge54:                                          ; preds = %else53, %then52
  %ifval57 = phi i64 [ %call56, %then52 ], [ 0, %else53 ]
  %call58 = call i64 @crypto_fe25519_sq(i64 %call2, i64 %call)
  %call59 = call i64 @_ed25519_fe_copy(i64 %call, i64 %call2)
  %bits60 = load i64, ptr %bits, align 4
  %call61 = call i64 @__vela_crypto_lshr(i64 %bits60, i64 1)
  store i64 %call61, ptr %bits, align 4
  %i62 = load i64, ptr %i, align 4
  %add63 = add i64 %i62, 1
  store i64 %add63, ptr %i, align 4
  br label %while.cond40

while.cond64:                                     ; preds = %merge78, %while.end42
  %i67 = load i64, ptr %i, align 4
  %lt68 = icmp slt i64 %i67, 60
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
  %call89 = call i64 @_ed25519_fe_copy(i64 %r88, i64 %call1)
  %call90 = call i64 @free(i64 %call)
  %call91 = call i64 @free(i64 %call1)
  %call92 = call i64 @free(i64 %call2)
  ret i64 0

then76:                                           ; preds = %while.body65
  %call79 = call i64 @crypto_fe25519_mul(i64 %call2, i64 %call1, i64 %call)
  %call80 = call i64 @_ed25519_fe_copy(i64 %call1, i64 %call2)
  br label %merge78

else77:                                           ; preds = %while.body65
  br label %merge78

merge78:                                          ; preds = %else77, %then76
  %ifval81 = phi i64 [ %call80, %then76 ], [ 0, %else77 ]
  %call82 = call i64 @crypto_fe25519_sq(i64 %call2, i64 %call)
  %call83 = call i64 @_ed25519_fe_copy(i64 %call, i64 %call2)
  %bits84 = load i64, ptr %bits, align 4
  %call85 = call i64 @__vela_crypto_lshr(i64 %bits84, i64 1)
  store i64 %call85, ptr %bits, align 4
  %i86 = load i64, ptr %i, align 4
  %add87 = add i64 %i86, 1
  store i64 %add87, ptr %i, align 4
  br label %while.cond64
}

define internal i64 @_ed25519_fe_sqrt(i64 %0, i64 %1) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %call = call i64 @_ed25519_fe_alloc()
  %call1 = call i64 @_ed25519_fe_alloc()
  %call2 = call i64 @_ed25519_fe_alloc()
  %a3 = load i64, ptr %a, align 4
  %call4 = call i64 @_ed25519_fe_p58(i64 %call, i64 %a3)
  %call5 = call i64 @crypto_fe25519_sq(i64 %call1, i64 %call)
  %a6 = load i64, ptr %a, align 4
  %call7 = call i64 @_ed25519_fe_eq(i64 %call1, i64 %a6)
  %eq = icmp eq i64 %call7, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %call8 = call i64 @_ed25519_fe_set_i(i64 %call2)
  %call9 = call i64 @crypto_fe25519_mul(i64 %call, i64 %call, i64 %call2)
  %call10 = call i64 @crypto_fe25519_sq(i64 %call1, i64 %call)
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ]
  %a11 = load i64, ptr %a, align 4
  %call12 = call i64 @_ed25519_fe_eq(i64 %call1, i64 %a11)
  %eq13 = icmp eq i64 %call12, 0
  %eq.i6414 = zext i1 %eq13 to i64
  %cond15 = trunc i64 %eq.i6414 to i1
  br i1 %cond15, label %then16, label %else17

then16:                                           ; preds = %merge
  %call19 = call i64 @free(i64 %call)
  %call20 = call i64 @free(i64 %call1)
  %call21 = call i64 @free(i64 %call2)
  ret i64 0

else17:                                           ; preds = %merge
  br label %merge18

merge18:                                          ; preds = %else17
  %r22 = load i64, ptr %r, align 4
  %call23 = call i64 @_ed25519_fe_copy(i64 %r22, i64 %call)
  %call24 = call i64 @free(i64 %call)
  %call25 = call i64 @free(i64 %call1)
  %call26 = call i64 @free(i64 %call2)
  ret i64 1
}

define i64 @crypto_ed25519_pt_alloc() {
entry:
  %call = call i64 @calloc(i64 16, i64 8)
  ret i64 %call
}

define i64 @crypto_ed25519_pt_copy(i64 %0, i64 %1) {
entry:
  %dst = alloca i64, align 8
  store i64 %0, ptr %dst, align 4
  %src = alloca i64, align 8
  store i64 %1, ptr %src, align 4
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
  %dst2 = load i64, ptr %dst, align 4
  %i3 = load i64, ptr %i, align 4
  %src4 = load i64, ptr %src, align 4
  %i5 = load i64, ptr %i, align 4
  %call = call i64 @_ed25519_w_get(i64 %src4, i64 %i5)
  %call6 = call i64 @_ed25519_w_set(i64 %dst2, i64 %i3, i64 %call)
  %i7 = load i64, ptr %i, align 4
  %add = add i64 %i7, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  ret i64 0
}

define i64 @crypto_ed25519_pt_set_neutral(i64 %0) {
entry:
  %p = alloca i64, align 8
  store i64 %0, ptr %p, align 4
  %p1 = load i64, ptr %p, align 4
  %call = call i64 @_ed25519_fe_zero(i64 %p1)
  %p2 = load i64, ptr %p, align 4
  %add = add i64 %p2, 32
  %call3 = call i64 @_ed25519_fe_one(i64 %add)
  %p4 = load i64, ptr %p, align 4
  %add5 = add i64 %p4, 64
  %call6 = call i64 @_ed25519_fe_one(i64 %add5)
  %p7 = load i64, ptr %p, align 4
  %add8 = add i64 %p7, 96
  %call9 = call i64 @_ed25519_fe_zero(i64 %add8)
  ret i64 0
}

define i64 @crypto_ed25519_pt_set_base(i64 %0) {
entry:
  %p = alloca i64, align 8
  store i64 %0, ptr %p, align 4
  %p1 = load i64, ptr %p, align 4
  %call = call i64 @_ed25519_fe_set4(i64 %p1, i64 -3938910931347188454, i64 7578651490590762930, i64 -4565275417906848676, i64 2407515759118799870)
  %p2 = load i64, ptr %p, align 4
  %add = add i64 %p2, 32
  %call3 = call i64 @_ed25519_fe_set4(i64 %add, i64 7378697629483820632, i64 7378697629483820646, i64 7378697629483820646, i64 7378697629483820646)
  %p4 = load i64, ptr %p, align 4
  %add5 = add i64 %p4, 64
  %call6 = call i64 @_ed25519_fe_one(i64 %add5)
  %p7 = load i64, ptr %p, align 4
  %add8 = add i64 %p7, 96
  %call9 = call i64 @_ed25519_fe_set4(i64 %add8, i64 7916917699147980195, i64 2373572377730700021, i64 7415826109900252029, i64 7460035829407905381)
  ret i64 0
}

define i64 @crypto_ed25519_pt_add(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %p = alloca i64, align 8
  store i64 %1, ptr %p, align 4
  %q = alloca i64, align 8
  store i64 %2, ptr %q, align 4
  %call = call i64 @_ed25519_fe_alloc()
  %call1 = call i64 @_ed25519_fe_alloc()
  %call2 = call i64 @_ed25519_fe_alloc()
  %call3 = call i64 @_ed25519_fe_alloc()
  %call4 = call i64 @_ed25519_fe_alloc()
  %call5 = call i64 @_ed25519_fe_alloc()
  %call6 = call i64 @_ed25519_fe_alloc()
  %call7 = call i64 @_ed25519_fe_alloc()
  %call8 = call i64 @_ed25519_fe_alloc()
  %call9 = call i64 @_ed25519_fe_alloc()
  %call10 = call i64 @_ed25519_fe_alloc()
  %p11 = load i64, ptr %p, align 4
  %q12 = load i64, ptr %q, align 4
  %call13 = call i64 @crypto_fe25519_mul(i64 %call, i64 %p11, i64 %q12)
  %p14 = load i64, ptr %p, align 4
  %add = add i64 %p14, 32
  %q15 = load i64, ptr %q, align 4
  %add16 = add i64 %q15, 32
  %call17 = call i64 @crypto_fe25519_mul(i64 %call1, i64 %add, i64 %add16)
  %p18 = load i64, ptr %p, align 4
  %add19 = add i64 %p18, 96
  %q20 = load i64, ptr %q, align 4
  %add21 = add i64 %q20, 96
  %call22 = call i64 @crypto_fe25519_mul(i64 %call2, i64 %add19, i64 %add21)
  %call23 = call i64 @_ed25519_fe_set_d(i64 %call10)
  %call24 = call i64 @crypto_fe25519_mul(i64 %call2, i64 %call2, i64 %call10)
  %p25 = load i64, ptr %p, align 4
  %add26 = add i64 %p25, 64
  %q27 = load i64, ptr %q, align 4
  %add28 = add i64 %q27, 64
  %call29 = call i64 @crypto_fe25519_mul(i64 %call3, i64 %add26, i64 %add28)
  %p30 = load i64, ptr %p, align 4
  %p31 = load i64, ptr %p, align 4
  %add32 = add i64 %p31, 32
  %call33 = call i64 @crypto_fe25519_add(i64 %call8, i64 %p30, i64 %add32)
  %q34 = load i64, ptr %q, align 4
  %q35 = load i64, ptr %q, align 4
  %add36 = add i64 %q35, 32
  %call37 = call i64 @crypto_fe25519_add(i64 %call9, i64 %q34, i64 %add36)
  %call38 = call i64 @crypto_fe25519_mul(i64 %call4, i64 %call8, i64 %call9)
  %call39 = call i64 @crypto_fe25519_sub(i64 %call4, i64 %call4, i64 %call)
  %call40 = call i64 @crypto_fe25519_sub(i64 %call4, i64 %call4, i64 %call1)
  %call41 = call i64 @crypto_fe25519_sub(i64 %call5, i64 %call3, i64 %call2)
  %call42 = call i64 @crypto_fe25519_add(i64 %call6, i64 %call3, i64 %call2)
  %call43 = call i64 @crypto_fe25519_add(i64 %call7, i64 %call1, i64 %call)
  %r44 = load i64, ptr %r, align 4
  %call45 = call i64 @crypto_fe25519_mul(i64 %r44, i64 %call4, i64 %call5)
  %r46 = load i64, ptr %r, align 4
  %add47 = add i64 %r46, 32
  %call48 = call i64 @crypto_fe25519_mul(i64 %add47, i64 %call6, i64 %call7)
  %r49 = load i64, ptr %r, align 4
  %add50 = add i64 %r49, 64
  %call51 = call i64 @crypto_fe25519_mul(i64 %add50, i64 %call5, i64 %call6)
  %r52 = load i64, ptr %r, align 4
  %add53 = add i64 %r52, 96
  %call54 = call i64 @crypto_fe25519_mul(i64 %add53, i64 %call4, i64 %call7)
  %call55 = call i64 @free(i64 %call)
  %call56 = call i64 @free(i64 %call1)
  %call57 = call i64 @free(i64 %call2)
  %call58 = call i64 @free(i64 %call3)
  %call59 = call i64 @free(i64 %call4)
  %call60 = call i64 @free(i64 %call5)
  %call61 = call i64 @free(i64 %call6)
  %call62 = call i64 @free(i64 %call7)
  %call63 = call i64 @free(i64 %call8)
  %call64 = call i64 @free(i64 %call9)
  %call65 = call i64 @free(i64 %call10)
  ret i64 0
}

define i64 @crypto_ed25519_pt_double(i64 %0, i64 %1) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %p = alloca i64, align 8
  store i64 %1, ptr %p, align 4
  %call = call i64 @_ed25519_fe_alloc()
  %call1 = call i64 @_ed25519_fe_alloc()
  %call2 = call i64 @_ed25519_fe_alloc()
  %call3 = call i64 @_ed25519_fe_alloc()
  %call4 = call i64 @_ed25519_fe_alloc()
  %call5 = call i64 @_ed25519_fe_alloc()
  %call6 = call i64 @_ed25519_fe_alloc()
  %call7 = call i64 @_ed25519_fe_alloc()
  %call8 = call i64 @_ed25519_fe_alloc()
  %p9 = load i64, ptr %p, align 4
  %call10 = call i64 @crypto_fe25519_sq(i64 %call, i64 %p9)
  %p11 = load i64, ptr %p, align 4
  %add = add i64 %p11, 32
  %call12 = call i64 @crypto_fe25519_sq(i64 %call1, i64 %add)
  %p13 = load i64, ptr %p, align 4
  %add14 = add i64 %p13, 64
  %call15 = call i64 @crypto_fe25519_sq(i64 %call2, i64 %add14)
  %call16 = call i64 @crypto_fe25519_add(i64 %call2, i64 %call2, i64 %call2)
  %call17 = call i64 @_ed25519_fe_neg(i64 %call3, i64 %call)
  %p18 = load i64, ptr %p, align 4
  %p19 = load i64, ptr %p, align 4
  %add20 = add i64 %p19, 32
  %call21 = call i64 @crypto_fe25519_add(i64 %call8, i64 %p18, i64 %add20)
  %call22 = call i64 @crypto_fe25519_sq(i64 %call4, i64 %call8)
  %call23 = call i64 @crypto_fe25519_sub(i64 %call4, i64 %call4, i64 %call)
  %call24 = call i64 @crypto_fe25519_sub(i64 %call4, i64 %call4, i64 %call1)
  %call25 = call i64 @crypto_fe25519_add(i64 %call6, i64 %call3, i64 %call1)
  %call26 = call i64 @crypto_fe25519_sub(i64 %call5, i64 %call6, i64 %call2)
  %call27 = call i64 @crypto_fe25519_sub(i64 %call7, i64 %call3, i64 %call1)
  %r28 = load i64, ptr %r, align 4
  %call29 = call i64 @crypto_fe25519_mul(i64 %r28, i64 %call4, i64 %call5)
  %r30 = load i64, ptr %r, align 4
  %add31 = add i64 %r30, 32
  %call32 = call i64 @crypto_fe25519_mul(i64 %add31, i64 %call6, i64 %call7)
  %r33 = load i64, ptr %r, align 4
  %add34 = add i64 %r33, 64
  %call35 = call i64 @crypto_fe25519_mul(i64 %add34, i64 %call5, i64 %call6)
  %r36 = load i64, ptr %r, align 4
  %add37 = add i64 %r36, 96
  %call38 = call i64 @crypto_fe25519_mul(i64 %add37, i64 %call4, i64 %call7)
  %call39 = call i64 @free(i64 %call)
  %call40 = call i64 @free(i64 %call1)
  %call41 = call i64 @free(i64 %call2)
  %call42 = call i64 @free(i64 %call3)
  %call43 = call i64 @free(i64 %call4)
  %call44 = call i64 @free(i64 %call5)
  %call45 = call i64 @free(i64 %call6)
  %call46 = call i64 @free(i64 %call7)
  %call47 = call i64 @free(i64 %call8)
  ret i64 0
}

define internal i64 @_ed25519_scalar_bit(i64 %0, i64 %1) {
entry:
  %buf = alloca i64, align 8
  store i64 %0, ptr %buf, align 4
  %bit = alloca i64, align 8
  store i64 %1, ptr %bit, align 4
  %buf1 = load i64, ptr %buf, align 4
  %bit2 = load i64, ptr %bit, align 4
  %div = sdiv i64 %bit2, 8
  %call = call i64 @_ed25519_w_get(i64 %buf1, i64 %div)
  %bit3 = load i64, ptr %bit, align 4
  %and = and i64 %bit3, 7
  %call4 = call i64 @__vela_crypto_lshr(i64 %call, i64 %and)
  %and5 = and i64 %call4, 1
  ret i64 %and5
}

define i64 @crypto_ed25519_pt_scalarmult(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %scalar = alloca i64, align 8
  store i64 %1, ptr %scalar, align 4
  %p = alloca i64, align 8
  store i64 %2, ptr %p, align 4
  %call = call i64 @crypto_ed25519_pt_alloc()
  %call1 = call i64 @crypto_ed25519_pt_alloc()
  %call2 = call i64 @crypto_ed25519_pt_alloc()
  %call3 = call i64 @crypto_ed25519_pt_set_neutral(i64 %call)
  %p4 = load i64, ptr %p, align 4
  %call5 = call i64 @crypto_ed25519_pt_copy(i64 %call1, i64 %p4)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge, %entry
  %i6 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i6, 255
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %scalar7 = load i64, ptr %scalar, align 4
  %i8 = load i64, ptr %i, align 4
  %call9 = call i64 @_ed25519_scalar_bit(i64 %scalar7, i64 %i8)
  %eq = icmp eq i64 %call9, 1
  %eq.i64 = zext i1 %eq to i64
  %cond10 = trunc i64 %eq.i64 to i1
  br i1 %cond10, label %then, label %else

while.end:                                        ; preds = %while.cond
  %r16 = load i64, ptr %r, align 4
  %call17 = call i64 @crypto_ed25519_pt_copy(i64 %r16, i64 %call)
  %call18 = call i64 @free(i64 %call)
  %call19 = call i64 @free(i64 %call1)
  %call20 = call i64 @free(i64 %call2)
  ret i64 0

then:                                             ; preds = %while.body
  %call11 = call i64 @crypto_ed25519_pt_add(i64 %call2, i64 %call, i64 %call1)
  %call12 = call i64 @crypto_ed25519_pt_copy(i64 %call, i64 %call2)
  br label %merge

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ]
  %call13 = call i64 @crypto_ed25519_pt_double(i64 %call2, i64 %call1)
  %call14 = call i64 @crypto_ed25519_pt_copy(i64 %call1, i64 %call2)
  %i15 = load i64, ptr %i, align 4
  %add = add i64 %i15, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond
}

define i64 @crypto_ed25519_pt_encode(i64 %0, i64 %1) {
entry:
  %out = alloca i64, align 8
  store i64 %0, ptr %out, align 4
  %p = alloca i64, align 8
  store i64 %1, ptr %p, align 4
  %call = call i64 @_ed25519_fe_alloc()
  %call1 = call i64 @_ed25519_fe_alloc()
  %call2 = call i64 @_ed25519_fe_alloc()
  %p3 = load i64, ptr %p, align 4
  %add = add i64 %p3, 64
  %call4 = call i64 @crypto_fe25519_inv(i64 %call, i64 %add)
  %p5 = load i64, ptr %p, align 4
  %call6 = call i64 @crypto_fe25519_mul(i64 %call1, i64 %p5, i64 %call)
  %p7 = load i64, ptr %p, align 4
  %add8 = add i64 %p7, 32
  %call9 = call i64 @crypto_fe25519_mul(i64 %call2, i64 %add8, i64 %call)
  %out10 = load i64, ptr %out, align 4
  %call11 = call i64 @_ed25519_fe_to_bytes(i64 %out10, i64 %call2)
  %out12 = load i64, ptr %out, align 4
  %out13 = load i64, ptr %out, align 4
  %call14 = call i64 @_ed25519_w_get(i64 %out13, i64 31)
  %and = and i64 %call14, 127
  %call15 = call i64 @_ed25519_fe_get(i64 %call1, i64 0)
  %and16 = and i64 %call15, 1
  %shl = shl i64 %and16, 7
  %or = or i64 %and, %shl
  %call17 = call i64 @_ed25519_w_set(i64 %out12, i64 31, i64 %or)
  %call18 = call i64 @free(i64 %call)
  %call19 = call i64 @free(i64 %call1)
  %call20 = call i64 @free(i64 %call2)
  ret i64 0
}

define i64 @crypto_ed25519_pt_decode(i64 %0, i64 %1) {
entry:
  %p = alloca i64, align 8
  store i64 %0, ptr %p, align 4
  %input = alloca i64, align 8
  store i64 %1, ptr %input, align 4
  %call = call i64 @calloc(i64 32, i64 8)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i1, 32
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 4
  %input3 = load i64, ptr %input, align 4
  %i4 = load i64, ptr %i, align 4
  %call5 = call i64 @_ed25519_w_get(i64 %input3, i64 %i4)
  %call6 = call i64 @_ed25519_w_set(i64 %call, i64 %i2, i64 %call5)
  %i7 = load i64, ptr %i, align 4
  %add = add i64 %i7, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %call8 = call i64 @_ed25519_w_get(i64 %call, i64 31)
  %call9 = call i64 @__vela_crypto_lshr(i64 %call8, i64 7)
  %and = and i64 %call9, 1
  %call10 = call i64 @_ed25519_w_get(i64 %call, i64 31)
  %and11 = and i64 %call10, 127
  %call12 = call i64 @_ed25519_w_set(i64 %call, i64 31, i64 %and11)
  %call13 = call i64 @_ed25519_fe_alloc()
  %call14 = call i64 @_ed25519_fe_alloc()
  %call15 = call i64 @_ed25519_fe_alloc()
  %call16 = call i64 @_ed25519_fe_alloc()
  %call17 = call i64 @_ed25519_fe_alloc()
  %call18 = call i64 @_ed25519_fe_alloc()
  %call19 = call i64 @_ed25519_fe_alloc()
  %call20 = call i64 @_ed25519_fe_alloc()
  %call21 = call i64 @_ed25519_fe_alloc()
  %call22 = call i64 @_ed25519_fe_alloc()
  %call23 = call i64 @_ed25519_fe_from_bytes(i64 %call13, i64 %call)
  %call24 = call i64 @crypto_fe25519_sq(i64 %call14, i64 %call13)
  %call25 = call i64 @_ed25519_fe_one(i64 %call19)
  %call26 = call i64 @crypto_fe25519_sub(i64 %call15, i64 %call14, i64 %call19)
  %call27 = call i64 @_ed25519_fe_set_d(i64 %call20)
  %call28 = call i64 @crypto_fe25519_mul(i64 %call16, i64 %call14, i64 %call20)
  %call29 = call i64 @crypto_fe25519_add(i64 %call16, i64 %call16, i64 %call19)
  %call30 = call i64 @crypto_fe25519_inv(i64 %call21, i64 %call16)
  %call31 = call i64 @crypto_fe25519_mul(i64 %call17, i64 %call15, i64 %call21)
  %call32 = call i64 @_ed25519_fe_sqrt(i64 %call18, i64 %call17)
  %eq = icmp eq i64 %call32, 0
  %eq.i64 = zext i1 %eq to i64
  %cond33 = trunc i64 %eq.i64 to i1
  br i1 %cond33, label %then, label %else

then:                                             ; preds = %while.end
  %call34 = call i64 @free(i64 %call)
  %call35 = call i64 @free(i64 %call13)
  %call36 = call i64 @free(i64 %call14)
  %call37 = call i64 @free(i64 %call15)
  %call38 = call i64 @free(i64 %call16)
  %call39 = call i64 @free(i64 %call17)
  %call40 = call i64 @free(i64 %call18)
  %call41 = call i64 @free(i64 %call19)
  %call42 = call i64 @free(i64 %call20)
  %call43 = call i64 @free(i64 %call21)
  %call44 = call i64 @free(i64 %call22)
  ret i64 0

else:                                             ; preds = %while.end
  br label %merge

merge:                                            ; preds = %else
  %call45 = call i64 @_ed25519_fe_get(i64 %call18, i64 0)
  %and46 = and i64 %call45, 1
  %ne = icmp ne i64 %and46, %and
  %ne.i64 = zext i1 %ne to i64
  %cond47 = trunc i64 %ne.i64 to i1
  br i1 %cond47, label %then48, label %else49

then48:                                           ; preds = %merge
  %call51 = call i64 @_ed25519_fe_neg(i64 %call22, i64 %call18)
  %call52 = call i64 @_ed25519_fe_copy(i64 %call18, i64 %call22)
  br label %merge50

else49:                                           ; preds = %merge
  br label %merge50

merge50:                                          ; preds = %else49, %then48
  %ifval = phi i64 [ %call52, %then48 ], [ 0, %else49 ]
  %p53 = load i64, ptr %p, align 4
  %call54 = call i64 @_ed25519_fe_copy(i64 %p53, i64 %call18)
  %p55 = load i64, ptr %p, align 4
  %add56 = add i64 %p55, 32
  %call57 = call i64 @_ed25519_fe_copy(i64 %add56, i64 %call13)
  %p58 = load i64, ptr %p, align 4
  %add59 = add i64 %p58, 64
  %call60 = call i64 @_ed25519_fe_one(i64 %add59)
  %p61 = load i64, ptr %p, align 4
  %add62 = add i64 %p61, 96
  %call63 = call i64 @crypto_fe25519_mul(i64 %add62, i64 %call18, i64 %call13)
  %call64 = call i64 @free(i64 %call)
  %call65 = call i64 @free(i64 %call13)
  %call66 = call i64 @free(i64 %call14)
  %call67 = call i64 @free(i64 %call15)
  %call68 = call i64 @free(i64 %call16)
  %call69 = call i64 @free(i64 %call17)
  %call70 = call i64 @free(i64 %call18)
  %call71 = call i64 @free(i64 %call19)
  %call72 = call i64 @free(i64 %call20)
  %call73 = call i64 @free(i64 %call21)
  %call74 = call i64 @free(i64 %call22)
  ret i64 1
}

define i64 @crypto_ed25519_pt_neg(i64 %0, i64 %1) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %p = alloca i64, align 8
  store i64 %1, ptr %p, align 4
  %r1 = load i64, ptr %r, align 4
  %p2 = load i64, ptr %p, align 4
  %call = call i64 @_ed25519_fe_neg(i64 %r1, i64 %p2)
  %r3 = load i64, ptr %r, align 4
  %add = add i64 %r3, 32
  %p4 = load i64, ptr %p, align 4
  %add5 = add i64 %p4, 32
  %call6 = call i64 @_ed25519_fe_copy(i64 %add, i64 %add5)
  %r7 = load i64, ptr %r, align 4
  %add8 = add i64 %r7, 64
  %p9 = load i64, ptr %p, align 4
  %add10 = add i64 %p9, 64
  %call11 = call i64 @_ed25519_fe_copy(i64 %add8, i64 %add10)
  %r12 = load i64, ptr %r, align 4
  %add13 = add i64 %r12, 96
  %p14 = load i64, ptr %p, align 4
  %add15 = add i64 %p14, 96
  %call16 = call i64 @_ed25519_fe_neg(i64 %add13, i64 %add15)
  ret i64 0
}

define internal i64 @_ed25519_sc_get(i64 %0, i64 %1) {
entry:
  %sc = alloca i64, align 8
  store i64 %0, ptr %sc, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %sc1 = load i64, ptr %sc, align 4
  %idx2 = load i64, ptr %idx, align 4
  %call = call i64 @_ed25519_w_get(i64 %sc1, i64 %idx2)
  ret i64 %call
}

define internal i64 @_ed25519_sc_set(i64 %0, i64 %1, i64 %2) {
entry:
  %sc = alloca i64, align 8
  store i64 %0, ptr %sc, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %val = alloca i64, align 8
  store i64 %2, ptr %val, align 4
  %sc1 = load i64, ptr %sc, align 4
  %idx2 = load i64, ptr %idx, align 4
  %val3 = load i64, ptr %val, align 4
  %call = call i64 @_ed25519_w_set(i64 %sc1, i64 %idx2, i64 %val3)
  ret i64 0
}

define i64 @crypto_ed25519_sc_alloc() {
entry:
  %call = call i64 @calloc(i64 4, i64 8)
  ret i64 %call
}

define i64 @crypto_ed25519_sc_copy(i64 %0, i64 %1) {
entry:
  %dst = alloca i64, align 8
  store i64 %0, ptr %dst, align 4
  %src = alloca i64, align 8
  store i64 %1, ptr %src, align 4
  %dst1 = load i64, ptr %dst, align 4
  %src2 = load i64, ptr %src, align 4
  %call = call i64 @_ed25519_sc_get(i64 %src2, i64 0)
  %call3 = call i64 @_ed25519_sc_set(i64 %dst1, i64 0, i64 %call)
  %dst4 = load i64, ptr %dst, align 4
  %src5 = load i64, ptr %src, align 4
  %call6 = call i64 @_ed25519_sc_get(i64 %src5, i64 1)
  %call7 = call i64 @_ed25519_sc_set(i64 %dst4, i64 1, i64 %call6)
  %dst8 = load i64, ptr %dst, align 4
  %src9 = load i64, ptr %src, align 4
  %call10 = call i64 @_ed25519_sc_get(i64 %src9, i64 2)
  %call11 = call i64 @_ed25519_sc_set(i64 %dst8, i64 2, i64 %call10)
  %dst12 = load i64, ptr %dst, align 4
  %src13 = load i64, ptr %src, align 4
  %call14 = call i64 @_ed25519_sc_get(i64 %src13, i64 3)
  %call15 = call i64 @_ed25519_sc_set(i64 %dst12, i64 3, i64 %call14)
  ret i64 0
}

define internal i64 @_ed25519_sc_zero(i64 %0) {
entry:
  %sc = alloca i64, align 8
  store i64 %0, ptr %sc, align 4
  %sc1 = load i64, ptr %sc, align 4
  %call = call i64 @_ed25519_sc_set(i64 %sc1, i64 0, i64 0)
  %sc2 = load i64, ptr %sc, align 4
  %call3 = call i64 @_ed25519_sc_set(i64 %sc2, i64 1, i64 0)
  %sc4 = load i64, ptr %sc, align 4
  %call5 = call i64 @_ed25519_sc_set(i64 %sc4, i64 2, i64 0)
  %sc6 = load i64, ptr %sc, align 4
  %call7 = call i64 @_ed25519_sc_set(i64 %sc6, i64 3, i64 0)
  ret i64 0
}

define internal i64 @_ed25519_sc_norm(i64 %0) {
entry:
  %sc = alloca i64, align 8
  store i64 %0, ptr %sc, align 4
  %call = call i64 @calloc(i64 1, i64 8)
  %sc1 = load i64, ptr %sc, align 4
  %call2 = call i64 @_ed25519_sc_get(i64 %sc1, i64 0)
  %call3 = call i64 @__vela_crypto_sbb(i64 %call2, i64 6346243789798364141, i64 0, i64 %call)
  %call4 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %sc5 = load i64, ptr %sc, align 4
  %call6 = call i64 @_ed25519_sc_get(i64 %sc5, i64 1)
  %call7 = call i64 @__vela_crypto_sbb(i64 %call6, i64 1503914060200516822, i64 %call4, i64 %call)
  %call8 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %sc9 = load i64, ptr %sc, align 4
  %call10 = call i64 @_ed25519_sc_get(i64 %sc9, i64 2)
  %call11 = call i64 @__vela_crypto_sbb(i64 %call10, i64 0, i64 %call8, i64 %call)
  %call12 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %sc13 = load i64, ptr %sc, align 4
  %call14 = call i64 @_ed25519_sc_get(i64 %sc13, i64 3)
  %call15 = call i64 @__vela_crypto_sbb(i64 %call14, i64 1152921504606846976, i64 %call12, i64 %call)
  %call16 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %sc17 = load i64, ptr %sc, align 4
  %sc18 = load i64, ptr %sc, align 4
  %call19 = call i64 @_ed25519_sc_get(i64 %sc18, i64 0)
  %call20 = call i64 @__vela_crypto_ct_select(i64 %call16, i64 %call19, i64 %call3)
  %call21 = call i64 @_ed25519_sc_set(i64 %sc17, i64 0, i64 %call20)
  %sc22 = load i64, ptr %sc, align 4
  %sc23 = load i64, ptr %sc, align 4
  %call24 = call i64 @_ed25519_sc_get(i64 %sc23, i64 1)
  %call25 = call i64 @__vela_crypto_ct_select(i64 %call16, i64 %call24, i64 %call7)
  %call26 = call i64 @_ed25519_sc_set(i64 %sc22, i64 1, i64 %call25)
  %sc27 = load i64, ptr %sc, align 4
  %sc28 = load i64, ptr %sc, align 4
  %call29 = call i64 @_ed25519_sc_get(i64 %sc28, i64 2)
  %call30 = call i64 @__vela_crypto_ct_select(i64 %call16, i64 %call29, i64 %call11)
  %call31 = call i64 @_ed25519_sc_set(i64 %sc27, i64 2, i64 %call30)
  %sc32 = load i64, ptr %sc, align 4
  %sc33 = load i64, ptr %sc, align 4
  %call34 = call i64 @_ed25519_sc_get(i64 %sc33, i64 3)
  %call35 = call i64 @__vela_crypto_ct_select(i64 %call16, i64 %call34, i64 %call15)
  %call36 = call i64 @_ed25519_sc_set(i64 %sc32, i64 3, i64 %call35)
  %call37 = call i64 @free(i64 %call)
  ret i64 0
}

define i64 @crypto_ed25519_sc_add(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %2, ptr %b, align 4
  %call = call i64 @calloc(i64 1, i64 8)
  %a1 = load i64, ptr %a, align 4
  %call2 = call i64 @_ed25519_sc_get(i64 %a1, i64 0)
  %b3 = load i64, ptr %b, align 4
  %call4 = call i64 @_ed25519_sc_get(i64 %b3, i64 0)
  %call5 = call i64 @__vela_crypto_adc(i64 %call2, i64 %call4, i64 0, i64 %call)
  %call6 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %a7 = load i64, ptr %a, align 4
  %call8 = call i64 @_ed25519_sc_get(i64 %a7, i64 1)
  %b9 = load i64, ptr %b, align 4
  %call10 = call i64 @_ed25519_sc_get(i64 %b9, i64 1)
  %call11 = call i64 @__vela_crypto_adc(i64 %call8, i64 %call10, i64 %call6, i64 %call)
  %call12 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %a13 = load i64, ptr %a, align 4
  %call14 = call i64 @_ed25519_sc_get(i64 %a13, i64 2)
  %b15 = load i64, ptr %b, align 4
  %call16 = call i64 @_ed25519_sc_get(i64 %b15, i64 2)
  %call17 = call i64 @__vela_crypto_adc(i64 %call14, i64 %call16, i64 %call12, i64 %call)
  %call18 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %a19 = load i64, ptr %a, align 4
  %call20 = call i64 @_ed25519_sc_get(i64 %a19, i64 3)
  %b21 = load i64, ptr %b, align 4
  %call22 = call i64 @_ed25519_sc_get(i64 %b21, i64 3)
  %call23 = call i64 @__vela_crypto_adc(i64 %call20, i64 %call22, i64 %call18, i64 %call)
  %r24 = load i64, ptr %r, align 4
  %call25 = call i64 @_ed25519_sc_set(i64 %r24, i64 0, i64 %call5)
  %r26 = load i64, ptr %r, align 4
  %call27 = call i64 @_ed25519_sc_set(i64 %r26, i64 1, i64 %call11)
  %r28 = load i64, ptr %r, align 4
  %call29 = call i64 @_ed25519_sc_set(i64 %r28, i64 2, i64 %call17)
  %r30 = load i64, ptr %r, align 4
  %call31 = call i64 @_ed25519_sc_set(i64 %r30, i64 3, i64 %call23)
  %r32 = load i64, ptr %r, align 4
  %call33 = call i64 @_ed25519_sc_norm(i64 %r32)
  %call34 = call i64 @free(i64 %call)
  ret i64 0
}

define internal i64 @_ed25519_sc_shl1_bit(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %bit = alloca i64, align 8
  store i64 %2, ptr %bit, align 4
  %call = call i64 @calloc(i64 1, i64 8)
  %a1 = load i64, ptr %a, align 4
  %call2 = call i64 @_ed25519_sc_get(i64 %a1, i64 0)
  %a3 = load i64, ptr %a, align 4
  %call4 = call i64 @_ed25519_sc_get(i64 %a3, i64 0)
  %bit5 = load i64, ptr %bit, align 4
  %call6 = call i64 @__vela_crypto_adc(i64 %call2, i64 %call4, i64 %bit5, i64 %call)
  %call7 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %a8 = load i64, ptr %a, align 4
  %call9 = call i64 @_ed25519_sc_get(i64 %a8, i64 1)
  %a10 = load i64, ptr %a, align 4
  %call11 = call i64 @_ed25519_sc_get(i64 %a10, i64 1)
  %call12 = call i64 @__vela_crypto_adc(i64 %call9, i64 %call11, i64 %call7, i64 %call)
  %call13 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %a14 = load i64, ptr %a, align 4
  %call15 = call i64 @_ed25519_sc_get(i64 %a14, i64 2)
  %a16 = load i64, ptr %a, align 4
  %call17 = call i64 @_ed25519_sc_get(i64 %a16, i64 2)
  %call18 = call i64 @__vela_crypto_adc(i64 %call15, i64 %call17, i64 %call13, i64 %call)
  %call19 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %a20 = load i64, ptr %a, align 4
  %call21 = call i64 @_ed25519_sc_get(i64 %a20, i64 3)
  %a22 = load i64, ptr %a, align 4
  %call23 = call i64 @_ed25519_sc_get(i64 %a22, i64 3)
  %call24 = call i64 @__vela_crypto_adc(i64 %call21, i64 %call23, i64 %call19, i64 %call)
  %r25 = load i64, ptr %r, align 4
  %call26 = call i64 @_ed25519_sc_set(i64 %r25, i64 0, i64 %call6)
  %r27 = load i64, ptr %r, align 4
  %call28 = call i64 @_ed25519_sc_set(i64 %r27, i64 1, i64 %call12)
  %r29 = load i64, ptr %r, align 4
  %call30 = call i64 @_ed25519_sc_set(i64 %r29, i64 2, i64 %call18)
  %r31 = load i64, ptr %r, align 4
  %call32 = call i64 @_ed25519_sc_set(i64 %r31, i64 3, i64 %call24)
  %r33 = load i64, ptr %r, align 4
  %call34 = call i64 @_ed25519_sc_norm(i64 %r33)
  %call35 = call i64 @free(i64 %call)
  ret i64 0
}

define i64 @crypto_ed25519_sc_from_bytes_reduce(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %input = alloca i64, align 8
  store i64 %1, ptr %input, align 4
  %input_len = alloca i64, align 8
  store i64 %2, ptr %input_len, align 4
  %call = call i64 @crypto_ed25519_sc_alloc()
  %r1 = load i64, ptr %r, align 4
  %call2 = call i64 @_ed25519_sc_zero(i64 %r1)
  %i = alloca i64, align 8
  %input_len3 = load i64, ptr %input_len, align 4
  %sub = sub i64 %input_len3, 1
  store i64 %sub, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.end7, %entry
  %i4 = load i64, ptr %i, align 4
  %ge = icmp sge i64 %i4, 0
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %b = alloca i64, align 8
  store i64 7, ptr %b, align 4
  br label %while.cond5

while.end:                                        ; preds = %while.cond
  %call25 = call i64 @free(i64 %call)
  ret i64 0

while.cond5:                                      ; preds = %while.body6, %while.body
  %b8 = load i64, ptr %b, align 4
  %ge9 = icmp sge i64 %b8, 0
  %ge.i6410 = zext i1 %ge9 to i64
  %cond11 = trunc i64 %ge.i6410 to i1
  br i1 %cond11, label %while.body6, label %while.end7

while.body6:                                      ; preds = %while.cond5
  %r12 = load i64, ptr %r, align 4
  %input13 = load i64, ptr %input, align 4
  %i14 = load i64, ptr %i, align 4
  %call15 = call i64 @_ed25519_w_get(i64 %input13, i64 %i14)
  %b16 = load i64, ptr %b, align 4
  %call17 = call i64 @__vela_crypto_lshr(i64 %call15, i64 %b16)
  %and = and i64 %call17, 1
  %call18 = call i64 @_ed25519_sc_shl1_bit(i64 %call, i64 %r12, i64 %and)
  %r19 = load i64, ptr %r, align 4
  %call20 = call i64 @crypto_ed25519_sc_copy(i64 %r19, i64 %call)
  %b21 = load i64, ptr %b, align 4
  %sub22 = sub i64 %b21, 1
  store i64 %sub22, ptr %b, align 4
  br label %while.cond5

while.end7:                                       ; preds = %while.cond5
  %i23 = load i64, ptr %i, align 4
  %sub24 = sub i64 %i23, 1
  store i64 %sub24, ptr %i, align 4
  br label %while.cond
}

define i64 @crypto_ed25519_sc_to_bytes(i64 %0, i64 %1) {
entry:
  %out = alloca i64, align 8
  store i64 %0, ptr %out, align 4
  %sc = alloca i64, align 8
  store i64 %1, ptr %sc, align 4
  %out1 = load i64, ptr %out, align 4
  %sc2 = load i64, ptr %sc, align 4
  %call = call i64 @_ed25519_sc_get(i64 %sc2, i64 0)
  %call3 = call i64 @_ed25519_store_le64(i64 %out1, i64 0, i64 %call)
  %out4 = load i64, ptr %out, align 4
  %sc5 = load i64, ptr %sc, align 4
  %call6 = call i64 @_ed25519_sc_get(i64 %sc5, i64 1)
  %call7 = call i64 @_ed25519_store_le64(i64 %out4, i64 8, i64 %call6)
  %out8 = load i64, ptr %out, align 4
  %sc9 = load i64, ptr %sc, align 4
  %call10 = call i64 @_ed25519_sc_get(i64 %sc9, i64 2)
  %call11 = call i64 @_ed25519_store_le64(i64 %out8, i64 16, i64 %call10)
  %out12 = load i64, ptr %out, align 4
  %sc13 = load i64, ptr %sc, align 4
  %call14 = call i64 @_ed25519_sc_get(i64 %sc13, i64 3)
  %call15 = call i64 @_ed25519_store_le64(i64 %out12, i64 24, i64 %call14)
  ret i64 0
}

define i64 @crypto_ed25519_sc_reduce(i64 %0, i64 %1) {
entry:
  %out = alloca i64, align 8
  store i64 %0, ptr %out, align 4
  %input = alloca i64, align 8
  store i64 %1, ptr %input, align 4
  %call = call i64 @crypto_ed25519_sc_alloc()
  %input1 = load i64, ptr %input, align 4
  %call2 = call i64 @crypto_ed25519_sc_from_bytes_reduce(i64 %call, i64 %input1, i64 64)
  %out3 = load i64, ptr %out, align 4
  %call4 = call i64 @crypto_ed25519_sc_to_bytes(i64 %out3, i64 %call)
  %call5 = call i64 @free(i64 %call)
  ret i64 0
}

define i64 @crypto_ed25519_sc_mul_mod(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %2, ptr %b, align 4
  %call = call i64 @crypto_ed25519_sc_alloc()
  %call1 = call i64 @crypto_ed25519_sc_alloc()
  %call2 = call i64 @crypto_ed25519_sc_alloc()
  %call3 = call i64 @_ed25519_sc_zero(i64 %call)
  %a4 = load i64, ptr %a, align 4
  %call5 = call i64 @crypto_ed25519_sc_copy(i64 %call1, i64 %a4)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge, %entry
  %i6 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i6, 253
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %b7 = load i64, ptr %b, align 4
  %i8 = load i64, ptr %i, align 4
  %div = sdiv i64 %i8, 64
  %call9 = call i64 @_ed25519_sc_get(i64 %b7, i64 %div)
  %i10 = load i64, ptr %i, align 4
  %and = and i64 %i10, 63
  %call11 = call i64 @__vela_crypto_lshr(i64 %call9, i64 %and)
  %and12 = and i64 %call11, 1
  %eq = icmp eq i64 %and12, 1
  %eq.i64 = zext i1 %eq to i64
  %cond13 = trunc i64 %eq.i64 to i1
  br i1 %cond13, label %then, label %else

while.end:                                        ; preds = %while.cond
  %r19 = load i64, ptr %r, align 4
  %call20 = call i64 @crypto_ed25519_sc_copy(i64 %r19, i64 %call)
  %call21 = call i64 @free(i64 %call)
  %call22 = call i64 @free(i64 %call1)
  %call23 = call i64 @free(i64 %call2)
  ret i64 0

then:                                             ; preds = %while.body
  %call14 = call i64 @crypto_ed25519_sc_add(i64 %call2, i64 %call, i64 %call1)
  %call15 = call i64 @crypto_ed25519_sc_copy(i64 %call, i64 %call2)
  br label %merge

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ]
  %call16 = call i64 @crypto_ed25519_sc_add(i64 %call2, i64 %call1, i64 %call1)
  %call17 = call i64 @crypto_ed25519_sc_copy(i64 %call1, i64 %call2)
  %i18 = load i64, ptr %i, align 4
  %add = add i64 %i18, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond
}

define i64 @crypto_ed25519_sc_lt_L(i64 %0) {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 4
  %call = call i64 @calloc(i64 1, i64 8)
  %s1 = load i64, ptr %s, align 4
  %call2 = call i64 @_ed25519_w_get(i64 %s1, i64 0)
  %call3 = call i64 @__vela_crypto_sbb(i64 %call2, i64 6346243789798364141, i64 0, i64 %call)
  %call4 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %s5 = load i64, ptr %s, align 4
  %call6 = call i64 @_ed25519_w_get(i64 %s5, i64 8)
  %call7 = call i64 @__vela_crypto_sbb(i64 %call6, i64 1503914060200516822, i64 %call4, i64 %call)
  %call8 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %s9 = load i64, ptr %s, align 4
  %call10 = call i64 @_ed25519_w_get(i64 %s9, i64 16)
  %call11 = call i64 @__vela_crypto_sbb(i64 %call10, i64 0, i64 %call8, i64 %call)
  %call12 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %s13 = load i64, ptr %s, align 4
  %call14 = call i64 @_ed25519_w_get(i64 %s13, i64 24)
  %call15 = call i64 @__vela_crypto_sbb(i64 %call14, i64 1152921504606846976, i64 %call12, i64 %call)
  %call16 = call i64 @_ed25519_w_get(i64 %call, i64 0)
  %call17 = call i64 @free(i64 %call)
  ret i64 %call16
}
