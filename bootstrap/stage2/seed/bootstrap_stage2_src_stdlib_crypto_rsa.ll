; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/rsa.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/rsa.vl"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @free(i64)

declare i64 @crypto_bigint_zero()

declare i64 @crypto_bigint_from_i64(i64)

declare i64 @crypto_bigint_len(i64)

declare i64 @crypto_bigint_limb(i64, i64)

declare i64 @crypto_bigint_set_limb(i64, i64, i64)

declare i64 @crypto_bigint_set_len(i64, i64)

declare i64 @crypto_bigint_compare(i64, i64)

declare i64 @crypto_bigint_modexp(i64, i64, i64, i64)

define internal i64 @_rsa_raw(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %out = alloca i64, align 8
  store i64 %0, ptr %out, align 4
  %msg = alloca i64, align 8
  store i64 %1, ptr %msg, align 4
  %exp_val = alloca i64, align 8
  store i64 %2, ptr %exp_val, align 4
  %n_val = alloca i64, align 8
  store i64 %3, ptr %n_val, align 4
  %out1 = load i64, ptr %out, align 4
  %msg2 = load i64, ptr %msg, align 4
  %exp_val3 = load i64, ptr %exp_val, align 4
  %n_val4 = load i64, ptr %n_val, align 4
  %call = call i64 @crypto_bigint_modexp(i64 %out1, i64 %msg2, i64 %exp_val3, i64 %n_val4)
  ret i64 0
}

define i64 @crypto_rsa_encrypt(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %out = alloca i64, align 8
  store i64 %0, ptr %out, align 4
  %msg = alloca i64, align 8
  store i64 %1, ptr %msg, align 4
  %e = alloca i64, align 8
  store i64 %2, ptr %e, align 4
  %n = alloca i64, align 8
  store i64 %3, ptr %n, align 4
  %out1 = load i64, ptr %out, align 4
  %msg2 = load i64, ptr %msg, align 4
  %e3 = load i64, ptr %e, align 4
  %n4 = load i64, ptr %n, align 4
  %call = call i64 @_rsa_raw(i64 %out1, i64 %msg2, i64 %e3, i64 %n4)
  ret i64 0
}

define i64 @crypto_rsa_decrypt(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %out = alloca i64, align 8
  store i64 %0, ptr %out, align 4
  %ct = alloca i64, align 8
  store i64 %1, ptr %ct, align 4
  %d = alloca i64, align 8
  store i64 %2, ptr %d, align 4
  %n = alloca i64, align 8
  store i64 %3, ptr %n, align 4
  %out1 = load i64, ptr %out, align 4
  %ct2 = load i64, ptr %ct, align 4
  %d3 = load i64, ptr %d, align 4
  %n4 = load i64, ptr %n, align 4
  %call = call i64 @_rsa_raw(i64 %out1, i64 %ct2, i64 %d3, i64 %n4)
  ret i64 0
}

define i64 @crypto_rsa_sign(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %out = alloca i64, align 8
  store i64 %0, ptr %out, align 4
  %em = alloca i64, align 8
  store i64 %1, ptr %em, align 4
  %d = alloca i64, align 8
  store i64 %2, ptr %d, align 4
  %n = alloca i64, align 8
  store i64 %3, ptr %n, align 4
  %out1 = load i64, ptr %out, align 4
  %em2 = load i64, ptr %em, align 4
  %d3 = load i64, ptr %d, align 4
  %n4 = load i64, ptr %n, align 4
  %call = call i64 @_rsa_raw(i64 %out1, i64 %em2, i64 %d3, i64 %n4)
  ret i64 0
}

define i64 @crypto_rsa_verify(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %em = alloca i64, align 8
  store i64 %0, ptr %em, align 4
  %sig = alloca i64, align 8
  store i64 %1, ptr %sig, align 4
  %e = alloca i64, align 8
  store i64 %2, ptr %e, align 4
  %n = alloca i64, align 8
  store i64 %3, ptr %n, align 4
  %call = call i64 @crypto_bigint_zero()
  %sig1 = load i64, ptr %sig, align 4
  %e2 = load i64, ptr %e, align 4
  %n3 = load i64, ptr %n, align 4
  %call4 = call i64 @_rsa_raw(i64 %call, i64 %sig1, i64 %e2, i64 %n3)
  %ok = alloca i64, align 8
  store i64 1, ptr %ok, align 4
  %em5 = load i64, ptr %em, align 4
  %call6 = call i64 @crypto_bigint_compare(i64 %call, i64 %em5)
  %ne = icmp ne i64 %call6, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  store i64 0, ptr %ok, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ]
  %call7 = call i64 @free(i64 %call)
  %ok8 = load i64, ptr %ok, align 4
  ret i64 %ok8
}

define internal i64 @_rsa_load_n(i64 %0) {
entry:
  %out = alloca i64, align 8
  store i64 %0, ptr %out, align 4
  %out1 = load i64, ptr %out, align 4
  %call = call i64 @crypto_bigint_set_limb(i64 %out1, i64 0, i64 1898580209)
  %out2 = load i64, ptr %out, align 4
  %call3 = call i64 @crypto_bigint_set_limb(i64 %out2, i64 1, i64 3618283965)
  %out4 = load i64, ptr %out, align 4
  %call5 = call i64 @crypto_bigint_set_limb(i64 %out4, i64 2, i64 2331465179)
  %out6 = load i64, ptr %out, align 4
  %call7 = call i64 @crypto_bigint_set_limb(i64 %out6, i64 3, i64 1132782355)
  %out8 = load i64, ptr %out, align 4
  %call9 = call i64 @crypto_bigint_set_limb(i64 %out8, i64 4, i64 3083860053)
  %out10 = load i64, ptr %out, align 4
  %call11 = call i64 @crypto_bigint_set_limb(i64 %out10, i64 5, i64 3650493802)
  %out12 = load i64, ptr %out, align 4
  %call13 = call i64 @crypto_bigint_set_limb(i64 %out12, i64 6, i64 3939702812)
  %out14 = load i64, ptr %out, align 4
  %call15 = call i64 @crypto_bigint_set_limb(i64 %out14, i64 7, i64 1665043345)
  %out16 = load i64, ptr %out, align 4
  %call17 = call i64 @crypto_bigint_set_limb(i64 %out16, i64 8, i64 2706889024)
  %out18 = load i64, ptr %out, align 4
  %call19 = call i64 @crypto_bigint_set_limb(i64 %out18, i64 9, i64 3223360599)
  %out20 = load i64, ptr %out, align 4
  %call21 = call i64 @crypto_bigint_set_limb(i64 %out20, i64 10, i64 2672463785)
  %out22 = load i64, ptr %out, align 4
  %call23 = call i64 @crypto_bigint_set_limb(i64 %out22, i64 11, i64 3871508170)
  %out24 = load i64, ptr %out, align 4
  %call25 = call i64 @crypto_bigint_set_limb(i64 %out24, i64 12, i64 2710433273)
  %out26 = load i64, ptr %out, align 4
  %call27 = call i64 @crypto_bigint_set_limb(i64 %out26, i64 13, i64 3271639028)
  %out28 = load i64, ptr %out, align 4
  %call29 = call i64 @crypto_bigint_set_limb(i64 %out28, i64 14, i64 1322689063)
  %out30 = load i64, ptr %out, align 4
  %call31 = call i64 @crypto_bigint_set_limb(i64 %out30, i64 15, i64 353888554)
  %out32 = load i64, ptr %out, align 4
  %call33 = call i64 @crypto_bigint_set_len(i64 %out32, i64 16)
  ret i64 0
}

define internal i64 @_rsa_load_e(i64 %0) {
entry:
  %out = alloca i64, align 8
  store i64 %0, ptr %out, align 4
  %out1 = load i64, ptr %out, align 4
  %call = call i64 @crypto_bigint_set_limb(i64 %out1, i64 0, i64 65537)
  %out2 = load i64, ptr %out, align 4
  %call3 = call i64 @crypto_bigint_set_len(i64 %out2, i64 1)
  ret i64 0
}

define internal i64 @_rsa_load_d(i64 %0) {
entry:
  %out = alloca i64, align 8
  store i64 %0, ptr %out, align 4
  %out1 = load i64, ptr %out, align 4
  %call = call i64 @crypto_bigint_set_limb(i64 %out1, i64 0, i64 3531717469)
  %out2 = load i64, ptr %out, align 4
  %call3 = call i64 @crypto_bigint_set_limb(i64 %out2, i64 1, i64 1113131106)
  %out4 = load i64, ptr %out, align 4
  %call5 = call i64 @crypto_bigint_set_limb(i64 %out4, i64 2, i64 939246882)
  %out6 = load i64, ptr %out, align 4
  %call7 = call i64 @crypto_bigint_set_limb(i64 %out6, i64 3, i64 684046706)
  %out8 = load i64, ptr %out, align 4
  %call9 = call i64 @crypto_bigint_set_limb(i64 %out8, i64 4, i64 257294702)
  %out10 = load i64, ptr %out, align 4
  %call11 = call i64 @crypto_bigint_set_limb(i64 %out10, i64 5, i64 4264134120)
  %out12 = load i64, ptr %out, align 4
  %call13 = call i64 @crypto_bigint_set_limb(i64 %out12, i64 6, i64 1599522321)
  %out14 = load i64, ptr %out, align 4
  %call15 = call i64 @crypto_bigint_set_limb(i64 %out14, i64 7, i64 1165328251)
  %out16 = load i64, ptr %out, align 4
  %call17 = call i64 @crypto_bigint_set_limb(i64 %out16, i64 8, i64 2584613166)
  %out18 = load i64, ptr %out, align 4
  %call19 = call i64 @crypto_bigint_set_limb(i64 %out18, i64 9, i64 476244756)
  %out20 = load i64, ptr %out, align 4
  %call21 = call i64 @crypto_bigint_set_limb(i64 %out20, i64 10, i64 175472017)
  %out22 = load i64, ptr %out, align 4
  %call23 = call i64 @crypto_bigint_set_limb(i64 %out22, i64 11, i64 1142465626)
  %out24 = load i64, ptr %out, align 4
  %call25 = call i64 @crypto_bigint_set_limb(i64 %out24, i64 12, i64 3743234779)
  %out26 = load i64, ptr %out, align 4
  %call27 = call i64 @crypto_bigint_set_limb(i64 %out26, i64 13, i64 3839523993)
  %out28 = load i64, ptr %out, align 4
  %call29 = call i64 @crypto_bigint_set_limb(i64 %out28, i64 14, i64 270848316)
  %out30 = load i64, ptr %out, align 4
  %call31 = call i64 @crypto_bigint_set_limb(i64 %out30, i64 15, i64 323465921)
  %out32 = load i64, ptr %out, align 4
  %call33 = call i64 @crypto_bigint_set_len(i64 %out32, i64 16)
  ret i64 0
}

define internal i64 @_rsa_load_ct(i64 %0) {
entry:
  %out = alloca i64, align 8
  store i64 %0, ptr %out, align 4
  %out1 = load i64, ptr %out, align 4
  %call = call i64 @crypto_bigint_set_limb(i64 %out1, i64 0, i64 1245548896)
  %out2 = load i64, ptr %out, align 4
  %call3 = call i64 @crypto_bigint_set_limb(i64 %out2, i64 1, i64 2616184861)
  %out4 = load i64, ptr %out, align 4
  %call5 = call i64 @crypto_bigint_set_limb(i64 %out4, i64 2, i64 3335371588)
  %out6 = load i64, ptr %out, align 4
  %call7 = call i64 @crypto_bigint_set_limb(i64 %out6, i64 3, i64 2511552119)
  %out8 = load i64, ptr %out, align 4
  %call9 = call i64 @crypto_bigint_set_limb(i64 %out8, i64 4, i64 840213737)
  %out10 = load i64, ptr %out, align 4
  %call11 = call i64 @crypto_bigint_set_limb(i64 %out10, i64 5, i64 418777974)
  %out12 = load i64, ptr %out, align 4
  %call13 = call i64 @crypto_bigint_set_limb(i64 %out12, i64 6, i64 2081113577)
  %out14 = load i64, ptr %out, align 4
  %call15 = call i64 @crypto_bigint_set_limb(i64 %out14, i64 7, i64 552510775)
  %out16 = load i64, ptr %out, align 4
  %call17 = call i64 @crypto_bigint_set_limb(i64 %out16, i64 8, i64 1713992837)
  %out18 = load i64, ptr %out, align 4
  %call19 = call i64 @crypto_bigint_set_limb(i64 %out18, i64 9, i64 725433331)
  %out20 = load i64, ptr %out, align 4
  %call21 = call i64 @crypto_bigint_set_limb(i64 %out20, i64 10, i64 2158952469)
  %out22 = load i64, ptr %out, align 4
  %call23 = call i64 @crypto_bigint_set_limb(i64 %out22, i64 11, i64 1239879600)
  %out24 = load i64, ptr %out, align 4
  %call25 = call i64 @crypto_bigint_set_limb(i64 %out24, i64 12, i64 2339741551)
  %out26 = load i64, ptr %out, align 4
  %call27 = call i64 @crypto_bigint_set_limb(i64 %out26, i64 13, i64 2784877053)
  %out28 = load i64, ptr %out, align 4
  %call29 = call i64 @crypto_bigint_set_limb(i64 %out28, i64 14, i64 1193495369)
  %out30 = load i64, ptr %out, align 4
  %call31 = call i64 @crypto_bigint_set_limb(i64 %out30, i64 15, i64 121855081)
  %out32 = load i64, ptr %out, align 4
  %call33 = call i64 @crypto_bigint_set_len(i64 %out32, i64 16)
  ret i64 0
}

define internal i64 @_rsa_load_em(i64 %0) {
entry:
  %out = alloca i64, align 8
  store i64 %0, ptr %out, align 4
  %out1 = load i64, ptr %out, align 4
  %call = call i64 @crypto_bigint_set_limb(i64 %out1, i64 0, i64 2968521224)
  %out2 = load i64, ptr %out, align 4
  %call3 = call i64 @crypto_bigint_set_limb(i64 %out2, i64 1, i64 3512560661)
  %out4 = load i64, ptr %out, align 4
  %call5 = call i64 @crypto_bigint_set_limb(i64 %out4, i64 2, i64 722174508)
  %out6 = load i64, ptr %out, align 4
  %call7 = call i64 @crypto_bigint_set_limb(i64 %out6, i64 3, i64 2747223835)
  %out8 = load i64, ptr %out, align 4
  %call9 = call i64 @crypto_bigint_set_limb(i64 %out8, i64 4, i64 3311063061)
  %out10 = load i64, ptr %out, align 4
  %call11 = call i64 @crypto_bigint_set_limb(i64 %out10, i64 5, i64 2586831520)
  %out12 = load i64, ptr %out, align 4
  %call13 = call i64 @crypto_bigint_set_limb(i64 %out12, i64 6, i64 2286714213)
  %out14 = load i64, ptr %out, align 4
  %call15 = call i64 @crypto_bigint_set_limb(i64 %out14, i64 7, i64 2676412545)
  %out16 = load i64, ptr %out, align 4
  %call17 = call i64 @crypto_bigint_set_limb(i64 %out16, i64 8, i64 83887136)
  %out18 = load i64, ptr %out, align 4
  %call19 = call i64 @crypto_bigint_set_limb(i64 %out18, i64 9, i64 50594305)
  %out20 = load i64, ptr %out, align 4
  %call21 = call i64 @crypto_bigint_set_limb(i64 %out20, i64 10, i64 2252865893)
  %out22 = load i64, ptr %out, align 4
  %call23 = call i64 @crypto_bigint_set_limb(i64 %out22, i64 11, i64 218499424)
  %out24 = load i64, ptr %out, align 4
  %call25 = call i64 @crypto_bigint_set_limb(i64 %out24, i64 12, i64 3158320)
  %out26 = load i64, ptr %out, align 4
  %call27 = call i64 @crypto_bigint_set_limb(i64 %out26, i64 13, i64 4294967295)
  %out28 = load i64, ptr %out, align 4
  %call29 = call i64 @crypto_bigint_set_limb(i64 %out28, i64 14, i64 4294967295)
  %out30 = load i64, ptr %out, align 4
  %call31 = call i64 @crypto_bigint_set_limb(i64 %out30, i64 15, i64 131071)
  %out32 = load i64, ptr %out, align 4
  %call33 = call i64 @crypto_bigint_set_len(i64 %out32, i64 16)
  ret i64 0
}

define internal i64 @_rsa_load_sig(i64 %0) {
entry:
  %out = alloca i64, align 8
  store i64 %0, ptr %out, align 4
  %out1 = load i64, ptr %out, align 4
  %call = call i64 @crypto_bigint_set_limb(i64 %out1, i64 0, i64 3736600151)
  %out2 = load i64, ptr %out, align 4
  %call3 = call i64 @crypto_bigint_set_limb(i64 %out2, i64 1, i64 996502936)
  %out4 = load i64, ptr %out, align 4
  %call5 = call i64 @crypto_bigint_set_limb(i64 %out4, i64 2, i64 3088775744)
  %out6 = load i64, ptr %out, align 4
  %call7 = call i64 @crypto_bigint_set_limb(i64 %out6, i64 3, i64 3210227688)
  %out8 = load i64, ptr %out, align 4
  %call9 = call i64 @crypto_bigint_set_limb(i64 %out8, i64 4, i64 1183518195)
  %out10 = load i64, ptr %out, align 4
  %call11 = call i64 @crypto_bigint_set_limb(i64 %out10, i64 5, i64 870403413)
  %out12 = load i64, ptr %out, align 4
  %call13 = call i64 @crypto_bigint_set_limb(i64 %out12, i64 6, i64 821457452)
  %out14 = load i64, ptr %out, align 4
  %call15 = call i64 @crypto_bigint_set_limb(i64 %out14, i64 7, i64 2199246903)
  %out16 = load i64, ptr %out, align 4
  %call17 = call i64 @crypto_bigint_set_limb(i64 %out16, i64 8, i64 353577481)
  %out18 = load i64, ptr %out, align 4
  %call19 = call i64 @crypto_bigint_set_limb(i64 %out18, i64 9, i64 2669941381)
  %out20 = load i64, ptr %out, align 4
  %call21 = call i64 @crypto_bigint_set_limb(i64 %out20, i64 10, i64 2281233440)
  %out22 = load i64, ptr %out, align 4
  %call23 = call i64 @crypto_bigint_set_limb(i64 %out22, i64 11, i64 2257552431)
  %out24 = load i64, ptr %out, align 4
  %call25 = call i64 @crypto_bigint_set_limb(i64 %out24, i64 12, i64 1841767495)
  %out26 = load i64, ptr %out, align 4
  %call27 = call i64 @crypto_bigint_set_limb(i64 %out26, i64 13, i64 1700355081)
  %out28 = load i64, ptr %out, align 4
  %call29 = call i64 @crypto_bigint_set_limb(i64 %out28, i64 14, i64 1224949566)
  %out30 = load i64, ptr %out, align 4
  %call31 = call i64 @crypto_bigint_set_limb(i64 %out30, i64 15, i64 348433544)
  %out32 = load i64, ptr %out, align 4
  %call33 = call i64 @crypto_bigint_set_len(i64 %out32, i64 16)
  ret i64 0
}
