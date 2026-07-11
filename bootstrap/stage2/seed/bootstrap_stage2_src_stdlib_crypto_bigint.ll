; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/bigint.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/bigint.vl"
target triple = "arm64-apple-darwin24.6.0"

@MASK32 = constant i64 4294967295
@BASE = constant i64 4294967296
@MAX_LIMBS = constant i64 64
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
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>

declare i64 @calloc(i64, i64)

declare i64 @free(i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

declare i64 @__vela_crypto_lshr(i64, i64)

define internal i64 @_bigint_w_get(i64 %0, i64 %1) {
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

define internal i64 @_bigint_w_set(i64 %0, i64 %1, i64 %2) {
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

define i64 @crypto_bigint_zero() {
entry:
  %call = call i64 @calloc(i64 65, i64 8)
  %call1 = call i64 @_bigint_w_set(i64 %call, i64 0, i64 0)
  ret i64 %call
}

define i64 @crypto_bigint_from_i64(i64 %0) {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 4
  %call = call i64 @calloc(i64 65, i64 8)
  %val1 = load i64, ptr %val, align 4
  %eq = icmp eq i64 %val1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %call2 = call i64 @_bigint_w_set(i64 %call, i64 0, i64 0)
  ret i64 %call

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %val3 = load i64, ptr %val, align 4
  %and = and i64 %val3, 4294967295
  %val4 = load i64, ptr %val, align 4
  %shr = ashr i64 %val4, 32
  %and5 = and i64 %shr, 4294967295
  %eq6 = icmp eq i64 %and5, 0
  %eq.i647 = zext i1 %eq6 to i64
  %cond8 = trunc i64 %eq.i647 to i1
  br i1 %cond8, label %then9, label %else10

then9:                                            ; preds = %merge
  %call12 = call i64 @_bigint_w_set(i64 %call, i64 0, i64 1)
  %call13 = call i64 @_bigint_w_set(i64 %call, i64 1, i64 %and)
  br label %merge11

else10:                                           ; preds = %merge
  %call14 = call i64 @_bigint_w_set(i64 %call, i64 0, i64 2)
  %call15 = call i64 @_bigint_w_set(i64 %call, i64 1, i64 %and)
  %call16 = call i64 @_bigint_w_set(i64 %call, i64 2, i64 %and5)
  br label %merge11

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %call13, %then9 ], [ %call16, %else10 ]
  ret i64 %call
}

define i64 @crypto_bigint_len(i64 %0) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @_bigint_w_get(i64 %a1, i64 0)
  ret i64 %call
}

define i64 @crypto_bigint_limb(i64 %0, i64 %1) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %idx1 = load i64, ptr %idx, align 4
  %a2 = load i64, ptr %a, align 4
  %call = call i64 @crypto_bigint_len(i64 %a2)
  %ge = icmp sge i64 %idx1, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %a3 = load i64, ptr %a, align 4
  %idx4 = load i64, ptr %idx, align 4
  %add = add i64 %idx4, 1
  %call5 = call i64 @_bigint_w_get(i64 %a3, i64 %add)
  ret i64 %call5
}

define i64 @crypto_bigint_set_limb(i64 %0, i64 %1, i64 %2) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %val = alloca i64, align 8
  store i64 %2, ptr %val, align 4
  %a1 = load i64, ptr %a, align 4
  %idx2 = load i64, ptr %idx, align 4
  %add = add i64 %idx2, 1
  %val3 = load i64, ptr %val, align 4
  %call = call i64 @_bigint_w_set(i64 %a1, i64 %add, i64 %val3)
  ret i64 0
}

define i64 @crypto_bigint_set_len(i64 %0, i64 %1) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %len = alloca i64, align 8
  store i64 %1, ptr %len, align 4
  %a1 = load i64, ptr %a, align 4
  %len2 = load i64, ptr %len, align 4
  %call = call i64 @_bigint_w_set(i64 %a1, i64 0, i64 %len2)
  ret i64 0
}

define internal i64 @_bigint_normalize(i64 %0) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %len = alloca i64, align 8
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @crypto_bigint_len(i64 %a1)
  store i64 %call, ptr %len, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge, %entry
  %len2 = load i64, ptr %len, align 4
  %gt = icmp sgt i64 %len2, 0
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %a3 = load i64, ptr %a, align 4
  %len4 = load i64, ptr %len, align 4
  %sub = sub i64 %len4, 1
  %call5 = call i64 @crypto_bigint_limb(i64 %a3, i64 %sub)
  %ne = icmp ne i64 %call5, 0
  %ne.i64 = zext i1 %ne to i64
  %cond6 = trunc i64 %ne.i64 to i1
  br i1 %cond6, label %then, label %else

while.end:                                        ; preds = %while.cond
  %a12 = load i64, ptr %a, align 4
  %call13 = call i64 @crypto_bigint_set_len(i64 %a12, i64 0)
  ret i64 0

then:                                             ; preds = %while.body
  %a7 = load i64, ptr %a, align 4
  %len8 = load i64, ptr %len, align 4
  %call9 = call i64 @crypto_bigint_set_len(i64 %a7, i64 %len8)
  ret i64 0

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else
  %len10 = load i64, ptr %len, align 4
  %sub11 = sub i64 %len10, 1
  store i64 %sub11, ptr %len, align 4
  br label %while.cond
}

define internal i64 @_bigint_copy(i64 %0, i64 %1) {
entry:
  %dst = alloca i64, align 8
  store i64 %0, ptr %dst, align 4
  %src = alloca i64, align 8
  store i64 %1, ptr %src, align 4
  %src1 = load i64, ptr %src, align 4
  %call = call i64 @crypto_bigint_len(i64 %src1)
  %dst2 = load i64, ptr %dst, align 4
  %call3 = call i64 @crypto_bigint_set_len(i64 %dst2, i64 %call)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i4 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i4, %call
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %dst5 = load i64, ptr %dst, align 4
  %i6 = load i64, ptr %i, align 4
  %src7 = load i64, ptr %src, align 4
  %i8 = load i64, ptr %i, align 4
  %call9 = call i64 @crypto_bigint_limb(i64 %src7, i64 %i8)
  %call10 = call i64 @crypto_bigint_set_limb(i64 %dst5, i64 %i6, i64 %call9)
  %i11 = load i64, ptr %i, align 4
  %add = add i64 %i11, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  ret i64 0
}

define i64 @crypto_bigint_compare(i64 %0, i64 %1) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @crypto_bigint_len(i64 %a1)
  %b2 = load i64, ptr %b, align 4
  %call3 = call i64 @crypto_bigint_len(i64 %b2)
  %gt = icmp sgt i64 %call, %call3
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 1

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %lt = icmp slt i64 %call, %call3
  %lt.i64 = zext i1 %lt to i64
  %cond4 = trunc i64 %lt.i64 to i1
  br i1 %cond4, label %then5, label %else6

then5:                                            ; preds = %merge
  ret i64 -1

else6:                                            ; preds = %merge
  br label %merge7

merge7:                                           ; preds = %else6
  %i = alloca i64, align 8
  %sub = sub i64 %call, 1
  store i64 %sub, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge27, %merge7
  %i8 = load i64, ptr %i, align 4
  %ge = icmp sge i64 %i8, 0
  %ge.i64 = zext i1 %ge to i64
  %cond9 = trunc i64 %ge.i64 to i1
  br i1 %cond9, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %a10 = load i64, ptr %a, align 4
  %i11 = load i64, ptr %i, align 4
  %call12 = call i64 @crypto_bigint_limb(i64 %a10, i64 %i11)
  %b13 = load i64, ptr %b, align 4
  %i14 = load i64, ptr %i, align 4
  %call15 = call i64 @crypto_bigint_limb(i64 %b13, i64 %i14)
  %gt16 = icmp sgt i64 %call12, %call15
  %gt.i6417 = zext i1 %gt16 to i64
  %cond18 = trunc i64 %gt.i6417 to i1
  br i1 %cond18, label %then19, label %else20

while.end:                                        ; preds = %while.cond
  ret i64 0

then19:                                           ; preds = %while.body
  ret i64 1

else20:                                           ; preds = %while.body
  br label %merge21

merge21:                                          ; preds = %else20
  %lt22 = icmp slt i64 %call12, %call15
  %lt.i6423 = zext i1 %lt22 to i64
  %cond24 = trunc i64 %lt.i6423 to i1
  br i1 %cond24, label %then25, label %else26

then25:                                           ; preds = %merge21
  ret i64 -1

else26:                                           ; preds = %merge21
  br label %merge27

merge27:                                          ; preds = %else26
  %i28 = load i64, ptr %i, align 4
  %sub29 = sub i64 %i28, 1
  store i64 %sub29, ptr %i, align 4
  br label %while.cond
}

define i64 @crypto_bigint_add(i64 %0, i64 %1, i64 %2) {
entry:
  %c = alloca i64, align 8
  store i64 %0, ptr %c, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %2, ptr %b, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @crypto_bigint_len(i64 %a1)
  %b2 = load i64, ptr %b, align 4
  %call3 = call i64 @crypto_bigint_len(i64 %b2)
  %max_len = alloca i64, align 8
  store i64 %call, ptr %max_len, align 4
  %max_len4 = load i64, ptr %max_len, align 4
  %gt = icmp sgt i64 %call3, %max_len4
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  store i64 %call3, ptr %max_len, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call3, %then ], [ 0, %else ]
  %carry = alloca i64, align 8
  store i64 0, ptr %carry, align 4
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %merge
  %i5 = load i64, ptr %i, align 4
  %max_len6 = load i64, ptr %max_len, align 4
  %lt = icmp slt i64 %i5, %max_len6
  %lt.i64 = zext i1 %lt to i64
  %cond7 = trunc i64 %lt.i64 to i1
  br i1 %cond7, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %a8 = load i64, ptr %a, align 4
  %i9 = load i64, ptr %i, align 4
  %call10 = call i64 @crypto_bigint_limb(i64 %a8, i64 %i9)
  %b11 = load i64, ptr %b, align 4
  %i12 = load i64, ptr %i, align 4
  %call13 = call i64 @crypto_bigint_limb(i64 %b11, i64 %i12)
  %add = add i64 %call10, %call13
  %carry14 = load i64, ptr %carry, align 4
  %add15 = add i64 %add, %carry14
  %c16 = load i64, ptr %c, align 4
  %i17 = load i64, ptr %i, align 4
  %and = and i64 %add15, 4294967295
  %call18 = call i64 @crypto_bigint_set_limb(i64 %c16, i64 %i17, i64 %and)
  %shr = ashr i64 %add15, 32
  store i64 %shr, ptr %carry, align 4
  %i19 = load i64, ptr %i, align 4
  %add20 = add i64 %i19, 1
  store i64 %add20, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %carry21 = load i64, ptr %carry, align 4
  %ne = icmp ne i64 %carry21, 0
  %ne.i64 = zext i1 %ne to i64
  %cond22 = trunc i64 %ne.i64 to i1
  br i1 %cond22, label %then23, label %else24

then23:                                           ; preds = %while.end
  %c26 = load i64, ptr %c, align 4
  %max_len27 = load i64, ptr %max_len, align 4
  %carry28 = load i64, ptr %carry, align 4
  %call29 = call i64 @crypto_bigint_set_limb(i64 %c26, i64 %max_len27, i64 %carry28)
  %c30 = load i64, ptr %c, align 4
  %max_len31 = load i64, ptr %max_len, align 4
  %add32 = add i64 %max_len31, 1
  %call33 = call i64 @crypto_bigint_set_len(i64 %c30, i64 %add32)
  br label %merge25

else24:                                           ; preds = %while.end
  %c34 = load i64, ptr %c, align 4
  %max_len35 = load i64, ptr %max_len, align 4
  %call36 = call i64 @crypto_bigint_set_len(i64 %c34, i64 %max_len35)
  br label %merge25

merge25:                                          ; preds = %else24, %then23
  %ifval37 = phi i64 [ %call33, %then23 ], [ %call36, %else24 ]
  %c38 = load i64, ptr %c, align 4
  %call39 = call i64 @_bigint_normalize(i64 %c38)
  ret i64 0
}

define i64 @crypto_bigint_sub(i64 %0, i64 %1, i64 %2) {
entry:
  %c = alloca i64, align 8
  store i64 %0, ptr %c, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %2, ptr %b, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @crypto_bigint_len(i64 %a1)
  %borrow = alloca i64, align 8
  store i64 0, ptr %borrow, align 4
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i2, %call
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %a3 = load i64, ptr %a, align 4
  %i4 = load i64, ptr %i, align 4
  %call5 = call i64 @crypto_bigint_limb(i64 %a3, i64 %i4)
  %b6 = load i64, ptr %b, align 4
  %i7 = load i64, ptr %i, align 4
  %call8 = call i64 @crypto_bigint_limb(i64 %b6, i64 %i7)
  %sub = sub i64 %call5, %call8
  %borrow9 = load i64, ptr %borrow, align 4
  %sub10 = sub i64 %sub, %borrow9
  %lt11 = icmp slt i64 %sub10, 0
  %lt.i6412 = zext i1 %lt11 to i64
  %cond13 = trunc i64 %lt.i6412 to i1
  br i1 %cond13, label %then, label %else

while.end:                                        ; preds = %while.cond
  %c23 = load i64, ptr %c, align 4
  %call24 = call i64 @crypto_bigint_set_len(i64 %c23, i64 %call)
  %c25 = load i64, ptr %c, align 4
  %call26 = call i64 @_bigint_normalize(i64 %c25)
  ret i64 0

then:                                             ; preds = %while.body
  %c14 = load i64, ptr %c, align 4
  %i15 = load i64, ptr %i, align 4
  %add = add i64 %sub10, 4294967296
  %and = and i64 %add, 4294967295
  %call16 = call i64 @crypto_bigint_set_limb(i64 %c14, i64 %i15, i64 %and)
  store i64 1, ptr %borrow, align 4
  br label %merge

else:                                             ; preds = %while.body
  %c17 = load i64, ptr %c, align 4
  %i18 = load i64, ptr %i, align 4
  %and19 = and i64 %sub10, 4294967295
  %call20 = call i64 @crypto_bigint_set_limb(i64 %c17, i64 %i18, i64 %and19)
  store i64 0, ptr %borrow, align 4
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ]
  %i21 = load i64, ptr %i, align 4
  %add22 = add i64 %i21, 1
  store i64 %add22, ptr %i, align 4
  br label %while.cond
}

define i64 @crypto_bigint_mul(i64 %0, i64 %1, i64 %2) {
entry:
  %c = alloca i64, align 8
  store i64 %0, ptr %c, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %2, ptr %b, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @crypto_bigint_len(i64 %a1)
  %b2 = load i64, ptr %b, align 4
  %call3 = call i64 @crypto_bigint_len(i64 %b2)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %c4 = load i64, ptr %c, align 4
  %call5 = call i64 @crypto_bigint_set_len(i64 %c4, i64 0)
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %eq6 = icmp eq i64 %call3, 0
  %eq.i647 = zext i1 %eq6 to i64
  %cond8 = trunc i64 %eq.i647 to i1
  br i1 %cond8, label %then9, label %else10

then9:                                            ; preds = %merge
  %c12 = load i64, ptr %c, align 4
  %call13 = call i64 @crypto_bigint_set_len(i64 %c12, i64 0)
  ret i64 0

else10:                                           ; preds = %merge
  br label %merge11

merge11:                                          ; preds = %else10
  %add = add i64 %call, %call3
  %k = alloca i64, align 8
  store i64 0, ptr %k, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %merge11
  %k14 = load i64, ptr %k, align 4
  %lt = icmp slt i64 %k14, %add
  %lt.i64 = zext i1 %lt to i64
  %cond15 = trunc i64 %lt.i64 to i1
  br i1 %cond15, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %c16 = load i64, ptr %c, align 4
  %k17 = load i64, ptr %k, align 4
  %call18 = call i64 @crypto_bigint_set_limb(i64 %c16, i64 %k17, i64 0)
  %k19 = load i64, ptr %k, align 4
  %add20 = add i64 %k19, 1
  store i64 %add20, ptr %k, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %c21 = load i64, ptr %c, align 4
  %call22 = call i64 @crypto_bigint_set_len(i64 %c21, i64 %add)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond23

while.cond23:                                     ; preds = %merge63, %while.end
  %i26 = load i64, ptr %i, align 4
  %lt27 = icmp slt i64 %i26, %call
  %lt.i6428 = zext i1 %lt27 to i64
  %cond29 = trunc i64 %lt.i6428 to i1
  br i1 %cond29, label %while.body24, label %while.end25

while.body24:                                     ; preds = %while.cond23
  %carry = alloca i64, align 8
  store i64 0, ptr %carry, align 4
  %j = alloca i64, align 8
  store i64 0, ptr %j, align 4
  br label %while.cond30

while.end25:                                      ; preds = %while.cond23
  %c76 = load i64, ptr %c, align 4
  %call77 = call i64 @_bigint_normalize(i64 %c76)
  ret i64 0

while.cond30:                                     ; preds = %while.body31, %while.body24
  %j33 = load i64, ptr %j, align 4
  %lt34 = icmp slt i64 %j33, %call3
  %lt.i6435 = zext i1 %lt34 to i64
  %cond36 = trunc i64 %lt.i6435 to i1
  br i1 %cond36, label %while.body31, label %while.end32

while.body31:                                     ; preds = %while.cond30
  %c37 = load i64, ptr %c, align 4
  %i38 = load i64, ptr %i, align 4
  %j39 = load i64, ptr %j, align 4
  %add40 = add i64 %i38, %j39
  %call41 = call i64 @crypto_bigint_limb(i64 %c37, i64 %add40)
  %a42 = load i64, ptr %a, align 4
  %i43 = load i64, ptr %i, align 4
  %call44 = call i64 @crypto_bigint_limb(i64 %a42, i64 %i43)
  %b45 = load i64, ptr %b, align 4
  %j46 = load i64, ptr %j, align 4
  %call47 = call i64 @crypto_bigint_limb(i64 %b45, i64 %j46)
  %mul = mul i64 %call44, %call47
  %add48 = add i64 %call41, %mul
  %carry49 = load i64, ptr %carry, align 4
  %add50 = add i64 %add48, %carry49
  %c51 = load i64, ptr %c, align 4
  %i52 = load i64, ptr %i, align 4
  %j53 = load i64, ptr %j, align 4
  %add54 = add i64 %i52, %j53
  %and = and i64 %add50, 4294967295
  %call55 = call i64 @crypto_bigint_set_limb(i64 %c51, i64 %add54, i64 %and)
  %call56 = call i64 @__vela_crypto_lshr(i64 %add50, i64 32)
  store i64 %call56, ptr %carry, align 4
  %j57 = load i64, ptr %j, align 4
  %add58 = add i64 %j57, 1
  store i64 %add58, ptr %j, align 4
  br label %while.cond30

while.end32:                                      ; preds = %while.cond30
  %carry59 = load i64, ptr %carry, align 4
  %ne = icmp ne i64 %carry59, 0
  %ne.i64 = zext i1 %ne to i64
  %cond60 = trunc i64 %ne.i64 to i1
  br i1 %cond60, label %then61, label %else62

then61:                                           ; preds = %while.end32
  %c64 = load i64, ptr %c, align 4
  %i65 = load i64, ptr %i, align 4
  %add66 = add i64 %i65, %call3
  %c67 = load i64, ptr %c, align 4
  %i68 = load i64, ptr %i, align 4
  %add69 = add i64 %i68, %call3
  %call70 = call i64 @crypto_bigint_limb(i64 %c67, i64 %add69)
  %carry71 = load i64, ptr %carry, align 4
  %add72 = add i64 %call70, %carry71
  %call73 = call i64 @crypto_bigint_set_limb(i64 %c64, i64 %add66, i64 %add72)
  br label %merge63

else62:                                           ; preds = %while.end32
  br label %merge63

merge63:                                          ; preds = %else62, %then61
  %ifval = phi i64 [ %call73, %then61 ], [ 0, %else62 ]
  %i74 = load i64, ptr %i, align 4
  %add75 = add i64 %i74, 1
  store i64 %add75, ptr %i, align 4
  br label %while.cond23
}

define i64 @crypto_bigint_shl(i64 %0, i64 %1, i64 %2) {
entry:
  %c = alloca i64, align 8
  store i64 %0, ptr %c, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %n = alloca i64, align 8
  store i64 %2, ptr %n, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @crypto_bigint_len(i64 %a1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %c2 = load i64, ptr %c, align 4
  %call3 = call i64 @crypto_bigint_set_len(i64 %c2, i64 0)
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %n4 = load i64, ptr %n, align 4
  %div = sdiv i64 %n4, 32
  %n5 = load i64, ptr %n, align 4
  %mul = mul i64 %div, 32
  %sub = sub i64 %n5, %mul
  %add = add i64 %call, %div
  %add6 = add i64 %add, 1
  %k = alloca i64, align 8
  store i64 0, ptr %k, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %merge
  %k7 = load i64, ptr %k, align 4
  %lt = icmp slt i64 %k7, %add6
  %lt.i64 = zext i1 %lt to i64
  %cond8 = trunc i64 %lt.i64 to i1
  br i1 %cond8, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %c9 = load i64, ptr %c, align 4
  %k10 = load i64, ptr %k, align 4
  %call11 = call i64 @crypto_bigint_set_limb(i64 %c9, i64 %k10, i64 0)
  %k12 = load i64, ptr %k, align 4
  %add13 = add i64 %k12, 1
  store i64 %add13, ptr %k, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  %carry = alloca i64, align 8
  store i64 0, ptr %carry, align 4
  br label %while.cond14

while.cond14:                                     ; preds = %while.body15, %while.end
  %i17 = load i64, ptr %i, align 4
  %lt18 = icmp slt i64 %i17, %call
  %lt.i6419 = zext i1 %lt18 to i64
  %cond20 = trunc i64 %lt.i6419 to i1
  br i1 %cond20, label %while.body15, label %while.end16

while.body15:                                     ; preds = %while.cond14
  %a21 = load i64, ptr %a, align 4
  %i22 = load i64, ptr %i, align 4
  %call23 = call i64 @crypto_bigint_limb(i64 %a21, i64 %i22)
  %shl = shl i64 %call23, %sub
  %carry24 = load i64, ptr %carry, align 4
  %or = or i64 %shl, %carry24
  %c25 = load i64, ptr %c, align 4
  %i26 = load i64, ptr %i, align 4
  %add27 = add i64 %i26, %div
  %and = and i64 %or, 4294967295
  %call28 = call i64 @crypto_bigint_set_limb(i64 %c25, i64 %add27, i64 %and)
  %shr = ashr i64 %or, 32
  store i64 %shr, ptr %carry, align 4
  %i29 = load i64, ptr %i, align 4
  %add30 = add i64 %i29, 1
  store i64 %add30, ptr %i, align 4
  br label %while.cond14

while.end16:                                      ; preds = %while.cond14
  %carry31 = load i64, ptr %carry, align 4
  %ne = icmp ne i64 %carry31, 0
  %ne.i64 = zext i1 %ne to i64
  %cond32 = trunc i64 %ne.i64 to i1
  br i1 %cond32, label %then33, label %else34

then33:                                           ; preds = %while.end16
  %c36 = load i64, ptr %c, align 4
  %add37 = add i64 %call, %div
  %carry38 = load i64, ptr %carry, align 4
  %and39 = and i64 %carry38, 4294967295
  %call40 = call i64 @crypto_bigint_set_limb(i64 %c36, i64 %add37, i64 %and39)
  br label %merge35

else34:                                           ; preds = %while.end16
  br label %merge35

merge35:                                          ; preds = %else34, %then33
  %ifval = phi i64 [ %call40, %then33 ], [ 0, %else34 ]
  %c41 = load i64, ptr %c, align 4
  %call42 = call i64 @crypto_bigint_set_len(i64 %c41, i64 %add6)
  %c43 = load i64, ptr %c, align 4
  %call44 = call i64 @_bigint_normalize(i64 %c43)
  ret i64 0
}

define i64 @crypto_bigint_shr(i64 %0, i64 %1, i64 %2) {
entry:
  %c = alloca i64, align 8
  store i64 %0, ptr %c, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %n = alloca i64, align 8
  store i64 %2, ptr %n, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @crypto_bigint_len(i64 %a1)
  %n2 = load i64, ptr %n, align 4
  %div = sdiv i64 %n2, 32
  %n3 = load i64, ptr %n, align 4
  %mul = mul i64 %div, 32
  %sub = sub i64 %n3, %mul
  %ge = icmp sge i64 %div, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %c4 = load i64, ptr %c, align 4
  %call5 = call i64 @crypto_bigint_set_len(i64 %c4, i64 0)
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %sub6 = sub i64 %call, %div
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge20, %merge
  %i7 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i7, %sub6
  %lt.i64 = zext i1 %lt to i64
  %cond8 = trunc i64 %lt.i64 to i1
  br i1 %cond8, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %a9 = load i64, ptr %a, align 4
  %i10 = load i64, ptr %i, align 4
  %add = add i64 %i10, %div
  %call11 = call i64 @crypto_bigint_limb(i64 %a9, i64 %add)
  %a12 = load i64, ptr %a, align 4
  %i13 = load i64, ptr %i, align 4
  %add14 = add i64 %i13, %div
  %add15 = add i64 %add14, 1
  %call16 = call i64 @crypto_bigint_limb(i64 %a12, i64 %add15)
  %shifted = alloca i64, align 8
  %shr = ashr i64 %call11, %sub
  store i64 %shr, ptr %shifted, align 4
  %gt = icmp sgt i64 %sub, 0
  %gt.i64 = zext i1 %gt to i64
  %cond17 = trunc i64 %gt.i64 to i1
  br i1 %cond17, label %then18, label %else19

while.end:                                        ; preds = %while.cond
  %c30 = load i64, ptr %c, align 4
  %call31 = call i64 @crypto_bigint_set_len(i64 %c30, i64 %sub6)
  %c32 = load i64, ptr %c, align 4
  %call33 = call i64 @_bigint_normalize(i64 %c32)
  ret i64 0

then18:                                           ; preds = %while.body
  %shifted21 = load i64, ptr %shifted, align 4
  %sub22 = sub i64 32, %sub
  %shl = shl i64 %call16, %sub22
  %and = and i64 %shl, 4294967295
  %or = or i64 %shifted21, %and
  store i64 %or, ptr %shifted, align 4
  br label %merge20

else19:                                           ; preds = %while.body
  br label %merge20

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ %or, %then18 ], [ 0, %else19 ]
  %c23 = load i64, ptr %c, align 4
  %i24 = load i64, ptr %i, align 4
  %shifted25 = load i64, ptr %shifted, align 4
  %and26 = and i64 %shifted25, 4294967295
  %call27 = call i64 @crypto_bigint_set_limb(i64 %c23, i64 %i24, i64 %and26)
  %i28 = load i64, ptr %i, align 4
  %add29 = add i64 %i28, 1
  store i64 %add29, ptr %i, align 4
  br label %while.cond
}

define internal i64 @_bigint_div_limb(i64 %0, i64 %1, i64 %2) {
entry:
  %q = alloca i64, align 8
  store i64 %0, ptr %q, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %d = alloca i64, align 8
  store i64 %2, ptr %d, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @crypto_bigint_len(i64 %a1)
  %rem = alloca i64, align 8
  store i64 0, ptr %rem, align 4
  %i = alloca i64, align 8
  %sub = sub i64 %call, 1
  store i64 %sub, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 4
  %ge = icmp sge i64 %i2, 0
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %rem3 = load i64, ptr %rem, align 4
  %mul = mul i64 %rem3, 4294967296
  %a4 = load i64, ptr %a, align 4
  %i5 = load i64, ptr %i, align 4
  %call6 = call i64 @crypto_bigint_limb(i64 %a4, i64 %i5)
  %add = add i64 %mul, %call6
  %q7 = load i64, ptr %q, align 4
  %i8 = load i64, ptr %i, align 4
  %d9 = load i64, ptr %d, align 4
  %div = sdiv i64 %add, %d9
  %call10 = call i64 @crypto_bigint_set_limb(i64 %q7, i64 %i8, i64 %div)
  %d11 = load i64, ptr %d, align 4
  %div12 = sdiv i64 %add, %d11
  %d13 = load i64, ptr %d, align 4
  %mul14 = mul i64 %div12, %d13
  %sub15 = sub i64 %add, %mul14
  store i64 %sub15, ptr %rem, align 4
  %i16 = load i64, ptr %i, align 4
  %sub17 = sub i64 %i16, 1
  store i64 %sub17, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %q18 = load i64, ptr %q, align 4
  %call19 = call i64 @crypto_bigint_set_len(i64 %q18, i64 %call)
  %q20 = load i64, ptr %q, align 4
  %call21 = call i64 @_bigint_normalize(i64 %q20)
  %rem22 = load i64, ptr %rem, align 4
  ret i64 %rem22
}

define internal i64 @_bigint_bit_len(i64 %0) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @crypto_bigint_len(i64 %a1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %top = alloca i64, align 8
  %a2 = load i64, ptr %a, align 4
  %sub = sub i64 %call, 1
  %call3 = call i64 @crypto_bigint_limb(i64 %a2, i64 %sub)
  store i64 %call3, ptr %top, align 4
  %bits = alloca i64, align 8
  store i64 0, ptr %bits, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %merge
  %top4 = load i64, ptr %top, align 4
  %gt = icmp sgt i64 %top4, 0
  %gt.i64 = zext i1 %gt to i64
  %cond5 = trunc i64 %gt.i64 to i1
  br i1 %cond5, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %bits6 = load i64, ptr %bits, align 4
  %add = add i64 %bits6, 1
  store i64 %add, ptr %bits, align 4
  %top7 = load i64, ptr %top, align 4
  %call8 = call i64 @__vela_crypto_lshr(i64 %top7, i64 1)
  store i64 %call8, ptr %top, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %sub9 = sub i64 %call, 1
  %mul = mul i64 %sub9, 32
  %bits10 = load i64, ptr %bits, align 4
  %add11 = add i64 %mul, %bits10
  ret i64 %add11
}

define i64 @crypto_bigint_mod(i64 %0, i64 %1, i64 %2) {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 4
  %a = alloca i64, align 8
  store i64 %1, ptr %a, align 4
  %m = alloca i64, align 8
  store i64 %2, ptr %m, align 4
  %call = call i64 @crypto_bigint_zero()
  %call1 = call i64 @crypto_bigint_zero()
  %r2 = load i64, ptr %r, align 4
  %a3 = load i64, ptr %a, align 4
  %call4 = call i64 @_bigint_copy(i64 %r2, i64 %a3)
  %r5 = load i64, ptr %r, align 4
  %call6 = call i64 @_bigint_bit_len(i64 %r5)
  %m7 = load i64, ptr %m, align 4
  %call8 = call i64 @_bigint_bit_len(i64 %m7)
  %eq = icmp eq i64 %call8, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %call9 = call i64 @free(i64 %call)
  %call10 = call i64 @free(i64 %call1)
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %lt = icmp slt i64 %call6, %call8
  %lt.i64 = zext i1 %lt to i64
  %cond11 = trunc i64 %lt.i64 to i1
  br i1 %cond11, label %then12, label %else13

then12:                                           ; preds = %merge
  %call15 = call i64 @free(i64 %call)
  %call16 = call i64 @free(i64 %call1)
  ret i64 0

else13:                                           ; preds = %merge
  br label %merge14

merge14:                                          ; preds = %else13
  %shift = alloca i64, align 8
  %sub = sub i64 %call6, %call8
  store i64 %sub, ptr %shift, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge29, %merge14
  %shift17 = load i64, ptr %shift, align 4
  %ge = icmp sge i64 %shift17, 0
  %ge.i64 = zext i1 %ge to i64
  %cond18 = trunc i64 %ge.i64 to i1
  br i1 %cond18, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %m19 = load i64, ptr %m, align 4
  %shift20 = load i64, ptr %shift, align 4
  %call21 = call i64 @crypto_bigint_shl(i64 %call1, i64 %m19, i64 %shift20)
  %r22 = load i64, ptr %r, align 4
  %call23 = call i64 @crypto_bigint_compare(i64 %r22, i64 %call1)
  %ge24 = icmp sge i64 %call23, 0
  %ge.i6425 = zext i1 %ge24 to i64
  %cond26 = trunc i64 %ge.i6425 to i1
  br i1 %cond26, label %then27, label %else28

while.end:                                        ; preds = %while.cond
  %call36 = call i64 @free(i64 %call)
  %call37 = call i64 @free(i64 %call1)
  ret i64 0

then27:                                           ; preds = %while.body
  %r30 = load i64, ptr %r, align 4
  %call31 = call i64 @crypto_bigint_sub(i64 %call, i64 %r30, i64 %call1)
  %r32 = load i64, ptr %r, align 4
  %call33 = call i64 @_bigint_copy(i64 %r32, i64 %call)
  br label %merge29

else28:                                           ; preds = %while.body
  br label %merge29

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ %call33, %then27 ], [ 0, %else28 ]
  %shift34 = load i64, ptr %shift, align 4
  %sub35 = sub i64 %shift34, 1
  store i64 %sub35, ptr %shift, align 4
  br label %while.cond
}

define i64 @crypto_bigint_modexp(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %result = alloca i64, align 8
  store i64 %0, ptr %result, align 4
  %base_val = alloca i64, align 8
  store i64 %1, ptr %base_val, align 4
  %exp_val = alloca i64, align 8
  store i64 %2, ptr %exp_val, align 4
  %m = alloca i64, align 8
  store i64 %3, ptr %m, align 4
  %result1 = load i64, ptr %result, align 4
  %call = call i64 @crypto_bigint_set_len(i64 %result1, i64 1)
  %result2 = load i64, ptr %result, align 4
  %call3 = call i64 @crypto_bigint_set_limb(i64 %result2, i64 0, i64 1)
  %call4 = call i64 @crypto_bigint_zero()
  %call5 = call i64 @crypto_bigint_zero()
  %call6 = call i64 @crypto_bigint_zero()
  %call7 = call i64 @crypto_bigint_zero()
  %base_val8 = load i64, ptr %base_val, align 4
  %m9 = load i64, ptr %m, align 4
  %call10 = call i64 @crypto_bigint_mod(i64 %call4, i64 %base_val8, i64 %m9)
  %exp_val11 = load i64, ptr %exp_val, align 4
  %call12 = call i64 @_bigint_copy(i64 %call7, i64 %exp_val11)
  br label %while.cond

while.cond:                                       ; preds = %merge, %entry
  %call13 = call i64 @crypto_bigint_len(i64 %call7)
  %gt = icmp sgt i64 %call13, 0
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %call14 = call i64 @crypto_bigint_limb(i64 %call7, i64 0)
  %and = and i64 %call14, 1
  %ne = icmp ne i64 %and, 0
  %ne.i64 = zext i1 %ne to i64
  %cond15 = trunc i64 %ne.i64 to i1
  br i1 %cond15, label %then, label %else

while.end:                                        ; preds = %while.cond
  %call26 = call i64 @free(i64 %call4)
  %call27 = call i64 @free(i64 %call5)
  %call28 = call i64 @free(i64 %call6)
  %call29 = call i64 @free(i64 %call7)
  ret i64 0

then:                                             ; preds = %while.body
  %result16 = load i64, ptr %result, align 4
  %call17 = call i64 @crypto_bigint_mul(i64 %call5, i64 %result16, i64 %call4)
  %result18 = load i64, ptr %result, align 4
  %m19 = load i64, ptr %m, align 4
  %call20 = call i64 @crypto_bigint_mod(i64 %result18, i64 %call5, i64 %m19)
  br label %merge

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call20, %then ], [ 0, %else ]
  %call21 = call i64 @crypto_bigint_mul(i64 %call5, i64 %call4, i64 %call4)
  %m22 = load i64, ptr %m, align 4
  %call23 = call i64 @crypto_bigint_mod(i64 %call4, i64 %call5, i64 %m22)
  %call24 = call i64 @crypto_bigint_shr(i64 %call6, i64 %call7, i64 1)
  %call25 = call i64 @_bigint_copy(i64 %call7, i64 %call6)
  br label %while.cond
}

define internal i64 @_bigint_hex_nibble(i64 %0) {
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

define i64 @crypto_bigint_to_hex(i64 %0) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %a1 = load i64, ptr %a, align 4
  %call = call i64 @crypto_bigint_len(i64 %a1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %result = alloca i64, align 8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %result, align 4
  %started = alloca i64, align 8
  store i64 0, ptr %started, align 4
  %i = alloca i64, align 8
  %sub = sub i64 %call, 1
  store i64 %sub, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.end9, %merge
  %i2 = load i64, ptr %i, align 4
  %ge = icmp sge i64 %i2, 0
  %ge.i64 = zext i1 %ge to i64
  %cond3 = trunc i64 %ge.i64 to i1
  br i1 %cond3, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %a4 = load i64, ptr %a, align 4
  %i5 = load i64, ptr %i, align 4
  %call6 = call i64 @crypto_bigint_limb(i64 %a4, i64 %i5)
  %j = alloca i64, align 8
  store i64 7, ptr %j, align 4
  br label %while.cond7

while.end:                                        ; preds = %while.cond
  %started32 = load i64, ptr %started, align 4
  %eq33 = icmp eq i64 %started32, 0
  %eq.i6434 = zext i1 %eq33 to i64
  %cond35 = trunc i64 %eq.i6434 to i1
  br i1 %cond35, label %then36, label %else37

while.cond7:                                      ; preds = %merge25, %while.body
  %j10 = load i64, ptr %j, align 4
  %ge11 = icmp sge i64 %j10, 0
  %ge.i6412 = zext i1 %ge11 to i64
  %cond13 = trunc i64 %ge.i6412 to i1
  br i1 %cond13, label %while.body8, label %while.end9

while.body8:                                      ; preds = %while.cond7
  %j14 = load i64, ptr %j, align 4
  %mul = mul i64 %j14, 4
  %shr = ashr i64 %call6, %mul
  %and = and i64 %shr, 15
  %ne = icmp ne i64 %and, 0
  %ne.i64 = zext i1 %ne to i64
  %cond15 = trunc i64 %ne.i64 to i1
  br i1 %cond15, label %then16, label %else17

while.end9:                                       ; preds = %while.cond7
  %i30 = load i64, ptr %i, align 4
  %sub31 = sub i64 %i30, 1
  store i64 %sub31, ptr %i, align 4
  br label %while.cond

then16:                                           ; preds = %while.body8
  store i64 1, ptr %started, align 4
  br label %merge18

else17:                                           ; preds = %while.body8
  br label %merge18

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 1, %then16 ], [ 0, %else17 ]
  %started19 = load i64, ptr %started, align 4
  %ne20 = icmp ne i64 %started19, 0
  %ne.i6421 = zext i1 %ne20 to i64
  %cond22 = trunc i64 %ne.i6421 to i1
  br i1 %cond22, label %then23, label %else24

then23:                                           ; preds = %merge18
  %call26 = call i64 @_bigint_hex_nibble(i64 %and)
  store i64 0, ptr %result, align 4
  br label %merge25

else24:                                           ; preds = %merge18
  br label %merge25

merge25:                                          ; preds = %else24, %then23
  %ifval27 = phi i64 [ 0, %then23 ], [ 0, %else24 ]
  %j28 = load i64, ptr %j, align 4
  %sub29 = sub i64 %j28, 1
  store i64 %sub29, ptr %j, align 4
  br label %while.cond7

then36:                                           ; preds = %while.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)

else37:                                           ; preds = %while.end
  br label %merge38

merge38:                                          ; preds = %else37
  %result39 = load i64, ptr %result, align 4
  ret i64 %result39
}
