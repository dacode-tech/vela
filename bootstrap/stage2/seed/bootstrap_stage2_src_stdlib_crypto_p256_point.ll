; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/p256_point.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/p256_point.vl"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @calloc(i64, i64)

declare i64 @free(i64)

declare i64 @__vela_crypto_lshr(i64, i64)

define internal i64 @_p256_pt_x(i64 %0) {
entry:
  %pt = alloca i64, align 8
  store i64 %0, ptr %pt, align 4
  %pt1 = load i64, ptr %pt, align 4
  ret i64 %pt1
}

define internal i64 @_p256_pt_y(i64 %0) {
entry:
  %pt = alloca i64, align 8
  store i64 %0, ptr %pt, align 4
  %pt1 = load i64, ptr %pt, align 4
  %add = add i64 %pt1, 32
  ret i64 %add
}

define internal i64 @_p256_pt_z(i64 %0) {
entry:
  %pt = alloca i64, align 8
  store i64 %0, ptr %pt, align 4
  %pt1 = load i64, ptr %pt, align 4
  %add = add i64 %pt1, 64
  ret i64 %add
}

define i64 @crypto_p256_pt_alloc() {
entry:
  %call = call i64 @calloc(i64 12, i64 8)
  ret i64 %call
}

define i64 @crypto_p256_pt_set_affine(i64 %0, i64 %1, i64 %2) {
entry:
  %pt = alloca i64, align 8
  store i64 %0, ptr %pt, align 4
  %x = alloca i64, align 8
  store i64 %1, ptr %x, align 4
  %y = alloca i64, align 8
  store i64 %2, ptr %y, align 4
  %pt1 = load i64, ptr %pt, align 4
  %call = call i64 @_p256_pt_x(i64 %pt1)
  %x2 = load i64, ptr %x, align 4
  %call3 = call i64 @crypto_p256_fe_copy(i64 %call, i64 %x2)
  %pt4 = load i64, ptr %pt, align 4
  %call5 = call i64 @_p256_pt_y(i64 %pt4)
  %y6 = load i64, ptr %y, align 4
  %call7 = call i64 @crypto_p256_fe_copy(i64 %call5, i64 %y6)
  %pt8 = load i64, ptr %pt, align 4
  %call9 = call i64 @_p256_pt_z(i64 %pt8)
  %call10 = call i64 @crypto_p256_fe_set4(i64 %call9, i64 1, i64 -4294967296, i64 -1, i64 4294967294)
  ret i64 0
}

declare i64 @crypto_p256_fe_copy(i64, i64)

declare i64 @crypto_p256_fe_set4(i64, i64, i64, i64, i64)

define i64 @crypto_p256_pt_set_infinity(i64 %0) {
entry:
  %pt = alloca i64, align 8
  store i64 %0, ptr %pt, align 4
  %pt1 = load i64, ptr %pt, align 4
  %call = call i64 @_p256_pt_x(i64 %pt1)
  %call2 = call i64 @crypto_p256_fe_set4(i64 %call, i64 0, i64 0, i64 0, i64 0)
  %pt3 = load i64, ptr %pt, align 4
  %call4 = call i64 @_p256_pt_y(i64 %pt3)
  %call5 = call i64 @crypto_p256_fe_set4(i64 %call4, i64 0, i64 0, i64 0, i64 0)
  %pt6 = load i64, ptr %pt, align 4
  %call7 = call i64 @_p256_pt_z(i64 %pt6)
  %call8 = call i64 @crypto_p256_fe_set4(i64 %call7, i64 0, i64 0, i64 0, i64 0)
  ret i64 0
}

define i64 @crypto_p256_pt_is_infinity(i64 %0) {
entry:
  %pt = alloca i64, align 8
  store i64 %0, ptr %pt, align 4
  %pt1 = load i64, ptr %pt, align 4
  %call = call i64 @_p256_pt_z(i64 %pt1)
  %call2 = call i64 @crypto_p256_fe_is_zero(i64 %call)
  ret i64 %call2
}

declare i64 @crypto_p256_fe_is_zero(i64)

define i64 @crypto_p256_pt_copy(i64 %0, i64 %1) {
entry:
  %dst = alloca i64, align 8
  store i64 %0, ptr %dst, align 4
  %src = alloca i64, align 8
  store i64 %1, ptr %src, align 4
  %dst1 = load i64, ptr %dst, align 4
  %call = call i64 @_p256_pt_x(i64 %dst1)
  %src2 = load i64, ptr %src, align 4
  %call3 = call i64 @_p256_pt_x(i64 %src2)
  %call4 = call i64 @crypto_p256_fe_copy(i64 %call, i64 %call3)
  %dst5 = load i64, ptr %dst, align 4
  %call6 = call i64 @_p256_pt_y(i64 %dst5)
  %src7 = load i64, ptr %src, align 4
  %call8 = call i64 @_p256_pt_y(i64 %src7)
  %call9 = call i64 @crypto_p256_fe_copy(i64 %call6, i64 %call8)
  %dst10 = load i64, ptr %dst, align 4
  %call11 = call i64 @_p256_pt_z(i64 %dst10)
  %src12 = load i64, ptr %src, align 4
  %call13 = call i64 @_p256_pt_z(i64 %src12)
  %call14 = call i64 @crypto_p256_fe_copy(i64 %call11, i64 %call13)
  ret i64 0
}

define i64 @crypto_p256_pt_double(i64 %0, i64 %1) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %p_pt = alloca i64, align 8
  store i64 %1, ptr %p_pt, align 4
  %call = call i64 @crypto_p256_fe_alloc()
  %call1 = call i64 @crypto_p256_fe_alloc()
  %call2 = call i64 @crypto_p256_fe_alloc()
  %call3 = call i64 @crypto_p256_fe_alloc()
  %call4 = call i64 @crypto_p256_fe_alloc()
  %p_pt5 = load i64, ptr %p_pt, align 4
  %call6 = call i64 @_p256_pt_x(i64 %p_pt5)
  %p_pt7 = load i64, ptr %p_pt, align 4
  %call8 = call i64 @_p256_pt_y(i64 %p_pt7)
  %p_pt9 = load i64, ptr %p_pt, align 4
  %call10 = call i64 @_p256_pt_z(i64 %p_pt9)
  %call11 = call i64 @crypto_p256_field_sqr(i64 %call, i64 %call10)
  %call12 = call i64 @crypto_p256_field_sub(i64 %call1, i64 %call6, i64 %call)
  %call13 = call i64 @crypto_p256_field_add(i64 %call2, i64 %call6, i64 %call)
  %call14 = call i64 @crypto_p256_field_mul(i64 %call3, i64 %call1, i64 %call2)
  %call15 = call i64 @crypto_p256_field_add(i64 %call4, i64 %call3, i64 %call3)
  %call16 = call i64 @crypto_p256_field_add(i64 %call3, i64 %call4, i64 %call3)
  %call17 = call i64 @crypto_p256_field_sqr(i64 %call, i64 %call8)
  %call18 = call i64 @crypto_p256_field_mul(i64 %call1, i64 %call6, i64 %call)
  %call19 = call i64 @crypto_p256_field_add(i64 %call1, i64 %call1, i64 %call1)
  %call20 = call i64 @crypto_p256_field_add(i64 %call1, i64 %call1, i64 %call1)
  %call21 = call i64 @crypto_p256_field_sqr(i64 %call2, i64 %call3)
  %call22 = call i64 @crypto_p256_field_sub(i64 %call4, i64 %call2, i64 %call1)
  %call23 = call i64 @crypto_p256_field_sub(i64 %call4, i64 %call4, i64 %call1)
  %r24 = load i64, ptr %r, align 4
  %call25 = call i64 @_p256_pt_x(i64 %r24)
  %call26 = call i64 @crypto_p256_fe_copy(i64 %call25, i64 %call4)
  %call27 = call i64 @crypto_p256_field_sub(i64 %call2, i64 %call1, i64 %call4)
  %call28 = call i64 @crypto_p256_field_mul(i64 %call2, i64 %call3, i64 %call2)
  %call29 = call i64 @crypto_p256_field_sqr(i64 %call1, i64 %call)
  %call30 = call i64 @crypto_p256_field_add(i64 %call1, i64 %call1, i64 %call1)
  %call31 = call i64 @crypto_p256_field_add(i64 %call1, i64 %call1, i64 %call1)
  %call32 = call i64 @crypto_p256_field_add(i64 %call1, i64 %call1, i64 %call1)
  %call33 = call i64 @crypto_p256_field_sub(i64 %call2, i64 %call2, i64 %call1)
  %r34 = load i64, ptr %r, align 4
  %call35 = call i64 @_p256_pt_y(i64 %r34)
  %call36 = call i64 @crypto_p256_fe_copy(i64 %call35, i64 %call2)
  %call37 = call i64 @crypto_p256_field_mul(i64 %call, i64 %call8, i64 %call10)
  %call38 = call i64 @crypto_p256_field_add(i64 %call, i64 %call, i64 %call)
  %r39 = load i64, ptr %r, align 4
  %call40 = call i64 @_p256_pt_z(i64 %r39)
  %call41 = call i64 @crypto_p256_fe_copy(i64 %call40, i64 %call)
  %call42 = call i64 @free(i64 %call)
  %call43 = call i64 @free(i64 %call1)
  %call44 = call i64 @free(i64 %call2)
  %call45 = call i64 @free(i64 %call3)
  %call46 = call i64 @free(i64 %call4)
  ret i64 0
}

declare i64 @crypto_p256_fe_alloc()

declare i64 @crypto_p256_field_sqr(i64, i64)

declare i64 @crypto_p256_field_sub(i64, i64, i64)

declare i64 @crypto_p256_field_add(i64, i64, i64)

declare i64 @crypto_p256_field_mul(i64, i64, i64)

define i64 @crypto_p256_pt_add_mixed(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %p_pt = alloca i64, align 8
  store i64 %1, ptr %p_pt, align 4
  %q_pt = alloca i64, align 8
  store i64 %2, ptr %q_pt, align 4
  %p_pt1 = load i64, ptr %p_pt, align 4
  %call = call i64 @crypto_p256_pt_is_infinity(i64 %p_pt1)
  %eq = icmp eq i64 %call, 1
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %r2 = load i64, ptr %r, align 4
  %q_pt3 = load i64, ptr %q_pt, align 4
  %call4 = call i64 @crypto_p256_pt_copy(i64 %r2, i64 %q_pt3)
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %q_pt5 = load i64, ptr %q_pt, align 4
  %call6 = call i64 @crypto_p256_pt_is_infinity(i64 %q_pt5)
  %eq7 = icmp eq i64 %call6, 1
  %eq.i648 = zext i1 %eq7 to i64
  %cond9 = trunc i64 %eq.i648 to i1
  br i1 %cond9, label %then10, label %else11

then10:                                           ; preds = %merge
  %r13 = load i64, ptr %r, align 4
  %p_pt14 = load i64, ptr %p_pt, align 4
  %call15 = call i64 @crypto_p256_pt_copy(i64 %r13, i64 %p_pt14)
  ret i64 0

else11:                                           ; preds = %merge
  br label %merge12

merge12:                                          ; preds = %else11
  %call16 = call i64 @crypto_p256_fe_alloc()
  %call17 = call i64 @crypto_p256_fe_alloc()
  %call18 = call i64 @crypto_p256_fe_alloc()
  %call19 = call i64 @crypto_p256_fe_alloc()
  %call20 = call i64 @crypto_p256_fe_alloc()
  %call21 = call i64 @crypto_p256_fe_alloc()
  %call22 = call i64 @crypto_p256_fe_alloc()
  %p_pt23 = load i64, ptr %p_pt, align 4
  %call24 = call i64 @_p256_pt_z(i64 %p_pt23)
  %call25 = call i64 @crypto_p256_field_sqr(i64 %call16, i64 %call24)
  %call26 = call i64 @crypto_p256_field_mul(i64 %call17, i64 %call16, i64 %call24)
  %q_pt27 = load i64, ptr %q_pt, align 4
  %call28 = call i64 @_p256_pt_x(i64 %q_pt27)
  %call29 = call i64 @crypto_p256_field_mul(i64 %call18, i64 %call28, i64 %call16)
  %q_pt30 = load i64, ptr %q_pt, align 4
  %call31 = call i64 @_p256_pt_y(i64 %q_pt30)
  %call32 = call i64 @crypto_p256_field_mul(i64 %call19, i64 %call31, i64 %call17)
  %p_pt33 = load i64, ptr %p_pt, align 4
  %call34 = call i64 @_p256_pt_x(i64 %p_pt33)
  %call35 = call i64 @crypto_p256_field_sub(i64 %call20, i64 %call18, i64 %call34)
  %call36 = call i64 @crypto_p256_fe_is_zero(i64 %call20)
  %eq37 = icmp eq i64 %call36, 1
  %eq.i6438 = zext i1 %eq37 to i64
  %cond39 = trunc i64 %eq.i6438 to i1
  br i1 %cond39, label %then40, label %else41

then40:                                           ; preds = %merge12
  %p_pt43 = load i64, ptr %p_pt, align 4
  %call44 = call i64 @_p256_pt_y(i64 %p_pt43)
  %call45 = call i64 @crypto_p256_field_sub(i64 %call21, i64 %call19, i64 %call44)
  %call46 = call i64 @crypto_p256_fe_is_zero(i64 %call21)
  %eq47 = icmp eq i64 %call46, 1
  %eq.i6448 = zext i1 %eq47 to i64
  %cond49 = trunc i64 %eq.i6448 to i1
  br i1 %cond49, label %then50, label %else51

else41:                                           ; preds = %merge12
  br label %merge42

merge42:                                          ; preds = %else41
  %p_pt73 = load i64, ptr %p_pt, align 4
  %call74 = call i64 @_p256_pt_y(i64 %p_pt73)
  %call75 = call i64 @crypto_p256_field_sub(i64 %call21, i64 %call19, i64 %call74)
  %call76 = call i64 @crypto_p256_field_sqr(i64 %call16, i64 %call20)
  %call77 = call i64 @crypto_p256_field_mul(i64 %call17, i64 %call16, i64 %call20)
  %p_pt78 = load i64, ptr %p_pt, align 4
  %call79 = call i64 @_p256_pt_x(i64 %p_pt78)
  %call80 = call i64 @crypto_p256_field_mul(i64 %call18, i64 %call79, i64 %call16)
  %call81 = call i64 @crypto_p256_field_sqr(i64 %call19, i64 %call21)
  %call82 = call i64 @crypto_p256_field_sub(i64 %call19, i64 %call19, i64 %call17)
  %call83 = call i64 @crypto_p256_field_sub(i64 %call22, i64 %call19, i64 %call18)
  %call84 = call i64 @crypto_p256_field_sub(i64 %call22, i64 %call22, i64 %call18)
  %r85 = load i64, ptr %r, align 4
  %call86 = call i64 @_p256_pt_x(i64 %r85)
  %call87 = call i64 @crypto_p256_fe_copy(i64 %call86, i64 %call22)
  %call88 = call i64 @crypto_p256_field_sub(i64 %call19, i64 %call18, i64 %call22)
  %call89 = call i64 @crypto_p256_field_mul(i64 %call19, i64 %call21, i64 %call19)
  %p_pt90 = load i64, ptr %p_pt, align 4
  %call91 = call i64 @_p256_pt_y(i64 %p_pt90)
  %call92 = call i64 @crypto_p256_field_mul(i64 %call16, i64 %call91, i64 %call17)
  %call93 = call i64 @crypto_p256_field_sub(i64 %call19, i64 %call19, i64 %call16)
  %r94 = load i64, ptr %r, align 4
  %call95 = call i64 @_p256_pt_y(i64 %r94)
  %call96 = call i64 @crypto_p256_fe_copy(i64 %call95, i64 %call19)
  %call97 = call i64 @crypto_p256_field_mul(i64 %call16, i64 %call20, i64 %call24)
  %r98 = load i64, ptr %r, align 4
  %call99 = call i64 @_p256_pt_z(i64 %r98)
  %call100 = call i64 @crypto_p256_fe_copy(i64 %call99, i64 %call16)
  %call101 = call i64 @free(i64 %call16)
  %call102 = call i64 @free(i64 %call17)
  %call103 = call i64 @free(i64 %call18)
  %call104 = call i64 @free(i64 %call19)
  %call105 = call i64 @free(i64 %call20)
  %call106 = call i64 @free(i64 %call21)
  %call107 = call i64 @free(i64 %call22)
  ret i64 0

then50:                                           ; preds = %then40
  %r53 = load i64, ptr %r, align 4
  %p_pt54 = load i64, ptr %p_pt, align 4
  %call55 = call i64 @crypto_p256_pt_double(i64 %r53, i64 %p_pt54)
  br label %merge52

else51:                                           ; preds = %then40
  br label %merge52

merge52:                                          ; preds = %else51, %then50
  %ifval = phi i64 [ %call55, %then50 ], [ 0, %else51 ]
  %call56 = call i64 @crypto_p256_fe_is_zero(i64 %call21)
  %eq57 = icmp eq i64 %call56, 0
  %eq.i6458 = zext i1 %eq57 to i64
  %cond59 = trunc i64 %eq.i6458 to i1
  br i1 %cond59, label %then60, label %else61

then60:                                           ; preds = %merge52
  %r63 = load i64, ptr %r, align 4
  %call64 = call i64 @crypto_p256_pt_set_infinity(i64 %r63)
  br label %merge62

else61:                                           ; preds = %merge52
  br label %merge62

merge62:                                          ; preds = %else61, %then60
  %ifval65 = phi i64 [ %call64, %then60 ], [ 0, %else61 ]
  %call66 = call i64 @free(i64 %call16)
  %call67 = call i64 @free(i64 %call17)
  %call68 = call i64 @free(i64 %call18)
  %call69 = call i64 @free(i64 %call19)
  %call70 = call i64 @free(i64 %call20)
  %call71 = call i64 @free(i64 %call21)
  %call72 = call i64 @free(i64 %call22)
  ret i64 0
}

define i64 @crypto_p256_pt_scalar_mul(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %k = alloca i64, align 8
  store i64 %1, ptr %k, align 4
  %p_pt = alloca i64, align 8
  store i64 %2, ptr %p_pt, align 4
  %r1 = load i64, ptr %r, align 4
  %call = call i64 @crypto_p256_pt_set_infinity(i64 %r1)
  %call2 = call i64 @crypto_p256_pt_alloc()
  %limb_idx = alloca i64, align 8
  store i64 3, ptr %limb_idx, align 4
  %found_msb = alloca i64, align 8
  store i64 0, ptr %found_msb, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.end9, %entry
  %limb_idx3 = load i64, ptr %limb_idx, align 4
  %ge = icmp sge i64 %limb_idx3, 0
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %k4 = load i64, ptr %k, align 4
  %limb_idx5 = load i64, ptr %limb_idx, align 4
  %call6 = call i64 @crypto_p256_fe_get(i64 %k4, i64 %limb_idx5)
  %bit_idx = alloca i64, align 8
  store i64 63, ptr %bit_idx, align 4
  br label %while.cond7

while.end:                                        ; preds = %while.cond
  %call62 = call i64 @free(i64 %call2)
  ret i64 0

while.cond7:                                      ; preds = %merge41, %while.body
  %bit_idx10 = load i64, ptr %bit_idx, align 4
  %ge11 = icmp sge i64 %bit_idx10, 0
  %ge.i6412 = zext i1 %ge11 to i64
  %cond13 = trunc i64 %ge.i6412 to i1
  br i1 %cond13, label %while.body8, label %while.end9

while.body8:                                      ; preds = %while.cond7
  %found_msb14 = load i64, ptr %found_msb, align 4
  %eq = icmp eq i64 %found_msb14, 1
  %eq.i64 = zext i1 %eq to i64
  %cond15 = trunc i64 %eq.i64 to i1
  br i1 %cond15, label %then, label %else

while.end9:                                       ; preds = %while.cond7
  %limb_idx60 = load i64, ptr %limb_idx, align 4
  %sub61 = sub i64 %limb_idx60, 1
  store i64 %sub61, ptr %limb_idx, align 4
  br label %while.cond

then:                                             ; preds = %while.body8
  %r16 = load i64, ptr %r, align 4
  %call17 = call i64 @crypto_p256_pt_double(i64 %call2, i64 %r16)
  %r18 = load i64, ptr %r, align 4
  %call19 = call i64 @crypto_p256_pt_copy(i64 %r18, i64 %call2)
  %bit_idx20 = load i64, ptr %bit_idx, align 4
  %call21 = call i64 @__vela_crypto_lshr(i64 %call6, i64 %bit_idx20)
  %call22 = call i64 @__vela_crypto_lshr(i64 %call21, i64 1)
  %mul = mul i64 %call22, 2
  %sub = sub i64 %call21, %mul
  %eq23 = icmp eq i64 %sub, 1
  %eq.i6424 = zext i1 %eq23 to i64
  %cond25 = trunc i64 %eq.i6424 to i1
  br i1 %cond25, label %then26, label %else27

else:                                             ; preds = %while.body8
  br label %merge

merge:                                            ; preds = %else, %merge28
  %ifval34 = phi i64 [ %ifval, %merge28 ], [ 0, %else ]
  %found_msb35 = load i64, ptr %found_msb, align 4
  %eq36 = icmp eq i64 %found_msb35, 0
  %eq.i6437 = zext i1 %eq36 to i64
  %cond38 = trunc i64 %eq.i6437 to i1
  br i1 %cond38, label %then39, label %else40

then26:                                           ; preds = %then
  %r29 = load i64, ptr %r, align 4
  %p_pt30 = load i64, ptr %p_pt, align 4
  %call31 = call i64 @crypto_p256_pt_add_mixed(i64 %call2, i64 %r29, i64 %p_pt30)
  %r32 = load i64, ptr %r, align 4
  %call33 = call i64 @crypto_p256_pt_copy(i64 %r32, i64 %call2)
  br label %merge28

else27:                                           ; preds = %then
  br label %merge28

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ %call33, %then26 ], [ 0, %else27 ]
  br label %merge

then39:                                           ; preds = %merge
  %bit_idx42 = load i64, ptr %bit_idx, align 4
  %call43 = call i64 @__vela_crypto_lshr(i64 %call6, i64 %bit_idx42)
  %call44 = call i64 @__vela_crypto_lshr(i64 %call43, i64 1)
  %mul45 = mul i64 %call44, 2
  %sub46 = sub i64 %call43, %mul45
  %eq47 = icmp eq i64 %sub46, 1
  %eq.i6448 = zext i1 %eq47 to i64
  %cond49 = trunc i64 %eq.i6448 to i1
  br i1 %cond49, label %then50, label %else51

else40:                                           ; preds = %merge
  br label %merge41

merge41:                                          ; preds = %else40, %merge52
  %ifval57 = phi i64 [ %ifval56, %merge52 ], [ 0, %else40 ]
  %bit_idx58 = load i64, ptr %bit_idx, align 4
  %sub59 = sub i64 %bit_idx58, 1
  store i64 %sub59, ptr %bit_idx, align 4
  br label %while.cond7

then50:                                           ; preds = %then39
  %r53 = load i64, ptr %r, align 4
  %p_pt54 = load i64, ptr %p_pt, align 4
  %call55 = call i64 @crypto_p256_pt_copy(i64 %r53, i64 %p_pt54)
  store i64 1, ptr %found_msb, align 4
  br label %merge52

else51:                                           ; preds = %then39
  br label %merge52

merge52:                                          ; preds = %else51, %then50
  %ifval56 = phi i64 [ 1, %then50 ], [ 0, %else51 ]
  br label %merge41
}

declare i64 @crypto_p256_fe_get(i64, i64)

define i64 @crypto_p256_pt_to_affine(i64 %0, i64 %1, i64 %2) {
entry:
  %ax = alloca i64, align 8
  store i64 %0, ptr %ax, align 4
  %ay = alloca i64, align 8
  store i64 %1, ptr %ay, align 4
  %pt = alloca i64, align 8
  store i64 %2, ptr %pt, align 4
  %call = call i64 @crypto_p256_fe_alloc()
  %call1 = call i64 @crypto_p256_fe_alloc()
  %call2 = call i64 @crypto_p256_fe_alloc()
  %pt3 = load i64, ptr %pt, align 4
  %call4 = call i64 @_p256_pt_z(i64 %pt3)
  %call5 = call i64 @crypto_p256_field_inv(i64 %call, i64 %call4)
  %call6 = call i64 @crypto_p256_field_sqr(i64 %call1, i64 %call)
  %call7 = call i64 @crypto_p256_field_mul(i64 %call2, i64 %call1, i64 %call)
  %ax8 = load i64, ptr %ax, align 4
  %pt9 = load i64, ptr %pt, align 4
  %call10 = call i64 @_p256_pt_x(i64 %pt9)
  %call11 = call i64 @crypto_p256_field_mul(i64 %ax8, i64 %call10, i64 %call1)
  %ay12 = load i64, ptr %ay, align 4
  %pt13 = load i64, ptr %pt, align 4
  %call14 = call i64 @_p256_pt_y(i64 %pt13)
  %call15 = call i64 @crypto_p256_field_mul(i64 %ay12, i64 %call14, i64 %call2)
  %call16 = call i64 @free(i64 %call)
  %call17 = call i64 @free(i64 %call1)
  %call18 = call i64 @free(i64 %call2)
  ret i64 0
}

declare i64 @crypto_p256_field_inv(i64, i64)

define i64 @crypto_p256_pt_on_curve(i64 %0) {
entry:
  %pt = alloca i64, align 8
  store i64 %0, ptr %pt, align 4
  %call = call i64 @crypto_p256_fe_alloc()
  %call1 = call i64 @crypto_p256_fe_alloc()
  %pt2 = load i64, ptr %pt, align 4
  %call3 = call i64 @crypto_p256_pt_to_affine(i64 %call, i64 %call1, i64 %pt2)
  %call4 = call i64 @crypto_p256_fe_alloc()
  %call5 = call i64 @crypto_p256_fe_alloc()
  %call6 = call i64 @crypto_p256_fe_alloc()
  %call7 = call i64 @crypto_p256_fe_alloc()
  %call8 = call i64 @crypto_p256_field_sqr(i64 %call4, i64 %call1)
  %call9 = call i64 @crypto_p256_field_sqr(i64 %call6, i64 %call)
  %call10 = call i64 @crypto_p256_field_mul(i64 %call5, i64 %call6, i64 %call)
  %call11 = call i64 @crypto_p256_field_add(i64 %call6, i64 %call, i64 %call)
  %call12 = call i64 @crypto_p256_field_add(i64 %call6, i64 %call6, i64 %call)
  %call13 = call i64 @crypto_p256_field_sub(i64 %call5, i64 %call5, i64 %call6)
  %call14 = call i64 @crypto_p256_fe_alloc()
  %call15 = call i64 @crypto_p256_fe_set4(i64 %call14, i64 -2838148052449706529, i64 -5985277524727025520, i64 -1899920169839284522, i64 -2580555864783501260)
  %call16 = call i64 @crypto_p256_field_add(i64 %call5, i64 %call5, i64 %call14)
  %call17 = call i64 @crypto_p256_fe_eq(i64 %call4, i64 %call5)
  %call18 = call i64 @free(i64 %call)
  %call19 = call i64 @free(i64 %call1)
  %call20 = call i64 @free(i64 %call4)
  %call21 = call i64 @free(i64 %call5)
  %call22 = call i64 @free(i64 %call6)
  %call23 = call i64 @free(i64 %call7)
  %call24 = call i64 @free(i64 %call14)
  ret i64 %call17
}

declare i64 @crypto_p256_fe_eq(i64, i64)

define i64 @crypto_p256_pt_add_full(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %p_pt = alloca i64, align 8
  store i64 %1, ptr %p_pt, align 4
  %q_pt = alloca i64, align 8
  store i64 %2, ptr %q_pt, align 4
  %p_pt1 = load i64, ptr %p_pt, align 4
  %call = call i64 @crypto_p256_pt_is_infinity(i64 %p_pt1)
  %eq = icmp eq i64 %call, 1
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %r2 = load i64, ptr %r, align 4
  %q_pt3 = load i64, ptr %q_pt, align 4
  %call4 = call i64 @crypto_p256_pt_copy(i64 %r2, i64 %q_pt3)
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %q_pt5 = load i64, ptr %q_pt, align 4
  %call6 = call i64 @crypto_p256_pt_is_infinity(i64 %q_pt5)
  %eq7 = icmp eq i64 %call6, 1
  %eq.i648 = zext i1 %eq7 to i64
  %cond9 = trunc i64 %eq.i648 to i1
  br i1 %cond9, label %then10, label %else11

then10:                                           ; preds = %merge
  %r13 = load i64, ptr %r, align 4
  %p_pt14 = load i64, ptr %p_pt, align 4
  %call15 = call i64 @crypto_p256_pt_copy(i64 %r13, i64 %p_pt14)
  ret i64 0

else11:                                           ; preds = %merge
  br label %merge12

merge12:                                          ; preds = %else11
  %call16 = call i64 @crypto_p256_fe_alloc()
  %call17 = call i64 @crypto_p256_fe_alloc()
  %call18 = call i64 @crypto_p256_fe_alloc()
  %call19 = call i64 @crypto_p256_fe_alloc()
  %call20 = call i64 @crypto_p256_fe_alloc()
  %call21 = call i64 @crypto_p256_fe_alloc()
  %call22 = call i64 @crypto_p256_fe_alloc()
  %call23 = call i64 @crypto_p256_fe_alloc()
  %q_pt24 = load i64, ptr %q_pt, align 4
  %call25 = call i64 @_p256_pt_z(i64 %q_pt24)
  %call26 = call i64 @crypto_p256_field_sqr(i64 %call16, i64 %call25)
  %p_pt27 = load i64, ptr %p_pt, align 4
  %call28 = call i64 @_p256_pt_x(i64 %p_pt27)
  %call29 = call i64 @crypto_p256_field_mul(i64 %call17, i64 %call28, i64 %call16)
  %p_pt30 = load i64, ptr %p_pt, align 4
  %call31 = call i64 @_p256_pt_z(i64 %p_pt30)
  %call32 = call i64 @crypto_p256_field_sqr(i64 %call18, i64 %call31)
  %q_pt33 = load i64, ptr %q_pt, align 4
  %call34 = call i64 @_p256_pt_x(i64 %q_pt33)
  %call35 = call i64 @crypto_p256_field_mul(i64 %call19, i64 %call34, i64 %call18)
  %q_pt36 = load i64, ptr %q_pt, align 4
  %call37 = call i64 @_p256_pt_z(i64 %q_pt36)
  %call38 = call i64 @crypto_p256_field_mul(i64 %call20, i64 %call16, i64 %call37)
  %p_pt39 = load i64, ptr %p_pt, align 4
  %call40 = call i64 @_p256_pt_y(i64 %p_pt39)
  %call41 = call i64 @crypto_p256_field_mul(i64 %call20, i64 %call40, i64 %call20)
  %p_pt42 = load i64, ptr %p_pt, align 4
  %call43 = call i64 @_p256_pt_z(i64 %p_pt42)
  %call44 = call i64 @crypto_p256_field_mul(i64 %call21, i64 %call18, i64 %call43)
  %q_pt45 = load i64, ptr %q_pt, align 4
  %call46 = call i64 @_p256_pt_y(i64 %q_pt45)
  %call47 = call i64 @crypto_p256_field_mul(i64 %call21, i64 %call46, i64 %call21)
  %call48 = call i64 @crypto_p256_field_sub(i64 %call22, i64 %call19, i64 %call17)
  %call49 = call i64 @crypto_p256_fe_is_zero(i64 %call22)
  %eq50 = icmp eq i64 %call49, 1
  %eq.i6451 = zext i1 %eq50 to i64
  %cond52 = trunc i64 %eq.i6451 to i1
  br i1 %cond52, label %then53, label %else54

then53:                                           ; preds = %merge12
  %call56 = call i64 @crypto_p256_field_sub(i64 %call23, i64 %call21, i64 %call20)
  %call57 = call i64 @crypto_p256_fe_is_zero(i64 %call23)
  %eq58 = icmp eq i64 %call57, 1
  %eq.i6459 = zext i1 %eq58 to i64
  %cond60 = trunc i64 %eq.i6459 to i1
  br i1 %cond60, label %then61, label %else62

else54:                                           ; preds = %merge12
  br label %merge55

merge55:                                          ; preds = %else54
  %call85 = call i64 @crypto_p256_field_sub(i64 %call23, i64 %call21, i64 %call20)
  %call86 = call i64 @crypto_p256_field_sqr(i64 %call16, i64 %call22)
  %call87 = call i64 @crypto_p256_field_mul(i64 %call18, i64 %call16, i64 %call22)
  %call88 = call i64 @crypto_p256_field_mul(i64 %call19, i64 %call17, i64 %call16)
  %call89 = call i64 @crypto_p256_field_sqr(i64 %call21, i64 %call23)
  %call90 = call i64 @crypto_p256_field_sub(i64 %call21, i64 %call21, i64 %call18)
  %call91 = call i64 @crypto_p256_field_sub(i64 %call21, i64 %call21, i64 %call19)
  %call92 = call i64 @crypto_p256_field_sub(i64 %call21, i64 %call21, i64 %call19)
  %r93 = load i64, ptr %r, align 4
  %call94 = call i64 @_p256_pt_x(i64 %r93)
  %call95 = call i64 @crypto_p256_fe_copy(i64 %call94, i64 %call21)
  %call96 = call i64 @crypto_p256_field_sub(i64 %call16, i64 %call19, i64 %call21)
  %call97 = call i64 @crypto_p256_field_mul(i64 %call16, i64 %call23, i64 %call16)
  %call98 = call i64 @crypto_p256_field_mul(i64 %call17, i64 %call20, i64 %call18)
  %call99 = call i64 @crypto_p256_field_sub(i64 %call16, i64 %call16, i64 %call17)
  %r100 = load i64, ptr %r, align 4
  %call101 = call i64 @_p256_pt_y(i64 %r100)
  %call102 = call i64 @crypto_p256_fe_copy(i64 %call101, i64 %call16)
  %p_pt103 = load i64, ptr %p_pt, align 4
  %call104 = call i64 @_p256_pt_z(i64 %p_pt103)
  %call105 = call i64 @crypto_p256_field_mul(i64 %call16, i64 %call22, i64 %call104)
  %q_pt106 = load i64, ptr %q_pt, align 4
  %call107 = call i64 @_p256_pt_z(i64 %q_pt106)
  %call108 = call i64 @crypto_p256_field_mul(i64 %call16, i64 %call16, i64 %call107)
  %r109 = load i64, ptr %r, align 4
  %call110 = call i64 @_p256_pt_z(i64 %r109)
  %call111 = call i64 @crypto_p256_fe_copy(i64 %call110, i64 %call16)
  %call112 = call i64 @free(i64 %call16)
  %call113 = call i64 @free(i64 %call17)
  %call114 = call i64 @free(i64 %call18)
  %call115 = call i64 @free(i64 %call19)
  %call116 = call i64 @free(i64 %call20)
  %call117 = call i64 @free(i64 %call21)
  %call118 = call i64 @free(i64 %call22)
  %call119 = call i64 @free(i64 %call23)
  ret i64 0

then61:                                           ; preds = %then53
  %r64 = load i64, ptr %r, align 4
  %p_pt65 = load i64, ptr %p_pt, align 4
  %call66 = call i64 @crypto_p256_pt_double(i64 %r64, i64 %p_pt65)
  br label %merge63

else62:                                           ; preds = %then53
  br label %merge63

merge63:                                          ; preds = %else62, %then61
  %ifval = phi i64 [ %call66, %then61 ], [ 0, %else62 ]
  %call67 = call i64 @crypto_p256_fe_is_zero(i64 %call23)
  %eq68 = icmp eq i64 %call67, 0
  %eq.i6469 = zext i1 %eq68 to i64
  %cond70 = trunc i64 %eq.i6469 to i1
  br i1 %cond70, label %then71, label %else72

then71:                                           ; preds = %merge63
  %r74 = load i64, ptr %r, align 4
  %call75 = call i64 @crypto_p256_pt_set_infinity(i64 %r74)
  br label %merge73

else72:                                           ; preds = %merge63
  br label %merge73

merge73:                                          ; preds = %else72, %then71
  %ifval76 = phi i64 [ %call75, %then71 ], [ 0, %else72 ]
  %call77 = call i64 @free(i64 %call16)
  %call78 = call i64 @free(i64 %call17)
  %call79 = call i64 @free(i64 %call18)
  %call80 = call i64 @free(i64 %call19)
  %call81 = call i64 @free(i64 %call20)
  %call82 = call i64 @free(i64 %call21)
  %call83 = call i64 @free(i64 %call22)
  %call84 = call i64 @free(i64 %call23)
  ret i64 0
}
