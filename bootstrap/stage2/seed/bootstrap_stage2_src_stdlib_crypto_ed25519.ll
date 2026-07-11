; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/ed25519.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/ed25519.vl"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @calloc(i64, i64)

declare i64 @free(i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

declare i64 @__vela_crypto_lshr(i64, i64)

declare i64 @crypto_sha512_buf(i64, i64, i64)

declare i64 @crypto_sha512_state_to_hex(i64)

declare i64 @crypto_ed25519_pt_alloc()

declare i64 @crypto_ed25519_pt_set_base(i64)

declare i64 @crypto_ed25519_pt_scalarmult(i64, i64, i64)

declare i64 @crypto_ed25519_pt_encode(i64, i64)

declare i64 @crypto_ed25519_pt_decode(i64, i64)

declare i64 @crypto_ed25519_pt_add(i64, i64, i64)

declare i64 @crypto_ed25519_sc_alloc()

declare i64 @crypto_ed25519_sc_from_bytes_reduce(i64, i64, i64)

declare i64 @crypto_ed25519_sc_to_bytes(i64, i64)

declare i64 @crypto_ed25519_sc_reduce(i64, i64)

declare i64 @crypto_ed25519_sc_mul_mod(i64, i64, i64)

declare i64 @crypto_ed25519_sc_add(i64, i64, i64)

declare i64 @crypto_ed25519_sc_lt_L(i64)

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

define internal i64 @_ed25519_bytes_eq(i64 %0, i64 %1, i64 %2) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 4
  %n = alloca i64, align 8
  store i64 %2, ptr %n, align 4
  %diff = alloca i64, align 8
  store i64 0, ptr %diff, align 4
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 4
  %n2 = load i64, ptr %n, align 4
  %lt = icmp slt i64 %i1, %n2
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %diff3 = load i64, ptr %diff, align 4
  %a4 = load i64, ptr %a, align 4
  %i5 = load i64, ptr %i, align 4
  %call = call i64 @_ed25519_w_get(i64 %a4, i64 %i5)
  %b6 = load i64, ptr %b, align 4
  %i7 = load i64, ptr %i, align 4
  %call8 = call i64 @_ed25519_w_get(i64 %b6, i64 %i7)
  %xor = xor i64 %call, %call8
  %or = or i64 %diff3, %xor
  store i64 %or, ptr %diff, align 4
  %i9 = load i64, ptr %i, align 4
  %add = add i64 %i9, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %diff10 = load i64, ptr %diff, align 4
  %eq = icmp eq i64 %diff10, 0
  %eq.i64 = zext i1 %eq to i64
  %cond11 = trunc i64 %eq.i64 to i1
  br i1 %cond11, label %then, label %else

then:                                             ; preds = %while.end
  ret i64 1

else:                                             ; preds = %while.end
  br label %merge

merge:                                            ; preds = %else
  ret i64 0
}

define internal i64 @_ed25519_sha512_bytes(i64 %0, i64 %1, i64 %2) {
entry:
  %buf = alloca i64, align 8
  store i64 %0, ptr %buf, align 4
  %len = alloca i64, align 8
  store i64 %1, ptr %len, align 4
  %out = alloca i64, align 8
  store i64 %2, ptr %out, align 4
  %call = call i64 @calloc(i64 8, i64 8)
  %buf1 = load i64, ptr %buf, align 4
  %len2 = load i64, ptr %len, align 4
  %call3 = call i64 @crypto_sha512_buf(i64 %buf1, i64 %len2, i64 %call)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i4 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i4, 8
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i5 = load i64, ptr %i, align 4
  %call6 = call i64 @_ed25519_w_get(i64 %call, i64 %i5)
  %out7 = load i64, ptr %out, align 4
  %i8 = load i64, ptr %i, align 4
  %mul = mul i64 %i8, 8
  %call9 = call i64 @__vela_crypto_lshr(i64 %call6, i64 56)
  %and = and i64 %call9, 255
  %call10 = call i64 @_ed25519_w_set(i64 %out7, i64 %mul, i64 %and)
  %out11 = load i64, ptr %out, align 4
  %i12 = load i64, ptr %i, align 4
  %mul13 = mul i64 %i12, 8
  %add = add i64 %mul13, 1
  %call14 = call i64 @__vela_crypto_lshr(i64 %call6, i64 48)
  %and15 = and i64 %call14, 255
  %call16 = call i64 @_ed25519_w_set(i64 %out11, i64 %add, i64 %and15)
  %out17 = load i64, ptr %out, align 4
  %i18 = load i64, ptr %i, align 4
  %mul19 = mul i64 %i18, 8
  %add20 = add i64 %mul19, 2
  %call21 = call i64 @__vela_crypto_lshr(i64 %call6, i64 40)
  %and22 = and i64 %call21, 255
  %call23 = call i64 @_ed25519_w_set(i64 %out17, i64 %add20, i64 %and22)
  %out24 = load i64, ptr %out, align 4
  %i25 = load i64, ptr %i, align 4
  %mul26 = mul i64 %i25, 8
  %add27 = add i64 %mul26, 3
  %call28 = call i64 @__vela_crypto_lshr(i64 %call6, i64 32)
  %and29 = and i64 %call28, 255
  %call30 = call i64 @_ed25519_w_set(i64 %out24, i64 %add27, i64 %and29)
  %out31 = load i64, ptr %out, align 4
  %i32 = load i64, ptr %i, align 4
  %mul33 = mul i64 %i32, 8
  %add34 = add i64 %mul33, 4
  %call35 = call i64 @__vela_crypto_lshr(i64 %call6, i64 24)
  %and36 = and i64 %call35, 255
  %call37 = call i64 @_ed25519_w_set(i64 %out31, i64 %add34, i64 %and36)
  %out38 = load i64, ptr %out, align 4
  %i39 = load i64, ptr %i, align 4
  %mul40 = mul i64 %i39, 8
  %add41 = add i64 %mul40, 5
  %call42 = call i64 @__vela_crypto_lshr(i64 %call6, i64 16)
  %and43 = and i64 %call42, 255
  %call44 = call i64 @_ed25519_w_set(i64 %out38, i64 %add41, i64 %and43)
  %out45 = load i64, ptr %out, align 4
  %i46 = load i64, ptr %i, align 4
  %mul47 = mul i64 %i46, 8
  %add48 = add i64 %mul47, 6
  %call49 = call i64 @__vela_crypto_lshr(i64 %call6, i64 8)
  %and50 = and i64 %call49, 255
  %call51 = call i64 @_ed25519_w_set(i64 %out45, i64 %add48, i64 %and50)
  %out52 = load i64, ptr %out, align 4
  %i53 = load i64, ptr %i, align 4
  %mul54 = mul i64 %i53, 8
  %add55 = add i64 %mul54, 7
  %and56 = and i64 %call6, 255
  %call57 = call i64 @_ed25519_w_set(i64 %out52, i64 %add55, i64 %and56)
  %i58 = load i64, ptr %i, align 4
  %add59 = add i64 %i58, 1
  store i64 %add59, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %call60 = call i64 @free(i64 %call)
  ret i64 0
}

define internal i64 @_ed25519_clamp_scalar32(i64 %0) {
entry:
  %buf = alloca i64, align 8
  store i64 %0, ptr %buf, align 4
  %buf1 = load i64, ptr %buf, align 4
  %buf2 = load i64, ptr %buf, align 4
  %call = call i64 @_ed25519_w_get(i64 %buf2, i64 0)
  %and = and i64 %call, 248
  %call3 = call i64 @_ed25519_w_set(i64 %buf1, i64 0, i64 %and)
  %buf4 = load i64, ptr %buf, align 4
  %buf5 = load i64, ptr %buf, align 4
  %call6 = call i64 @_ed25519_w_get(i64 %buf5, i64 31)
  %and7 = and i64 %call6, 127
  %or = or i64 %and7, 64
  %call8 = call i64 @_ed25519_w_set(i64 %buf4, i64 31, i64 %or)
  ret i64 0
}

define i64 @crypto_ed25519_public_key(i64 %0, i64 %1) {
entry:
  %pk = alloca i64, align 8
  store i64 %0, ptr %pk, align 4
  %sk = alloca i64, align 8
  store i64 %1, ptr %sk, align 4
  %call = call i64 @calloc(i64 64, i64 8)
  %call1 = call i64 @calloc(i64 32, i64 8)
  %call2 = call i64 @crypto_ed25519_pt_alloc()
  %call3 = call i64 @crypto_ed25519_pt_alloc()
  %sk4 = load i64, ptr %sk, align 4
  %call5 = call i64 @_ed25519_sha512_bytes(i64 %sk4, i64 32, i64 %call)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i6 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i6, 32
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i7 = load i64, ptr %i, align 4
  %i8 = load i64, ptr %i, align 4
  %call9 = call i64 @_ed25519_w_get(i64 %call, i64 %i8)
  %call10 = call i64 @_ed25519_w_set(i64 %call1, i64 %i7, i64 %call9)
  %i11 = load i64, ptr %i, align 4
  %add = add i64 %i11, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %call12 = call i64 @_ed25519_clamp_scalar32(i64 %call1)
  %call13 = call i64 @crypto_ed25519_pt_set_base(i64 %call2)
  %call14 = call i64 @crypto_ed25519_pt_scalarmult(i64 %call3, i64 %call1, i64 %call2)
  %pk15 = load i64, ptr %pk, align 4
  %call16 = call i64 @crypto_ed25519_pt_encode(i64 %pk15, i64 %call3)
  %call17 = call i64 @free(i64 %call)
  %call18 = call i64 @free(i64 %call1)
  %call19 = call i64 @free(i64 %call2)
  %call20 = call i64 @free(i64 %call3)
  ret i64 0
}

define i64 @crypto_ed25519_sign(i64 %0, i64 %1, i64 %2) {
entry:
  %sig = alloca i64, align 8
  store i64 %0, ptr %sig, align 4
  %msg = alloca i64, align 8
  store i64 %1, ptr %msg, align 4
  %sk = alloca i64, align 8
  store i64 %2, ptr %sk, align 4
  %msg1 = load i64, ptr %msg, align 4
  %call = call i64 @len(i64 %msg1)
  %call2 = call i64 @calloc(i64 64, i64 8)
  %call3 = call i64 @calloc(i64 32, i64 8)
  %add = add i64 32, %call
  %call4 = call i64 @calloc(i64 %add, i64 8)
  %call5 = call i64 @calloc(i64 64, i64 8)
  %call6 = call i64 @calloc(i64 32, i64 8)
  %call7 = call i64 @crypto_ed25519_pt_alloc()
  %call8 = call i64 @crypto_ed25519_pt_alloc()
  %call9 = call i64 @crypto_ed25519_pt_alloc()
  %call10 = call i64 @calloc(i64 32, i64 8)
  %add11 = add i64 64, %call
  %call12 = call i64 @calloc(i64 %add11, i64 8)
  %call13 = call i64 @calloc(i64 64, i64 8)
  %call14 = call i64 @calloc(i64 32, i64 8)
  %call15 = call i64 @crypto_ed25519_sc_alloc()
  %call16 = call i64 @crypto_ed25519_sc_alloc()
  %call17 = call i64 @crypto_ed25519_sc_alloc()
  %call18 = call i64 @crypto_ed25519_sc_alloc()
  %call19 = call i64 @crypto_ed25519_sc_alloc()
  %sk20 = load i64, ptr %sk, align 4
  %call21 = call i64 @_ed25519_sha512_bytes(i64 %sk20, i64 32, i64 %call2)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i22 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i22, 32
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i23 = load i64, ptr %i, align 4
  %i24 = load i64, ptr %i, align 4
  %call25 = call i64 @_ed25519_w_get(i64 %call2, i64 %i24)
  %call26 = call i64 @_ed25519_w_set(i64 %call3, i64 %i23, i64 %call25)
  %i27 = load i64, ptr %i, align 4
  %add28 = add i64 %i27, 1
  store i64 %add28, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %call29 = call i64 @_ed25519_clamp_scalar32(i64 %call3)
  %call30 = call i64 @crypto_ed25519_pt_set_base(i64 %call7)
  %call31 = call i64 @crypto_ed25519_pt_scalarmult(i64 %call8, i64 %call3, i64 %call7)
  %call32 = call i64 @crypto_ed25519_pt_encode(i64 %call10, i64 %call8)
  store i64 0, ptr %i, align 4
  br label %while.cond33

while.cond33:                                     ; preds = %while.body34, %while.end
  %i36 = load i64, ptr %i, align 4
  %lt37 = icmp slt i64 %i36, 32
  %lt.i6438 = zext i1 %lt37 to i64
  %cond39 = trunc i64 %lt.i6438 to i1
  br i1 %cond39, label %while.body34, label %while.end35

while.body34:                                     ; preds = %while.cond33
  %i40 = load i64, ptr %i, align 4
  %i41 = load i64, ptr %i, align 4
  %add42 = add i64 %i41, 32
  %call43 = call i64 @_ed25519_w_get(i64 %call2, i64 %add42)
  %call44 = call i64 @_ed25519_w_set(i64 %call4, i64 %i40, i64 %call43)
  %i45 = load i64, ptr %i, align 4
  %add46 = add i64 %i45, 1
  store i64 %add46, ptr %i, align 4
  br label %while.cond33

while.end35:                                      ; preds = %while.cond33
  store i64 0, ptr %i, align 4
  br label %while.cond47

while.cond47:                                     ; preds = %while.body48, %while.end35
  %i50 = load i64, ptr %i, align 4
  %lt51 = icmp slt i64 %i50, %call
  %lt.i6452 = zext i1 %lt51 to i64
  %cond53 = trunc i64 %lt.i6452 to i1
  br i1 %cond53, label %while.body48, label %while.end49

while.body48:                                     ; preds = %while.cond47
  %i54 = load i64, ptr %i, align 4
  %add55 = add i64 %i54, 32
  %msg56 = load i64, ptr %msg, align 4
  %i57 = load i64, ptr %i, align 4
  %chr = call i64 @byte_at(i64 %msg56, i64 %i57)
  %call58 = call i64 @_ed25519_w_set(i64 %call4, i64 %add55, i64 %chr)
  %i59 = load i64, ptr %i, align 4
  %add60 = add i64 %i59, 1
  store i64 %add60, ptr %i, align 4
  br label %while.cond47

while.end49:                                      ; preds = %while.cond47
  %add61 = add i64 32, %call
  %call62 = call i64 @_ed25519_sha512_bytes(i64 %call4, i64 %add61, i64 %call5)
  %call63 = call i64 @crypto_ed25519_sc_reduce(i64 %call6, i64 %call5)
  %call64 = call i64 @crypto_ed25519_pt_scalarmult(i64 %call9, i64 %call6, i64 %call7)
  %sig65 = load i64, ptr %sig, align 4
  %call66 = call i64 @crypto_ed25519_pt_encode(i64 %sig65, i64 %call9)
  store i64 0, ptr %i, align 4
  br label %while.cond67

while.cond67:                                     ; preds = %while.body68, %while.end49
  %i70 = load i64, ptr %i, align 4
  %lt71 = icmp slt i64 %i70, 32
  %lt.i6472 = zext i1 %lt71 to i64
  %cond73 = trunc i64 %lt.i6472 to i1
  br i1 %cond73, label %while.body68, label %while.end69

while.body68:                                     ; preds = %while.cond67
  %i74 = load i64, ptr %i, align 4
  %sig75 = load i64, ptr %sig, align 4
  %i76 = load i64, ptr %i, align 4
  %call77 = call i64 @_ed25519_w_get(i64 %sig75, i64 %i76)
  %call78 = call i64 @_ed25519_w_set(i64 %call12, i64 %i74, i64 %call77)
  %i79 = load i64, ptr %i, align 4
  %add80 = add i64 %i79, 32
  %i81 = load i64, ptr %i, align 4
  %call82 = call i64 @_ed25519_w_get(i64 %call10, i64 %i81)
  %call83 = call i64 @_ed25519_w_set(i64 %call12, i64 %add80, i64 %call82)
  %i84 = load i64, ptr %i, align 4
  %add85 = add i64 %i84, 1
  store i64 %add85, ptr %i, align 4
  br label %while.cond67

while.end69:                                      ; preds = %while.cond67
  store i64 0, ptr %i, align 4
  br label %while.cond86

while.cond86:                                     ; preds = %while.body87, %while.end69
  %i89 = load i64, ptr %i, align 4
  %lt90 = icmp slt i64 %i89, %call
  %lt.i6491 = zext i1 %lt90 to i64
  %cond92 = trunc i64 %lt.i6491 to i1
  br i1 %cond92, label %while.body87, label %while.end88

while.body87:                                     ; preds = %while.cond86
  %i93 = load i64, ptr %i, align 4
  %add94 = add i64 %i93, 64
  %msg95 = load i64, ptr %msg, align 4
  %i96 = load i64, ptr %i, align 4
  %chr97 = call i64 @byte_at(i64 %msg95, i64 %i96)
  %call98 = call i64 @_ed25519_w_set(i64 %call12, i64 %add94, i64 %chr97)
  %i99 = load i64, ptr %i, align 4
  %add100 = add i64 %i99, 1
  store i64 %add100, ptr %i, align 4
  br label %while.cond86

while.end88:                                      ; preds = %while.cond86
  %add101 = add i64 64, %call
  %call102 = call i64 @_ed25519_sha512_bytes(i64 %call12, i64 %add101, i64 %call13)
  %call103 = call i64 @crypto_ed25519_sc_reduce(i64 %call14, i64 %call13)
  %call104 = call i64 @crypto_ed25519_sc_from_bytes_reduce(i64 %call15, i64 %call3, i64 32)
  %call105 = call i64 @crypto_ed25519_sc_from_bytes_reduce(i64 %call16, i64 %call6, i64 32)
  %call106 = call i64 @crypto_ed25519_sc_from_bytes_reduce(i64 %call17, i64 %call14, i64 32)
  %call107 = call i64 @crypto_ed25519_sc_mul_mod(i64 %call18, i64 %call17, i64 %call15)
  %call108 = call i64 @crypto_ed25519_sc_add(i64 %call19, i64 %call18, i64 %call16)
  %sig109 = load i64, ptr %sig, align 4
  %add110 = add i64 %sig109, 256
  %call111 = call i64 @crypto_ed25519_sc_to_bytes(i64 %add110, i64 %call19)
  %call112 = call i64 @free(i64 %call2)
  %call113 = call i64 @free(i64 %call3)
  %call114 = call i64 @free(i64 %call4)
  %call115 = call i64 @free(i64 %call5)
  %call116 = call i64 @free(i64 %call6)
  %call117 = call i64 @free(i64 %call7)
  %call118 = call i64 @free(i64 %call8)
  %call119 = call i64 @free(i64 %call9)
  %call120 = call i64 @free(i64 %call10)
  %call121 = call i64 @free(i64 %call12)
  %call122 = call i64 @free(i64 %call13)
  %call123 = call i64 @free(i64 %call14)
  %call124 = call i64 @free(i64 %call15)
  %call125 = call i64 @free(i64 %call16)
  %call126 = call i64 @free(i64 %call17)
  %call127 = call i64 @free(i64 %call18)
  %call128 = call i64 @free(i64 %call19)
  ret i64 0
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @crypto_ed25519_verify(i64 %0, i64 %1, i64 %2) {
entry:
  %sig = alloca i64, align 8
  store i64 %0, ptr %sig, align 4
  %msg = alloca i64, align 8
  store i64 %1, ptr %msg, align 4
  %pk = alloca i64, align 8
  store i64 %2, ptr %pk, align 4
  %msg1 = load i64, ptr %msg, align 4
  %call = call i64 @len(i64 %msg1)
  %call2 = call i64 @crypto_ed25519_pt_alloc()
  %sig3 = load i64, ptr %sig, align 4
  %call4 = call i64 @crypto_ed25519_pt_decode(i64 %call2, i64 %sig3)
  %eq = icmp eq i64 %call4, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %call5 = call i64 @free(i64 %call2)
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call6 = call i64 @crypto_ed25519_pt_alloc()
  %pk7 = load i64, ptr %pk, align 4
  %call8 = call i64 @crypto_ed25519_pt_decode(i64 %call6, i64 %pk7)
  %eq9 = icmp eq i64 %call8, 0
  %eq.i6410 = zext i1 %eq9 to i64
  %cond11 = trunc i64 %eq.i6410 to i1
  br i1 %cond11, label %then12, label %else13

then12:                                           ; preds = %merge
  %call15 = call i64 @free(i64 %call2)
  %call16 = call i64 @free(i64 %call6)
  ret i64 0

else13:                                           ; preds = %merge
  br label %merge14

merge14:                                          ; preds = %else13
  %call17 = call i64 @calloc(i64 32, i64 8)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %merge14
  %i18 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i18, 32
  %lt.i64 = zext i1 %lt to i64
  %cond19 = trunc i64 %lt.i64 to i1
  br i1 %cond19, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i20 = load i64, ptr %i, align 4
  %sig21 = load i64, ptr %sig, align 4
  %i22 = load i64, ptr %i, align 4
  %add = add i64 %i22, 32
  %call23 = call i64 @_ed25519_w_get(i64 %sig21, i64 %add)
  %call24 = call i64 @_ed25519_w_set(i64 %call17, i64 %i20, i64 %call23)
  %i25 = load i64, ptr %i, align 4
  %add26 = add i64 %i25, 1
  store i64 %add26, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %call27 = call i64 @crypto_ed25519_sc_lt_L(i64 %call17)
  %eq28 = icmp eq i64 %call27, 0
  %eq.i6429 = zext i1 %eq28 to i64
  %cond30 = trunc i64 %eq.i6429 to i1
  br i1 %cond30, label %then31, label %else32

then31:                                           ; preds = %while.end
  %call34 = call i64 @free(i64 %call2)
  %call35 = call i64 @free(i64 %call6)
  %call36 = call i64 @free(i64 %call17)
  ret i64 0

else32:                                           ; preds = %while.end
  br label %merge33

merge33:                                          ; preds = %else32
  %add37 = add i64 64, %call
  %call38 = call i64 @calloc(i64 %add37, i64 8)
  store i64 0, ptr %i, align 4
  br label %while.cond39

while.cond39:                                     ; preds = %while.body40, %merge33
  %i42 = load i64, ptr %i, align 4
  %lt43 = icmp slt i64 %i42, 32
  %lt.i6444 = zext i1 %lt43 to i64
  %cond45 = trunc i64 %lt.i6444 to i1
  br i1 %cond45, label %while.body40, label %while.end41

while.body40:                                     ; preds = %while.cond39
  %i46 = load i64, ptr %i, align 4
  %sig47 = load i64, ptr %sig, align 4
  %i48 = load i64, ptr %i, align 4
  %call49 = call i64 @_ed25519_w_get(i64 %sig47, i64 %i48)
  %call50 = call i64 @_ed25519_w_set(i64 %call38, i64 %i46, i64 %call49)
  %i51 = load i64, ptr %i, align 4
  %add52 = add i64 %i51, 32
  %pk53 = load i64, ptr %pk, align 4
  %i54 = load i64, ptr %i, align 4
  %call55 = call i64 @_ed25519_w_get(i64 %pk53, i64 %i54)
  %call56 = call i64 @_ed25519_w_set(i64 %call38, i64 %add52, i64 %call55)
  %i57 = load i64, ptr %i, align 4
  %add58 = add i64 %i57, 1
  store i64 %add58, ptr %i, align 4
  br label %while.cond39

while.end41:                                      ; preds = %while.cond39
  store i64 0, ptr %i, align 4
  br label %while.cond59

while.cond59:                                     ; preds = %while.body60, %while.end41
  %i62 = load i64, ptr %i, align 4
  %lt63 = icmp slt i64 %i62, %call
  %lt.i6464 = zext i1 %lt63 to i64
  %cond65 = trunc i64 %lt.i6464 to i1
  br i1 %cond65, label %while.body60, label %while.end61

while.body60:                                     ; preds = %while.cond59
  %i66 = load i64, ptr %i, align 4
  %add67 = add i64 %i66, 64
  %msg68 = load i64, ptr %msg, align 4
  %i69 = load i64, ptr %i, align 4
  %chr = call i64 @byte_at(i64 %msg68, i64 %i69)
  %call70 = call i64 @_ed25519_w_set(i64 %call38, i64 %add67, i64 %chr)
  %i71 = load i64, ptr %i, align 4
  %add72 = add i64 %i71, 1
  store i64 %add72, ptr %i, align 4
  br label %while.cond59

while.end61:                                      ; preds = %while.cond59
  %call73 = call i64 @calloc(i64 64, i64 8)
  %add74 = add i64 64, %call
  %call75 = call i64 @_ed25519_sha512_bytes(i64 %call38, i64 %add74, i64 %call73)
  %call76 = call i64 @calloc(i64 32, i64 8)
  %call77 = call i64 @crypto_ed25519_sc_reduce(i64 %call76, i64 %call73)
  %call78 = call i64 @crypto_ed25519_pt_alloc()
  %call79 = call i64 @crypto_ed25519_pt_set_base(i64 %call78)
  %call80 = call i64 @crypto_ed25519_pt_alloc()
  %call81 = call i64 @crypto_ed25519_pt_scalarmult(i64 %call80, i64 %call17, i64 %call78)
  %call82 = call i64 @crypto_ed25519_pt_alloc()
  %call83 = call i64 @crypto_ed25519_pt_scalarmult(i64 %call82, i64 %call76, i64 %call6)
  %call84 = call i64 @crypto_ed25519_pt_alloc()
  %call85 = call i64 @crypto_ed25519_pt_add(i64 %call84, i64 %call82, i64 %call2)
  %call86 = call i64 @calloc(i64 32, i64 8)
  %call87 = call i64 @calloc(i64 32, i64 8)
  %call88 = call i64 @crypto_ed25519_pt_encode(i64 %call86, i64 %call80)
  %call89 = call i64 @crypto_ed25519_pt_encode(i64 %call87, i64 %call84)
  %call90 = call i64 @_ed25519_bytes_eq(i64 %call86, i64 %call87, i64 32)
  %call91 = call i64 @free(i64 %call2)
  %call92 = call i64 @free(i64 %call6)
  %call93 = call i64 @free(i64 %call17)
  %call94 = call i64 @free(i64 %call38)
  %call95 = call i64 @free(i64 %call73)
  %call96 = call i64 @free(i64 %call76)
  %call97 = call i64 @free(i64 %call78)
  %call98 = call i64 @free(i64 %call80)
  %call99 = call i64 @free(i64 %call82)
  %call100 = call i64 @free(i64 %call84)
  %call101 = call i64 @free(i64 %call86)
  %call102 = call i64 @free(i64 %call87)
  ret i64 %call90
}
