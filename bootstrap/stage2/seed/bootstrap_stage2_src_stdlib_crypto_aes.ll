; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/aes.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/aes.vl"
target triple = "arm64-apple-darwin24.6.0"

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

define internal i64 @_aes_w_get(i64 %0, i64 %1) {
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

define internal i64 @_aes_w_set(i64 %0, i64 %1, i64 %2) {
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

define internal i64 @_aes_sbox_init() {
entry:
  %call = call i64 @calloc(i64 32, i64 8)
  %call1 = call i64 @_aes_w_set(i64 %call, i64 0, i64 7168736081098796997)
  %call2 = call i64 @_aes_w_set(i64 %call, i64 1, i64 3459159427454053238)
  %call3 = call i64 @_aes_w_set(i64 %call, i64 2, i64 -3854296788167473168)
  %call4 = call i64 @_aes_w_set(i64 %call, i64 3, i64 -5920928734954360128)
  %call5 = call i64 @_aes_w_set(i64 %call, i64 4, i64 -5188829403332741172)
  %call6 = call i64 @_aes_w_set(i64 %call, i64 5, i64 3793691086289383701)
  %call7 = call i64 @_aes_w_set(i64 %call, i64 6, i64 344283217355212186)
  %call8 = call i64 @_aes_w_set(i64 %call, i64 7, i64 509611419942498933)
  %call9 = call i64 @_aes_w_set(i64 %call, i64 8, i64 685440058931436192)
  %call10 = call i64 @_aes_w_set(i64 %call, i64 9, i64 5925565799726264196)
  %call11 = call i64 @_aes_w_set(i64 %call, i64 10, i64 6039609593741226331)
  %call12 = call i64 @_aes_w_set(i64 %call, i64 11, i64 7695453541561555151)
  %call13 = call i64 @_aes_w_set(i64 %call, i64 12, i64 -3391303998244047995)
  %call14 = call i64 @_aes_w_set(i64 %call, i64 13, i64 5042064003648233384)
  %call15 = call i64 @_aes_w_set(i64 %call, i64 14, i64 5882616523660278005)
  %call16 = call i64 @_aes_w_set(i64 %call, i64 15, i64 -4848448113263774766)
  %call17 = call i64 @_aes_w_set(i64 %call, i64 16, i64 -3671537690276838377)
  %call18 = call i64 @_aes_w_set(i64 %call, i64 17, i64 -4276310519023068813)
  %call19 = call i64 @_aes_w_set(i64 %call, i64 18, i64 6953927106521370760)
  %call20 = call i64 @_aes_w_set(i64 %call, i64 19, i64 5111225026881653723)
  %call21 = call i64 @_aes_w_set(i64 %call, i64 20, i64 -2291705444528937892)
  %call22 = call i64 @_aes_w_set(i64 %call, i64 21, i64 -4407990070916291463)
  %call23 = call i64 @_aes_w_set(i64 %call, i64 22, i64 -1745083911935537495)
  %call24 = call i64 @_aes_w_set(i64 %call, i64 23, i64 7806696291655396872)
  %call25 = call i64 @_aes_w_set(i64 %call, i64 24, i64 -5010213705470266170)
  %call26 = call i64 @_aes_w_set(i64 %call, i64 25, i64 -1667048609293694070)
  %call27 = call i64 @_aes_w_set(i64 %call, i64 26, i64 8088101431703500302)
  %call28 = call i64 @_aes_w_set(i64 %call, i64 27, i64 7004601249786043806)
  %call29 = call i64 @_aes_w_set(i64 %call, i64 28, i64 -2163812420393791852)
  %call30 = call i64 @_aes_w_set(i64 %call, i64 29, i64 -7269223310270584609)
  %call31 = call i64 @_aes_w_set(i64 %call, i64 30, i64 -8313212745002106264)
  %call32 = call i64 @_aes_w_set(i64 %call, i64 31, i64 4726858829308148502)
  ret i64 %call
}

define internal i64 @_aes_sbox_lookup(i64 %0, i64 %1) {
entry:
  %sbox = alloca i64, align 8
  store i64 %0, ptr %sbox, align 4
  %byte_val = alloca i64, align 8
  store i64 %1, ptr %byte_val, align 4
  %byte_val1 = load i64, ptr %byte_val, align 4
  %and = and i64 %byte_val1, 255
  %div = sdiv i64 %and, 8
  %mul = mul i64 %div, 8
  %sub = sub i64 %and, %mul
  %sbox2 = load i64, ptr %sbox, align 4
  %call = call i64 @_aes_w_get(i64 %sbox2, i64 %div)
  %sub3 = sub i64 7, %sub
  %mul4 = mul i64 %sub3, 8
  %ge = icmp sge i64 %call, 0
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %shr = ashr i64 %call, %mul4
  %and5 = and i64 %shr, 255
  ret i64 %and5

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %eq = icmp eq i64 %mul4, 0
  %eq.i64 = zext i1 %eq to i64
  %cond6 = trunc i64 %eq.i64 to i1
  br i1 %cond6, label %then7, label %else8

then7:                                            ; preds = %merge
  %and10 = and i64 %call, 255
  ret i64 %and10

else8:                                            ; preds = %merge
  br label %merge9

merge9:                                           ; preds = %else8
  %shr11 = ashr i64 %call, 1
  %and12 = and i64 %shr11, 9223372036854775807
  %sub13 = sub i64 %mul4, 1
  %shr14 = ashr i64 %and12, %sub13
  %and15 = and i64 %shr14, 255
  ret i64 %and15
}

define internal i64 @_aes_rcon(i64 %0) {
entry:
  %i = alloca i64, align 8
  store i64 %0, ptr %i, align 4
  %i1 = load i64, ptr %i, align 4
  %eq = icmp eq i64 %i1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 1

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %i2 = load i64, ptr %i, align 4
  %eq3 = icmp eq i64 %i2, 1
  %eq.i644 = zext i1 %eq3 to i64
  %cond5 = trunc i64 %eq.i644 to i1
  br i1 %cond5, label %then6, label %else7

then6:                                            ; preds = %merge
  ret i64 2

else7:                                            ; preds = %merge
  br label %merge8

merge8:                                           ; preds = %else7
  %i9 = load i64, ptr %i, align 4
  %eq10 = icmp eq i64 %i9, 2
  %eq.i6411 = zext i1 %eq10 to i64
  %cond12 = trunc i64 %eq.i6411 to i1
  br i1 %cond12, label %then13, label %else14

then13:                                           ; preds = %merge8
  ret i64 4

else14:                                           ; preds = %merge8
  br label %merge15

merge15:                                          ; preds = %else14
  %i16 = load i64, ptr %i, align 4
  %eq17 = icmp eq i64 %i16, 3
  %eq.i6418 = zext i1 %eq17 to i64
  %cond19 = trunc i64 %eq.i6418 to i1
  br i1 %cond19, label %then20, label %else21

then20:                                           ; preds = %merge15
  ret i64 8

else21:                                           ; preds = %merge15
  br label %merge22

merge22:                                          ; preds = %else21
  %i23 = load i64, ptr %i, align 4
  %eq24 = icmp eq i64 %i23, 4
  %eq.i6425 = zext i1 %eq24 to i64
  %cond26 = trunc i64 %eq.i6425 to i1
  br i1 %cond26, label %then27, label %else28

then27:                                           ; preds = %merge22
  ret i64 16

else28:                                           ; preds = %merge22
  br label %merge29

merge29:                                          ; preds = %else28
  %i30 = load i64, ptr %i, align 4
  %eq31 = icmp eq i64 %i30, 5
  %eq.i6432 = zext i1 %eq31 to i64
  %cond33 = trunc i64 %eq.i6432 to i1
  br i1 %cond33, label %then34, label %else35

then34:                                           ; preds = %merge29
  ret i64 32

else35:                                           ; preds = %merge29
  br label %merge36

merge36:                                          ; preds = %else35
  %i37 = load i64, ptr %i, align 4
  %eq38 = icmp eq i64 %i37, 6
  %eq.i6439 = zext i1 %eq38 to i64
  %cond40 = trunc i64 %eq.i6439 to i1
  br i1 %cond40, label %then41, label %else42

then41:                                           ; preds = %merge36
  ret i64 64

else42:                                           ; preds = %merge36
  br label %merge43

merge43:                                          ; preds = %else42
  %i44 = load i64, ptr %i, align 4
  %eq45 = icmp eq i64 %i44, 7
  %eq.i6446 = zext i1 %eq45 to i64
  %cond47 = trunc i64 %eq.i6446 to i1
  br i1 %cond47, label %then48, label %else49

then48:                                           ; preds = %merge43
  ret i64 128

else49:                                           ; preds = %merge43
  br label %merge50

merge50:                                          ; preds = %else49
  %i51 = load i64, ptr %i, align 4
  %eq52 = icmp eq i64 %i51, 8
  %eq.i6453 = zext i1 %eq52 to i64
  %cond54 = trunc i64 %eq.i6453 to i1
  br i1 %cond54, label %then55, label %else56

then55:                                           ; preds = %merge50
  ret i64 27

else56:                                           ; preds = %merge50
  br label %merge57

merge57:                                          ; preds = %else56
  %i58 = load i64, ptr %i, align 4
  %eq59 = icmp eq i64 %i58, 9
  %eq.i6460 = zext i1 %eq59 to i64
  %cond61 = trunc i64 %eq.i6460 to i1
  br i1 %cond61, label %then62, label %else63

then62:                                           ; preds = %merge57
  ret i64 54

else63:                                           ; preds = %merge57
  br label %merge64

merge64:                                          ; preds = %else63
  ret i64 0
}

define internal i64 @_aes_key_expand(i64 %0, i64 %1, i64 %2) {
entry:
  %sbox = alloca i64, align 8
  store i64 %0, ptr %sbox, align 4
  %key_buf = alloca i64, align 8
  store i64 %1, ptr %key_buf, align 4
  %key_len = alloca i64, align 8
  store i64 %2, ptr %key_len, align 4
  %key_len1 = load i64, ptr %key_len, align 4
  %div = sdiv i64 %key_len1, 4
  %add = add i64 %div, 6
  %add2 = add i64 %add, 1
  %mul = mul i64 %add2, 16
  %call = call i64 @calloc(i64 %mul, i64 8)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 4
  %key_len4 = load i64, ptr %key_len, align 4
  %lt = icmp slt i64 %i3, %key_len4
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i5 = load i64, ptr %i, align 4
  %key_buf6 = load i64, ptr %key_buf, align 4
  %i7 = load i64, ptr %i, align 4
  %call8 = call i64 @_aes_w_get(i64 %key_buf6, i64 %i7)
  %call9 = call i64 @_aes_w_set(i64 %call, i64 %i5, i64 %call8)
  %i10 = load i64, ptr %i, align 4
  %add11 = add i64 %i10, 1
  store i64 %add11, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %wi = alloca i64, align 8
  store i64 %div, ptr %wi, align 4
  br label %while.cond12

while.cond12:                                     ; preds = %merge, %while.end
  %wi15 = load i64, ptr %wi, align 4
  %add16 = add i64 %add, 1
  %mul17 = mul i64 %add16, 4
  %lt18 = icmp slt i64 %wi15, %mul17
  %lt.i6419 = zext i1 %lt18 to i64
  %cond20 = trunc i64 %lt.i6419 to i1
  br i1 %cond20, label %while.body13, label %while.end14

while.body13:                                     ; preds = %while.cond12
  %wi21 = load i64, ptr %wi, align 4
  %mul22 = mul i64 %wi21, 4
  %wi23 = load i64, ptr %wi, align 4
  %sub = sub i64 %wi23, 1
  %mul24 = mul i64 %sub, 4
  %wi25 = load i64, ptr %wi, align 4
  %sub26 = sub i64 %wi25, %div
  %mul27 = mul i64 %sub26, 4
  %t0 = alloca i64, align 8
  %call28 = call i64 @_aes_w_get(i64 %call, i64 %mul24)
  store i64 %call28, ptr %t0, align 4
  %t1 = alloca i64, align 8
  %add29 = add i64 %mul24, 1
  %call30 = call i64 @_aes_w_get(i64 %call, i64 %add29)
  store i64 %call30, ptr %t1, align 4
  %t2 = alloca i64, align 8
  %add31 = add i64 %mul24, 2
  %call32 = call i64 @_aes_w_get(i64 %call, i64 %add31)
  store i64 %call32, ptr %t2, align 4
  %t3 = alloca i64, align 8
  %add33 = add i64 %mul24, 3
  %call34 = call i64 @_aes_w_get(i64 %call, i64 %add33)
  store i64 %call34, ptr %t3, align 4
  %wi35 = load i64, ptr %wi, align 4
  %wi36 = load i64, ptr %wi, align 4
  %div37 = sdiv i64 %wi36, %div
  %mul38 = mul i64 %div37, %div
  %sub39 = sub i64 %wi35, %mul38
  %eq = icmp eq i64 %sub39, 0
  %eq.i64 = zext i1 %eq to i64
  %cond40 = trunc i64 %eq.i64 to i1
  br i1 %cond40, label %then, label %else

while.end14:                                      ; preds = %while.cond12
  ret i64 %call

then:                                             ; preds = %while.body13
  %t041 = load i64, ptr %t0, align 4
  %sbox42 = load i64, ptr %sbox, align 4
  %t143 = load i64, ptr %t1, align 4
  %call44 = call i64 @_aes_sbox_lookup(i64 %sbox42, i64 %t143)
  %wi45 = load i64, ptr %wi, align 4
  %div46 = sdiv i64 %wi45, %div
  %sub47 = sub i64 %div46, 1
  %call48 = call i64 @_aes_rcon(i64 %sub47)
  %xor = xor i64 %call44, %call48
  store i64 %xor, ptr %t0, align 4
  %sbox49 = load i64, ptr %sbox, align 4
  %t250 = load i64, ptr %t2, align 4
  %call51 = call i64 @_aes_sbox_lookup(i64 %sbox49, i64 %t250)
  store i64 %call51, ptr %t1, align 4
  %sbox52 = load i64, ptr %sbox, align 4
  %t353 = load i64, ptr %t3, align 4
  %call54 = call i64 @_aes_sbox_lookup(i64 %sbox52, i64 %t353)
  store i64 %call54, ptr %t2, align 4
  %sbox55 = load i64, ptr %sbox, align 4
  %call56 = call i64 @_aes_sbox_lookup(i64 %sbox55, i64 %t041)
  store i64 %call56, ptr %t3, align 4
  br label %merge

else:                                             ; preds = %while.body13
  %eq57 = icmp eq i64 %div, 8
  %eq.i6458 = zext i1 %eq57 to i64
  %cond59 = trunc i64 %eq.i6458 to i1
  br i1 %cond59, label %then60, label %else61

merge:                                            ; preds = %merge62, %then
  %ifval82 = phi i64 [ %call56, %then ], [ %ifval81, %merge62 ]
  %call83 = call i64 @_aes_w_get(i64 %call, i64 %mul27)
  %t084 = load i64, ptr %t0, align 4
  %xor85 = xor i64 %call83, %t084
  %and = and i64 %xor85, 255
  %call86 = call i64 @_aes_w_set(i64 %call, i64 %mul22, i64 %and)
  %add87 = add i64 %mul22, 1
  %add88 = add i64 %mul27, 1
  %call89 = call i64 @_aes_w_get(i64 %call, i64 %add88)
  %t190 = load i64, ptr %t1, align 4
  %xor91 = xor i64 %call89, %t190
  %and92 = and i64 %xor91, 255
  %call93 = call i64 @_aes_w_set(i64 %call, i64 %add87, i64 %and92)
  %add94 = add i64 %mul22, 2
  %add95 = add i64 %mul27, 2
  %call96 = call i64 @_aes_w_get(i64 %call, i64 %add95)
  %t297 = load i64, ptr %t2, align 4
  %xor98 = xor i64 %call96, %t297
  %and99 = and i64 %xor98, 255
  %call100 = call i64 @_aes_w_set(i64 %call, i64 %add94, i64 %and99)
  %add101 = add i64 %mul22, 3
  %add102 = add i64 %mul27, 3
  %call103 = call i64 @_aes_w_get(i64 %call, i64 %add102)
  %t3104 = load i64, ptr %t3, align 4
  %xor105 = xor i64 %call103, %t3104
  %and106 = and i64 %xor105, 255
  %call107 = call i64 @_aes_w_set(i64 %call, i64 %add101, i64 %and106)
  %wi108 = load i64, ptr %wi, align 4
  %add109 = add i64 %wi108, 1
  store i64 %add109, ptr %wi, align 4
  br label %while.cond12

then60:                                           ; preds = %else
  %eq63 = icmp eq i64 %sub39, 4
  %eq.i6464 = zext i1 %eq63 to i64
  %cond65 = trunc i64 %eq.i6464 to i1
  br i1 %cond65, label %then66, label %else67

else61:                                           ; preds = %else
  br label %merge62

merge62:                                          ; preds = %else61, %merge68
  %ifval81 = phi i64 [ %ifval, %merge68 ], [ 0, %else61 ]
  br label %merge

then66:                                           ; preds = %then60
  %sbox69 = load i64, ptr %sbox, align 4
  %t070 = load i64, ptr %t0, align 4
  %call71 = call i64 @_aes_sbox_lookup(i64 %sbox69, i64 %t070)
  store i64 %call71, ptr %t0, align 4
  %sbox72 = load i64, ptr %sbox, align 4
  %t173 = load i64, ptr %t1, align 4
  %call74 = call i64 @_aes_sbox_lookup(i64 %sbox72, i64 %t173)
  store i64 %call74, ptr %t1, align 4
  %sbox75 = load i64, ptr %sbox, align 4
  %t276 = load i64, ptr %t2, align 4
  %call77 = call i64 @_aes_sbox_lookup(i64 %sbox75, i64 %t276)
  store i64 %call77, ptr %t2, align 4
  %sbox78 = load i64, ptr %sbox, align 4
  %t379 = load i64, ptr %t3, align 4
  %call80 = call i64 @_aes_sbox_lookup(i64 %sbox78, i64 %t379)
  store i64 %call80, ptr %t3, align 4
  br label %merge68

else67:                                           ; preds = %then60
  br label %merge68

merge68:                                          ; preds = %else67, %then66
  %ifval = phi i64 [ %call80, %then66 ], [ 0, %else67 ]
  br label %merge62
}

define internal i64 @_aes_sub_bytes(i64 %0, i64 %1) {
entry:
  %sbox = alloca i64, align 8
  store i64 %0, ptr %sbox, align 4
  %state = alloca i64, align 8
  store i64 %1, ptr %state, align 4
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
  %state2 = load i64, ptr %state, align 4
  %i3 = load i64, ptr %i, align 4
  %sbox4 = load i64, ptr %sbox, align 4
  %state5 = load i64, ptr %state, align 4
  %i6 = load i64, ptr %i, align 4
  %call = call i64 @_aes_w_get(i64 %state5, i64 %i6)
  %call7 = call i64 @_aes_sbox_lookup(i64 %sbox4, i64 %call)
  %call8 = call i64 @_aes_w_set(i64 %state2, i64 %i3, i64 %call7)
  %i9 = load i64, ptr %i, align 4
  %add = add i64 %i9, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  ret i64 0
}

define internal i64 @_aes_shift_rows(i64 %0) {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 4
  %state1 = load i64, ptr %state, align 4
  %call = call i64 @_aes_w_get(i64 %state1, i64 1)
  %state2 = load i64, ptr %state, align 4
  %state3 = load i64, ptr %state, align 4
  %call4 = call i64 @_aes_w_get(i64 %state3, i64 5)
  %call5 = call i64 @_aes_w_set(i64 %state2, i64 1, i64 %call4)
  %state6 = load i64, ptr %state, align 4
  %state7 = load i64, ptr %state, align 4
  %call8 = call i64 @_aes_w_get(i64 %state7, i64 9)
  %call9 = call i64 @_aes_w_set(i64 %state6, i64 5, i64 %call8)
  %state10 = load i64, ptr %state, align 4
  %state11 = load i64, ptr %state, align 4
  %call12 = call i64 @_aes_w_get(i64 %state11, i64 13)
  %call13 = call i64 @_aes_w_set(i64 %state10, i64 9, i64 %call12)
  %state14 = load i64, ptr %state, align 4
  %call15 = call i64 @_aes_w_set(i64 %state14, i64 13, i64 %call)
  %state16 = load i64, ptr %state, align 4
  %call17 = call i64 @_aes_w_get(i64 %state16, i64 2)
  %state18 = load i64, ptr %state, align 4
  %call19 = call i64 @_aes_w_get(i64 %state18, i64 6)
  %state20 = load i64, ptr %state, align 4
  %state21 = load i64, ptr %state, align 4
  %call22 = call i64 @_aes_w_get(i64 %state21, i64 10)
  %call23 = call i64 @_aes_w_set(i64 %state20, i64 2, i64 %call22)
  %state24 = load i64, ptr %state, align 4
  %state25 = load i64, ptr %state, align 4
  %call26 = call i64 @_aes_w_get(i64 %state25, i64 14)
  %call27 = call i64 @_aes_w_set(i64 %state24, i64 6, i64 %call26)
  %state28 = load i64, ptr %state, align 4
  %call29 = call i64 @_aes_w_set(i64 %state28, i64 10, i64 %call17)
  %state30 = load i64, ptr %state, align 4
  %call31 = call i64 @_aes_w_set(i64 %state30, i64 14, i64 %call19)
  %state32 = load i64, ptr %state, align 4
  %call33 = call i64 @_aes_w_get(i64 %state32, i64 15)
  %state34 = load i64, ptr %state, align 4
  %state35 = load i64, ptr %state, align 4
  %call36 = call i64 @_aes_w_get(i64 %state35, i64 11)
  %call37 = call i64 @_aes_w_set(i64 %state34, i64 15, i64 %call36)
  %state38 = load i64, ptr %state, align 4
  %state39 = load i64, ptr %state, align 4
  %call40 = call i64 @_aes_w_get(i64 %state39, i64 7)
  %call41 = call i64 @_aes_w_set(i64 %state38, i64 11, i64 %call40)
  %state42 = load i64, ptr %state, align 4
  %state43 = load i64, ptr %state, align 4
  %call44 = call i64 @_aes_w_get(i64 %state43, i64 3)
  %call45 = call i64 @_aes_w_set(i64 %state42, i64 7, i64 %call44)
  %state46 = load i64, ptr %state, align 4
  %call47 = call i64 @_aes_w_set(i64 %state46, i64 3, i64 %call33)
  ret i64 0
}

define internal i64 @_aes_gf_mul2(i64 %0) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %a1 = load i64, ptr %a, align 4
  %shl = shl i64 %a1, 1
  %and = and i64 %shl, 255
  %a2 = load i64, ptr %a, align 4
  %and3 = and i64 %a2, 128
  %ne = icmp ne i64 %and3, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %xor = xor i64 %and, 27
  ret i64 %xor

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  ret i64 %and
}

define internal i64 @_aes_mix_columns(i64 %0) {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 4
  %col = alloca i64, align 8
  store i64 0, ptr %col, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %col1 = load i64, ptr %col, align 4
  %lt = icmp slt i64 %col1, 4
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %col2 = load i64, ptr %col, align 4
  %mul = mul i64 %col2, 4
  %state3 = load i64, ptr %state, align 4
  %call = call i64 @_aes_w_get(i64 %state3, i64 %mul)
  %state4 = load i64, ptr %state, align 4
  %add = add i64 %mul, 1
  %call5 = call i64 @_aes_w_get(i64 %state4, i64 %add)
  %state6 = load i64, ptr %state, align 4
  %add7 = add i64 %mul, 2
  %call8 = call i64 @_aes_w_get(i64 %state6, i64 %add7)
  %state9 = load i64, ptr %state, align 4
  %add10 = add i64 %mul, 3
  %call11 = call i64 @_aes_w_get(i64 %state9, i64 %add10)
  %call12 = call i64 @_aes_gf_mul2(i64 %call)
  %call13 = call i64 @_aes_gf_mul2(i64 %call5)
  %xor = xor i64 %call12, %call13
  %xor14 = xor i64 %xor, %call5
  %xor15 = xor i64 %xor14, %call8
  %xor16 = xor i64 %xor15, %call11
  %and = and i64 %xor16, 255
  %call17 = call i64 @_aes_gf_mul2(i64 %call5)
  %xor18 = xor i64 %call, %call17
  %call19 = call i64 @_aes_gf_mul2(i64 %call8)
  %xor20 = xor i64 %xor18, %call19
  %xor21 = xor i64 %xor20, %call8
  %xor22 = xor i64 %xor21, %call11
  %and23 = and i64 %xor22, 255
  %xor24 = xor i64 %call, %call5
  %call25 = call i64 @_aes_gf_mul2(i64 %call8)
  %xor26 = xor i64 %xor24, %call25
  %call27 = call i64 @_aes_gf_mul2(i64 %call11)
  %xor28 = xor i64 %xor26, %call27
  %xor29 = xor i64 %xor28, %call11
  %and30 = and i64 %xor29, 255
  %call31 = call i64 @_aes_gf_mul2(i64 %call)
  %xor32 = xor i64 %call31, %call
  %xor33 = xor i64 %xor32, %call5
  %xor34 = xor i64 %xor33, %call8
  %call35 = call i64 @_aes_gf_mul2(i64 %call11)
  %xor36 = xor i64 %xor34, %call35
  %and37 = and i64 %xor36, 255
  %state38 = load i64, ptr %state, align 4
  %call39 = call i64 @_aes_w_set(i64 %state38, i64 %mul, i64 %and)
  %state40 = load i64, ptr %state, align 4
  %add41 = add i64 %mul, 1
  %call42 = call i64 @_aes_w_set(i64 %state40, i64 %add41, i64 %and23)
  %state43 = load i64, ptr %state, align 4
  %add44 = add i64 %mul, 2
  %call45 = call i64 @_aes_w_set(i64 %state43, i64 %add44, i64 %and30)
  %state46 = load i64, ptr %state, align 4
  %add47 = add i64 %mul, 3
  %call48 = call i64 @_aes_w_set(i64 %state46, i64 %add47, i64 %and37)
  %col49 = load i64, ptr %col, align 4
  %add50 = add i64 %col49, 1
  store i64 %add50, ptr %col, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  ret i64 0
}

define internal i64 @_aes_add_round_key(i64 %0, i64 %1, i64 %2) {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 4
  %exp_key = alloca i64, align 8
  store i64 %1, ptr %exp_key, align 4
  %round = alloca i64, align 8
  store i64 %2, ptr %round, align 4
  %round1 = load i64, ptr %round, align 4
  %mul = mul i64 %round1, 16
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i2, 16
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %state3 = load i64, ptr %state, align 4
  %i4 = load i64, ptr %i, align 4
  %state5 = load i64, ptr %state, align 4
  %i6 = load i64, ptr %i, align 4
  %call = call i64 @_aes_w_get(i64 %state5, i64 %i6)
  %exp_key7 = load i64, ptr %exp_key, align 4
  %i8 = load i64, ptr %i, align 4
  %add = add i64 %mul, %i8
  %call9 = call i64 @_aes_w_get(i64 %exp_key7, i64 %add)
  %xor = xor i64 %call, %call9
  %and = and i64 %xor, 255
  %call10 = call i64 @_aes_w_set(i64 %state3, i64 %i4, i64 %and)
  %i11 = load i64, ptr %i, align 4
  %add12 = add i64 %i11, 1
  store i64 %add12, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  ret i64 0
}

define internal i64 @_aes_encrypt_block(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) {
entry:
  %sbox = alloca i64, align 8
  store i64 %0, ptr %sbox, align 4
  %exp_key = alloca i64, align 8
  store i64 %1, ptr %exp_key, align 4
  %nr = alloca i64, align 8
  store i64 %2, ptr %nr, align 4
  %input = alloca i64, align 8
  store i64 %3, ptr %input, align 4
  %output = alloca i64, align 8
  store i64 %4, ptr %output, align 4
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
  %input3 = load i64, ptr %input, align 4
  %i4 = load i64, ptr %i, align 4
  %call5 = call i64 @_aes_w_get(i64 %input3, i64 %i4)
  %call6 = call i64 @_aes_w_set(i64 %call, i64 %i2, i64 %call5)
  %i7 = load i64, ptr %i, align 4
  %add = add i64 %i7, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %exp_key8 = load i64, ptr %exp_key, align 4
  %call9 = call i64 @_aes_add_round_key(i64 %call, i64 %exp_key8, i64 0)
  %round = alloca i64, align 8
  store i64 1, ptr %round, align 4
  br label %while.cond10

while.cond10:                                     ; preds = %while.body11, %while.end
  %round13 = load i64, ptr %round, align 4
  %nr14 = load i64, ptr %nr, align 4
  %lt15 = icmp slt i64 %round13, %nr14
  %lt.i6416 = zext i1 %lt15 to i64
  %cond17 = trunc i64 %lt.i6416 to i1
  br i1 %cond17, label %while.body11, label %while.end12

while.body11:                                     ; preds = %while.cond10
  %sbox18 = load i64, ptr %sbox, align 4
  %call19 = call i64 @_aes_sub_bytes(i64 %sbox18, i64 %call)
  %call20 = call i64 @_aes_shift_rows(i64 %call)
  %call21 = call i64 @_aes_mix_columns(i64 %call)
  %exp_key22 = load i64, ptr %exp_key, align 4
  %round23 = load i64, ptr %round, align 4
  %call24 = call i64 @_aes_add_round_key(i64 %call, i64 %exp_key22, i64 %round23)
  %round25 = load i64, ptr %round, align 4
  %add26 = add i64 %round25, 1
  store i64 %add26, ptr %round, align 4
  br label %while.cond10

while.end12:                                      ; preds = %while.cond10
  %sbox27 = load i64, ptr %sbox, align 4
  %call28 = call i64 @_aes_sub_bytes(i64 %sbox27, i64 %call)
  %call29 = call i64 @_aes_shift_rows(i64 %call)
  %exp_key30 = load i64, ptr %exp_key, align 4
  %nr31 = load i64, ptr %nr, align 4
  %call32 = call i64 @_aes_add_round_key(i64 %call, i64 %exp_key30, i64 %nr31)
  store i64 0, ptr %i, align 4
  br label %while.cond33

while.cond33:                                     ; preds = %while.body34, %while.end12
  %i36 = load i64, ptr %i, align 4
  %lt37 = icmp slt i64 %i36, 16
  %lt.i6438 = zext i1 %lt37 to i64
  %cond39 = trunc i64 %lt.i6438 to i1
  br i1 %cond39, label %while.body34, label %while.end35

while.body34:                                     ; preds = %while.cond33
  %output40 = load i64, ptr %output, align 4
  %i41 = load i64, ptr %i, align 4
  %i42 = load i64, ptr %i, align 4
  %call43 = call i64 @_aes_w_get(i64 %call, i64 %i42)
  %call44 = call i64 @_aes_w_set(i64 %output40, i64 %i41, i64 %call43)
  %i45 = load i64, ptr %i, align 4
  %add46 = add i64 %i45, 1
  store i64 %add46, ptr %i, align 4
  br label %while.cond33

while.end35:                                      ; preds = %while.cond33
  %call47 = call i64 @free(i64 %call)
  ret i64 0
}

define i64 @crypto_aes_key_expansion(i64 %0, i64 %1) {
entry:
  %key_buf = alloca i64, align 8
  store i64 %0, ptr %key_buf, align 4
  %key_len = alloca i64, align 8
  store i64 %1, ptr %key_len, align 4
  %call = call i64 @_aes_sbox_init()
  %key_buf1 = load i64, ptr %key_buf, align 4
  %key_len2 = load i64, ptr %key_len, align 4
  %call3 = call i64 @_aes_key_expand(i64 %call, i64 %key_buf1, i64 %key_len2)
  %call4 = call i64 @free(i64 %call)
  ret i64 %call3
}

define i64 @crypto_aes128_encrypt_block(i64 %0, i64 %1, i64 %2) {
entry:
  %exp_key = alloca i64, align 8
  store i64 %0, ptr %exp_key, align 4
  %input = alloca i64, align 8
  store i64 %1, ptr %input, align 4
  %output = alloca i64, align 8
  store i64 %2, ptr %output, align 4
  %call = call i64 @_aes_sbox_init()
  %exp_key1 = load i64, ptr %exp_key, align 4
  %input2 = load i64, ptr %input, align 4
  %output3 = load i64, ptr %output, align 4
  %call4 = call i64 @_aes_encrypt_block(i64 %call, i64 %exp_key1, i64 10, i64 %input2, i64 %output3)
  %call5 = call i64 @free(i64 %call)
  ret i64 0
}

define i64 @crypto_aes256_encrypt_block(i64 %0, i64 %1, i64 %2) {
entry:
  %exp_key = alloca i64, align 8
  store i64 %0, ptr %exp_key, align 4
  %input = alloca i64, align 8
  store i64 %1, ptr %input, align 4
  %output = alloca i64, align 8
  store i64 %2, ptr %output, align 4
  %call = call i64 @_aes_sbox_init()
  %exp_key1 = load i64, ptr %exp_key, align 4
  %input2 = load i64, ptr %input, align 4
  %output3 = load i64, ptr %output, align 4
  %call4 = call i64 @_aes_encrypt_block(i64 %call, i64 %exp_key1, i64 14, i64 %input2, i64 %output3)
  %call5 = call i64 @free(i64 %call)
  ret i64 0
}

define internal i64 @_aes_hex_nibble(i64 %0) {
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

define internal i64 @_aes_bytes_to_hex(i64 %0, i64 %1) {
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
  %call = call i64 @_aes_w_get(i64 %buf3, i64 %i4)
  %and = and i64 %call, 255
  %shr = ashr i64 %and, 4
  %and5 = and i64 %shr, 15
  %call6 = call i64 @_aes_hex_nibble(i64 %and5)
  %and7 = and i64 %and, 15
  %call8 = call i64 @_aes_hex_nibble(i64 %and7)
  store i64 0, ptr %result, align 4
  %i9 = load i64, ptr %i, align 4
  %add = add i64 %i9, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %result10 = load i64, ptr %result, align 4
  ret i64 %result10
}
