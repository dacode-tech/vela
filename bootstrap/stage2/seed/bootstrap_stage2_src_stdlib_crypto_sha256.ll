; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/sha256.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/sha256.vl"
target triple = "arm64-apple-darwin24.6.0"

@_sha256_mask32 = constant i64 4294967295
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
@_hmac_block_size = constant i64 64

declare i64 @println(i64)

declare i64 @calloc(i64, i64)

declare i64 @free(i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

define internal i64 @_sha256_u32_add(i64 %0, i64 %1) {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 4
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 4
  %a1 = load i64, ptr %a, align 4
  %b2 = load i64, ptr %b, align 4
  %add = add i64 %a1, %b2
  %and = and i64 %add, 4294967295
  ret i64 %and
}

define internal i64 @_sha256_u32_rotr(i64 %0, i64 %1) {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 4
  %n = alloca i64, align 8
  store i64 %1, ptr %n, align 4
  %val1 = load i64, ptr %val, align 4
  %and = and i64 %val1, 4294967295
  %n2 = load i64, ptr %n, align 4
  %and3 = and i64 %n2, 31
  %shr = ashr i64 %and, %and3
  %sub = sub i64 32, %and3
  %shl = shl i64 %and, %sub
  %or = or i64 %shr, %shl
  %and4 = and i64 %or, 4294967295
  ret i64 %and4
}

define internal i64 @_sha256_u32_shr(i64 %0, i64 %1) {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 4
  %n = alloca i64, align 8
  store i64 %1, ptr %n, align 4
  %val1 = load i64, ptr %val, align 4
  %and = and i64 %val1, 4294967295
  %n2 = load i64, ptr %n, align 4
  %shr = ashr i64 %and, %n2
  ret i64 %shr
}

define internal i64 @_sha256_u32_not(i64 %0) {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 4
  %val1 = load i64, ptr %val, align 4
  %xor = xor i64 %val1, 4294967295
  %and = and i64 %xor, 4294967295
  ret i64 %and
}

define internal i64 @_sha256_ch(i64 %0, i64 %1, i64 %2) {
entry:
  %x = alloca i64, align 8
  store i64 %0, ptr %x, align 4
  %y = alloca i64, align 8
  store i64 %1, ptr %y, align 4
  %z = alloca i64, align 8
  store i64 %2, ptr %z, align 4
  %x1 = load i64, ptr %x, align 4
  %y2 = load i64, ptr %y, align 4
  %and = and i64 %x1, %y2
  %x3 = load i64, ptr %x, align 4
  %call = call i64 @_sha256_u32_not(i64 %x3)
  %z4 = load i64, ptr %z, align 4
  %and5 = and i64 %call, %z4
  %xor = xor i64 %and, %and5
  %and6 = and i64 %xor, 4294967295
  ret i64 %and6
}

define internal i64 @_sha256_maj(i64 %0, i64 %1, i64 %2) {
entry:
  %x = alloca i64, align 8
  store i64 %0, ptr %x, align 4
  %y = alloca i64, align 8
  store i64 %1, ptr %y, align 4
  %z = alloca i64, align 8
  store i64 %2, ptr %z, align 4
  %x1 = load i64, ptr %x, align 4
  %y2 = load i64, ptr %y, align 4
  %and = and i64 %x1, %y2
  %x3 = load i64, ptr %x, align 4
  %z4 = load i64, ptr %z, align 4
  %and5 = and i64 %x3, %z4
  %xor = xor i64 %and, %and5
  %y6 = load i64, ptr %y, align 4
  %z7 = load i64, ptr %z, align 4
  %and8 = and i64 %y6, %z7
  %xor9 = xor i64 %xor, %and8
  %and10 = and i64 %xor9, 4294967295
  ret i64 %and10
}

define internal i64 @_sha256_big_sigma0(i64 %0) {
entry:
  %x = alloca i64, align 8
  store i64 %0, ptr %x, align 4
  %x1 = load i64, ptr %x, align 4
  %call = call i64 @_sha256_u32_rotr(i64 %x1, i64 2)
  %x2 = load i64, ptr %x, align 4
  %call3 = call i64 @_sha256_u32_rotr(i64 %x2, i64 13)
  %xor = xor i64 %call, %call3
  %x4 = load i64, ptr %x, align 4
  %call5 = call i64 @_sha256_u32_rotr(i64 %x4, i64 22)
  %xor6 = xor i64 %xor, %call5
  %and = and i64 %xor6, 4294967295
  ret i64 %and
}

define internal i64 @_sha256_big_sigma1(i64 %0) {
entry:
  %x = alloca i64, align 8
  store i64 %0, ptr %x, align 4
  %x1 = load i64, ptr %x, align 4
  %call = call i64 @_sha256_u32_rotr(i64 %x1, i64 6)
  %x2 = load i64, ptr %x, align 4
  %call3 = call i64 @_sha256_u32_rotr(i64 %x2, i64 11)
  %xor = xor i64 %call, %call3
  %x4 = load i64, ptr %x, align 4
  %call5 = call i64 @_sha256_u32_rotr(i64 %x4, i64 25)
  %xor6 = xor i64 %xor, %call5
  %and = and i64 %xor6, 4294967295
  ret i64 %and
}

define internal i64 @_sha256_small_sigma0(i64 %0) {
entry:
  %x = alloca i64, align 8
  store i64 %0, ptr %x, align 4
  %x1 = load i64, ptr %x, align 4
  %call = call i64 @_sha256_u32_rotr(i64 %x1, i64 7)
  %x2 = load i64, ptr %x, align 4
  %call3 = call i64 @_sha256_u32_rotr(i64 %x2, i64 18)
  %xor = xor i64 %call, %call3
  %x4 = load i64, ptr %x, align 4
  %call5 = call i64 @_sha256_u32_shr(i64 %x4, i64 3)
  %xor6 = xor i64 %xor, %call5
  %and = and i64 %xor6, 4294967295
  ret i64 %and
}

define internal i64 @_sha256_small_sigma1(i64 %0) {
entry:
  %x = alloca i64, align 8
  store i64 %0, ptr %x, align 4
  %x1 = load i64, ptr %x, align 4
  %call = call i64 @_sha256_u32_rotr(i64 %x1, i64 17)
  %x2 = load i64, ptr %x, align 4
  %call3 = call i64 @_sha256_u32_rotr(i64 %x2, i64 19)
  %xor = xor i64 %call, %call3
  %x4 = load i64, ptr %x, align 4
  %call5 = call i64 @_sha256_u32_shr(i64 %x4, i64 10)
  %xor6 = xor i64 %xor, %call5
  %and = and i64 %xor6, 4294967295
  ret i64 %and
}

define internal i64 @_sha256_k(i64 %0) {
entry:
  %i = alloca i64, align 8
  store i64 %0, ptr %i, align 4
  %i1 = load i64, ptr %i, align 4
  %eq = icmp eq i64 %i1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 1116352408

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %i2 = load i64, ptr %i, align 4
  %eq3 = icmp eq i64 %i2, 1
  %eq.i644 = zext i1 %eq3 to i64
  %cond5 = trunc i64 %eq.i644 to i1
  br i1 %cond5, label %then6, label %else7

then6:                                            ; preds = %merge
  ret i64 1899447441

else7:                                            ; preds = %merge
  br label %merge8

merge8:                                           ; preds = %else7
  %i9 = load i64, ptr %i, align 4
  %eq10 = icmp eq i64 %i9, 2
  %eq.i6411 = zext i1 %eq10 to i64
  %cond12 = trunc i64 %eq.i6411 to i1
  br i1 %cond12, label %then13, label %else14

then13:                                           ; preds = %merge8
  ret i64 3049323471

else14:                                           ; preds = %merge8
  br label %merge15

merge15:                                          ; preds = %else14
  %i16 = load i64, ptr %i, align 4
  %eq17 = icmp eq i64 %i16, 3
  %eq.i6418 = zext i1 %eq17 to i64
  %cond19 = trunc i64 %eq.i6418 to i1
  br i1 %cond19, label %then20, label %else21

then20:                                           ; preds = %merge15
  ret i64 3921009573

else21:                                           ; preds = %merge15
  br label %merge22

merge22:                                          ; preds = %else21
  %i23 = load i64, ptr %i, align 4
  %eq24 = icmp eq i64 %i23, 4
  %eq.i6425 = zext i1 %eq24 to i64
  %cond26 = trunc i64 %eq.i6425 to i1
  br i1 %cond26, label %then27, label %else28

then27:                                           ; preds = %merge22
  ret i64 961987163

else28:                                           ; preds = %merge22
  br label %merge29

merge29:                                          ; preds = %else28
  %i30 = load i64, ptr %i, align 4
  %eq31 = icmp eq i64 %i30, 5
  %eq.i6432 = zext i1 %eq31 to i64
  %cond33 = trunc i64 %eq.i6432 to i1
  br i1 %cond33, label %then34, label %else35

then34:                                           ; preds = %merge29
  ret i64 1508970993

else35:                                           ; preds = %merge29
  br label %merge36

merge36:                                          ; preds = %else35
  %i37 = load i64, ptr %i, align 4
  %eq38 = icmp eq i64 %i37, 6
  %eq.i6439 = zext i1 %eq38 to i64
  %cond40 = trunc i64 %eq.i6439 to i1
  br i1 %cond40, label %then41, label %else42

then41:                                           ; preds = %merge36
  ret i64 2453635748

else42:                                           ; preds = %merge36
  br label %merge43

merge43:                                          ; preds = %else42
  %i44 = load i64, ptr %i, align 4
  %eq45 = icmp eq i64 %i44, 7
  %eq.i6446 = zext i1 %eq45 to i64
  %cond47 = trunc i64 %eq.i6446 to i1
  br i1 %cond47, label %then48, label %else49

then48:                                           ; preds = %merge43
  ret i64 2870763221

else49:                                           ; preds = %merge43
  br label %merge50

merge50:                                          ; preds = %else49
  %i51 = load i64, ptr %i, align 4
  %eq52 = icmp eq i64 %i51, 8
  %eq.i6453 = zext i1 %eq52 to i64
  %cond54 = trunc i64 %eq.i6453 to i1
  br i1 %cond54, label %then55, label %else56

then55:                                           ; preds = %merge50
  ret i64 3624381080

else56:                                           ; preds = %merge50
  br label %merge57

merge57:                                          ; preds = %else56
  %i58 = load i64, ptr %i, align 4
  %eq59 = icmp eq i64 %i58, 9
  %eq.i6460 = zext i1 %eq59 to i64
  %cond61 = trunc i64 %eq.i6460 to i1
  br i1 %cond61, label %then62, label %else63

then62:                                           ; preds = %merge57
  ret i64 310598401

else63:                                           ; preds = %merge57
  br label %merge64

merge64:                                          ; preds = %else63
  %i65 = load i64, ptr %i, align 4
  %eq66 = icmp eq i64 %i65, 10
  %eq.i6467 = zext i1 %eq66 to i64
  %cond68 = trunc i64 %eq.i6467 to i1
  br i1 %cond68, label %then69, label %else70

then69:                                           ; preds = %merge64
  ret i64 607225278

else70:                                           ; preds = %merge64
  br label %merge71

merge71:                                          ; preds = %else70
  %i72 = load i64, ptr %i, align 4
  %eq73 = icmp eq i64 %i72, 11
  %eq.i6474 = zext i1 %eq73 to i64
  %cond75 = trunc i64 %eq.i6474 to i1
  br i1 %cond75, label %then76, label %else77

then76:                                           ; preds = %merge71
  ret i64 1426881987

else77:                                           ; preds = %merge71
  br label %merge78

merge78:                                          ; preds = %else77
  %i79 = load i64, ptr %i, align 4
  %eq80 = icmp eq i64 %i79, 12
  %eq.i6481 = zext i1 %eq80 to i64
  %cond82 = trunc i64 %eq.i6481 to i1
  br i1 %cond82, label %then83, label %else84

then83:                                           ; preds = %merge78
  ret i64 1925078388

else84:                                           ; preds = %merge78
  br label %merge85

merge85:                                          ; preds = %else84
  %i86 = load i64, ptr %i, align 4
  %eq87 = icmp eq i64 %i86, 13
  %eq.i6488 = zext i1 %eq87 to i64
  %cond89 = trunc i64 %eq.i6488 to i1
  br i1 %cond89, label %then90, label %else91

then90:                                           ; preds = %merge85
  ret i64 2162078206

else91:                                           ; preds = %merge85
  br label %merge92

merge92:                                          ; preds = %else91
  %i93 = load i64, ptr %i, align 4
  %eq94 = icmp eq i64 %i93, 14
  %eq.i6495 = zext i1 %eq94 to i64
  %cond96 = trunc i64 %eq.i6495 to i1
  br i1 %cond96, label %then97, label %else98

then97:                                           ; preds = %merge92
  ret i64 2614888103

else98:                                           ; preds = %merge92
  br label %merge99

merge99:                                          ; preds = %else98
  %i100 = load i64, ptr %i, align 4
  %eq101 = icmp eq i64 %i100, 15
  %eq.i64102 = zext i1 %eq101 to i64
  %cond103 = trunc i64 %eq.i64102 to i1
  br i1 %cond103, label %then104, label %else105

then104:                                          ; preds = %merge99
  ret i64 3248222580

else105:                                          ; preds = %merge99
  br label %merge106

merge106:                                         ; preds = %else105
  %i107 = load i64, ptr %i, align 4
  %eq108 = icmp eq i64 %i107, 16
  %eq.i64109 = zext i1 %eq108 to i64
  %cond110 = trunc i64 %eq.i64109 to i1
  br i1 %cond110, label %then111, label %else112

then111:                                          ; preds = %merge106
  ret i64 3835390401

else112:                                          ; preds = %merge106
  br label %merge113

merge113:                                         ; preds = %else112
  %i114 = load i64, ptr %i, align 4
  %eq115 = icmp eq i64 %i114, 17
  %eq.i64116 = zext i1 %eq115 to i64
  %cond117 = trunc i64 %eq.i64116 to i1
  br i1 %cond117, label %then118, label %else119

then118:                                          ; preds = %merge113
  ret i64 4022224774

else119:                                          ; preds = %merge113
  br label %merge120

merge120:                                         ; preds = %else119
  %i121 = load i64, ptr %i, align 4
  %eq122 = icmp eq i64 %i121, 18
  %eq.i64123 = zext i1 %eq122 to i64
  %cond124 = trunc i64 %eq.i64123 to i1
  br i1 %cond124, label %then125, label %else126

then125:                                          ; preds = %merge120
  ret i64 264347078

else126:                                          ; preds = %merge120
  br label %merge127

merge127:                                         ; preds = %else126
  %i128 = load i64, ptr %i, align 4
  %eq129 = icmp eq i64 %i128, 19
  %eq.i64130 = zext i1 %eq129 to i64
  %cond131 = trunc i64 %eq.i64130 to i1
  br i1 %cond131, label %then132, label %else133

then132:                                          ; preds = %merge127
  ret i64 604807628

else133:                                          ; preds = %merge127
  br label %merge134

merge134:                                         ; preds = %else133
  %i135 = load i64, ptr %i, align 4
  %eq136 = icmp eq i64 %i135, 20
  %eq.i64137 = zext i1 %eq136 to i64
  %cond138 = trunc i64 %eq.i64137 to i1
  br i1 %cond138, label %then139, label %else140

then139:                                          ; preds = %merge134
  ret i64 770255983

else140:                                          ; preds = %merge134
  br label %merge141

merge141:                                         ; preds = %else140
  %i142 = load i64, ptr %i, align 4
  %eq143 = icmp eq i64 %i142, 21
  %eq.i64144 = zext i1 %eq143 to i64
  %cond145 = trunc i64 %eq.i64144 to i1
  br i1 %cond145, label %then146, label %else147

then146:                                          ; preds = %merge141
  ret i64 1249150122

else147:                                          ; preds = %merge141
  br label %merge148

merge148:                                         ; preds = %else147
  %i149 = load i64, ptr %i, align 4
  %eq150 = icmp eq i64 %i149, 22
  %eq.i64151 = zext i1 %eq150 to i64
  %cond152 = trunc i64 %eq.i64151 to i1
  br i1 %cond152, label %then153, label %else154

then153:                                          ; preds = %merge148
  ret i64 1555081692

else154:                                          ; preds = %merge148
  br label %merge155

merge155:                                         ; preds = %else154
  %i156 = load i64, ptr %i, align 4
  %eq157 = icmp eq i64 %i156, 23
  %eq.i64158 = zext i1 %eq157 to i64
  %cond159 = trunc i64 %eq.i64158 to i1
  br i1 %cond159, label %then160, label %else161

then160:                                          ; preds = %merge155
  ret i64 1996064986

else161:                                          ; preds = %merge155
  br label %merge162

merge162:                                         ; preds = %else161
  %i163 = load i64, ptr %i, align 4
  %eq164 = icmp eq i64 %i163, 24
  %eq.i64165 = zext i1 %eq164 to i64
  %cond166 = trunc i64 %eq.i64165 to i1
  br i1 %cond166, label %then167, label %else168

then167:                                          ; preds = %merge162
  ret i64 2554220882

else168:                                          ; preds = %merge162
  br label %merge169

merge169:                                         ; preds = %else168
  %i170 = load i64, ptr %i, align 4
  %eq171 = icmp eq i64 %i170, 25
  %eq.i64172 = zext i1 %eq171 to i64
  %cond173 = trunc i64 %eq.i64172 to i1
  br i1 %cond173, label %then174, label %else175

then174:                                          ; preds = %merge169
  ret i64 2821834349

else175:                                          ; preds = %merge169
  br label %merge176

merge176:                                         ; preds = %else175
  %i177 = load i64, ptr %i, align 4
  %eq178 = icmp eq i64 %i177, 26
  %eq.i64179 = zext i1 %eq178 to i64
  %cond180 = trunc i64 %eq.i64179 to i1
  br i1 %cond180, label %then181, label %else182

then181:                                          ; preds = %merge176
  ret i64 2952996808

else182:                                          ; preds = %merge176
  br label %merge183

merge183:                                         ; preds = %else182
  %i184 = load i64, ptr %i, align 4
  %eq185 = icmp eq i64 %i184, 27
  %eq.i64186 = zext i1 %eq185 to i64
  %cond187 = trunc i64 %eq.i64186 to i1
  br i1 %cond187, label %then188, label %else189

then188:                                          ; preds = %merge183
  ret i64 3210313671

else189:                                          ; preds = %merge183
  br label %merge190

merge190:                                         ; preds = %else189
  %i191 = load i64, ptr %i, align 4
  %eq192 = icmp eq i64 %i191, 28
  %eq.i64193 = zext i1 %eq192 to i64
  %cond194 = trunc i64 %eq.i64193 to i1
  br i1 %cond194, label %then195, label %else196

then195:                                          ; preds = %merge190
  ret i64 3336571891

else196:                                          ; preds = %merge190
  br label %merge197

merge197:                                         ; preds = %else196
  %i198 = load i64, ptr %i, align 4
  %eq199 = icmp eq i64 %i198, 29
  %eq.i64200 = zext i1 %eq199 to i64
  %cond201 = trunc i64 %eq.i64200 to i1
  br i1 %cond201, label %then202, label %else203

then202:                                          ; preds = %merge197
  ret i64 3584528711

else203:                                          ; preds = %merge197
  br label %merge204

merge204:                                         ; preds = %else203
  %i205 = load i64, ptr %i, align 4
  %eq206 = icmp eq i64 %i205, 30
  %eq.i64207 = zext i1 %eq206 to i64
  %cond208 = trunc i64 %eq.i64207 to i1
  br i1 %cond208, label %then209, label %else210

then209:                                          ; preds = %merge204
  ret i64 113926993

else210:                                          ; preds = %merge204
  br label %merge211

merge211:                                         ; preds = %else210
  %i212 = load i64, ptr %i, align 4
  %eq213 = icmp eq i64 %i212, 31
  %eq.i64214 = zext i1 %eq213 to i64
  %cond215 = trunc i64 %eq.i64214 to i1
  br i1 %cond215, label %then216, label %else217

then216:                                          ; preds = %merge211
  ret i64 338241895

else217:                                          ; preds = %merge211
  br label %merge218

merge218:                                         ; preds = %else217
  %i219 = load i64, ptr %i, align 4
  %eq220 = icmp eq i64 %i219, 32
  %eq.i64221 = zext i1 %eq220 to i64
  %cond222 = trunc i64 %eq.i64221 to i1
  br i1 %cond222, label %then223, label %else224

then223:                                          ; preds = %merge218
  ret i64 666307205

else224:                                          ; preds = %merge218
  br label %merge225

merge225:                                         ; preds = %else224
  %i226 = load i64, ptr %i, align 4
  %eq227 = icmp eq i64 %i226, 33
  %eq.i64228 = zext i1 %eq227 to i64
  %cond229 = trunc i64 %eq.i64228 to i1
  br i1 %cond229, label %then230, label %else231

then230:                                          ; preds = %merge225
  ret i64 773529912

else231:                                          ; preds = %merge225
  br label %merge232

merge232:                                         ; preds = %else231
  %i233 = load i64, ptr %i, align 4
  %eq234 = icmp eq i64 %i233, 34
  %eq.i64235 = zext i1 %eq234 to i64
  %cond236 = trunc i64 %eq.i64235 to i1
  br i1 %cond236, label %then237, label %else238

then237:                                          ; preds = %merge232
  ret i64 1294757372

else238:                                          ; preds = %merge232
  br label %merge239

merge239:                                         ; preds = %else238
  %i240 = load i64, ptr %i, align 4
  %eq241 = icmp eq i64 %i240, 35
  %eq.i64242 = zext i1 %eq241 to i64
  %cond243 = trunc i64 %eq.i64242 to i1
  br i1 %cond243, label %then244, label %else245

then244:                                          ; preds = %merge239
  ret i64 1396182291

else245:                                          ; preds = %merge239
  br label %merge246

merge246:                                         ; preds = %else245
  %i247 = load i64, ptr %i, align 4
  %eq248 = icmp eq i64 %i247, 36
  %eq.i64249 = zext i1 %eq248 to i64
  %cond250 = trunc i64 %eq.i64249 to i1
  br i1 %cond250, label %then251, label %else252

then251:                                          ; preds = %merge246
  ret i64 1695183700

else252:                                          ; preds = %merge246
  br label %merge253

merge253:                                         ; preds = %else252
  %i254 = load i64, ptr %i, align 4
  %eq255 = icmp eq i64 %i254, 37
  %eq.i64256 = zext i1 %eq255 to i64
  %cond257 = trunc i64 %eq.i64256 to i1
  br i1 %cond257, label %then258, label %else259

then258:                                          ; preds = %merge253
  ret i64 1986661051

else259:                                          ; preds = %merge253
  br label %merge260

merge260:                                         ; preds = %else259
  %i261 = load i64, ptr %i, align 4
  %eq262 = icmp eq i64 %i261, 38
  %eq.i64263 = zext i1 %eq262 to i64
  %cond264 = trunc i64 %eq.i64263 to i1
  br i1 %cond264, label %then265, label %else266

then265:                                          ; preds = %merge260
  ret i64 2177026350

else266:                                          ; preds = %merge260
  br label %merge267

merge267:                                         ; preds = %else266
  %i268 = load i64, ptr %i, align 4
  %eq269 = icmp eq i64 %i268, 39
  %eq.i64270 = zext i1 %eq269 to i64
  %cond271 = trunc i64 %eq.i64270 to i1
  br i1 %cond271, label %then272, label %else273

then272:                                          ; preds = %merge267
  ret i64 2456956037

else273:                                          ; preds = %merge267
  br label %merge274

merge274:                                         ; preds = %else273
  %i275 = load i64, ptr %i, align 4
  %eq276 = icmp eq i64 %i275, 40
  %eq.i64277 = zext i1 %eq276 to i64
  %cond278 = trunc i64 %eq.i64277 to i1
  br i1 %cond278, label %then279, label %else280

then279:                                          ; preds = %merge274
  ret i64 2730485921

else280:                                          ; preds = %merge274
  br label %merge281

merge281:                                         ; preds = %else280
  %i282 = load i64, ptr %i, align 4
  %eq283 = icmp eq i64 %i282, 41
  %eq.i64284 = zext i1 %eq283 to i64
  %cond285 = trunc i64 %eq.i64284 to i1
  br i1 %cond285, label %then286, label %else287

then286:                                          ; preds = %merge281
  ret i64 2820302411

else287:                                          ; preds = %merge281
  br label %merge288

merge288:                                         ; preds = %else287
  %i289 = load i64, ptr %i, align 4
  %eq290 = icmp eq i64 %i289, 42
  %eq.i64291 = zext i1 %eq290 to i64
  %cond292 = trunc i64 %eq.i64291 to i1
  br i1 %cond292, label %then293, label %else294

then293:                                          ; preds = %merge288
  ret i64 3259730800

else294:                                          ; preds = %merge288
  br label %merge295

merge295:                                         ; preds = %else294
  %i296 = load i64, ptr %i, align 4
  %eq297 = icmp eq i64 %i296, 43
  %eq.i64298 = zext i1 %eq297 to i64
  %cond299 = trunc i64 %eq.i64298 to i1
  br i1 %cond299, label %then300, label %else301

then300:                                          ; preds = %merge295
  ret i64 3345764771

else301:                                          ; preds = %merge295
  br label %merge302

merge302:                                         ; preds = %else301
  %i303 = load i64, ptr %i, align 4
  %eq304 = icmp eq i64 %i303, 44
  %eq.i64305 = zext i1 %eq304 to i64
  %cond306 = trunc i64 %eq.i64305 to i1
  br i1 %cond306, label %then307, label %else308

then307:                                          ; preds = %merge302
  ret i64 3516065817

else308:                                          ; preds = %merge302
  br label %merge309

merge309:                                         ; preds = %else308
  %i310 = load i64, ptr %i, align 4
  %eq311 = icmp eq i64 %i310, 45
  %eq.i64312 = zext i1 %eq311 to i64
  %cond313 = trunc i64 %eq.i64312 to i1
  br i1 %cond313, label %then314, label %else315

then314:                                          ; preds = %merge309
  ret i64 3600352804

else315:                                          ; preds = %merge309
  br label %merge316

merge316:                                         ; preds = %else315
  %i317 = load i64, ptr %i, align 4
  %eq318 = icmp eq i64 %i317, 46
  %eq.i64319 = zext i1 %eq318 to i64
  %cond320 = trunc i64 %eq.i64319 to i1
  br i1 %cond320, label %then321, label %else322

then321:                                          ; preds = %merge316
  ret i64 4094571909

else322:                                          ; preds = %merge316
  br label %merge323

merge323:                                         ; preds = %else322
  %i324 = load i64, ptr %i, align 4
  %eq325 = icmp eq i64 %i324, 47
  %eq.i64326 = zext i1 %eq325 to i64
  %cond327 = trunc i64 %eq.i64326 to i1
  br i1 %cond327, label %then328, label %else329

then328:                                          ; preds = %merge323
  ret i64 275423344

else329:                                          ; preds = %merge323
  br label %merge330

merge330:                                         ; preds = %else329
  %i331 = load i64, ptr %i, align 4
  %eq332 = icmp eq i64 %i331, 48
  %eq.i64333 = zext i1 %eq332 to i64
  %cond334 = trunc i64 %eq.i64333 to i1
  br i1 %cond334, label %then335, label %else336

then335:                                          ; preds = %merge330
  ret i64 430227734

else336:                                          ; preds = %merge330
  br label %merge337

merge337:                                         ; preds = %else336
  %i338 = load i64, ptr %i, align 4
  %eq339 = icmp eq i64 %i338, 49
  %eq.i64340 = zext i1 %eq339 to i64
  %cond341 = trunc i64 %eq.i64340 to i1
  br i1 %cond341, label %then342, label %else343

then342:                                          ; preds = %merge337
  ret i64 506948616

else343:                                          ; preds = %merge337
  br label %merge344

merge344:                                         ; preds = %else343
  %i345 = load i64, ptr %i, align 4
  %eq346 = icmp eq i64 %i345, 50
  %eq.i64347 = zext i1 %eq346 to i64
  %cond348 = trunc i64 %eq.i64347 to i1
  br i1 %cond348, label %then349, label %else350

then349:                                          ; preds = %merge344
  ret i64 659060556

else350:                                          ; preds = %merge344
  br label %merge351

merge351:                                         ; preds = %else350
  %i352 = load i64, ptr %i, align 4
  %eq353 = icmp eq i64 %i352, 51
  %eq.i64354 = zext i1 %eq353 to i64
  %cond355 = trunc i64 %eq.i64354 to i1
  br i1 %cond355, label %then356, label %else357

then356:                                          ; preds = %merge351
  ret i64 883997877

else357:                                          ; preds = %merge351
  br label %merge358

merge358:                                         ; preds = %else357
  %i359 = load i64, ptr %i, align 4
  %eq360 = icmp eq i64 %i359, 52
  %eq.i64361 = zext i1 %eq360 to i64
  %cond362 = trunc i64 %eq.i64361 to i1
  br i1 %cond362, label %then363, label %else364

then363:                                          ; preds = %merge358
  ret i64 958139571

else364:                                          ; preds = %merge358
  br label %merge365

merge365:                                         ; preds = %else364
  %i366 = load i64, ptr %i, align 4
  %eq367 = icmp eq i64 %i366, 53
  %eq.i64368 = zext i1 %eq367 to i64
  %cond369 = trunc i64 %eq.i64368 to i1
  br i1 %cond369, label %then370, label %else371

then370:                                          ; preds = %merge365
  ret i64 1322822218

else371:                                          ; preds = %merge365
  br label %merge372

merge372:                                         ; preds = %else371
  %i373 = load i64, ptr %i, align 4
  %eq374 = icmp eq i64 %i373, 54
  %eq.i64375 = zext i1 %eq374 to i64
  %cond376 = trunc i64 %eq.i64375 to i1
  br i1 %cond376, label %then377, label %else378

then377:                                          ; preds = %merge372
  ret i64 1537002063

else378:                                          ; preds = %merge372
  br label %merge379

merge379:                                         ; preds = %else378
  %i380 = load i64, ptr %i, align 4
  %eq381 = icmp eq i64 %i380, 55
  %eq.i64382 = zext i1 %eq381 to i64
  %cond383 = trunc i64 %eq.i64382 to i1
  br i1 %cond383, label %then384, label %else385

then384:                                          ; preds = %merge379
  ret i64 1747873779

else385:                                          ; preds = %merge379
  br label %merge386

merge386:                                         ; preds = %else385
  %i387 = load i64, ptr %i, align 4
  %eq388 = icmp eq i64 %i387, 56
  %eq.i64389 = zext i1 %eq388 to i64
  %cond390 = trunc i64 %eq.i64389 to i1
  br i1 %cond390, label %then391, label %else392

then391:                                          ; preds = %merge386
  ret i64 1955562222

else392:                                          ; preds = %merge386
  br label %merge393

merge393:                                         ; preds = %else392
  %i394 = load i64, ptr %i, align 4
  %eq395 = icmp eq i64 %i394, 57
  %eq.i64396 = zext i1 %eq395 to i64
  %cond397 = trunc i64 %eq.i64396 to i1
  br i1 %cond397, label %then398, label %else399

then398:                                          ; preds = %merge393
  ret i64 2024104815

else399:                                          ; preds = %merge393
  br label %merge400

merge400:                                         ; preds = %else399
  %i401 = load i64, ptr %i, align 4
  %eq402 = icmp eq i64 %i401, 58
  %eq.i64403 = zext i1 %eq402 to i64
  %cond404 = trunc i64 %eq.i64403 to i1
  br i1 %cond404, label %then405, label %else406

then405:                                          ; preds = %merge400
  ret i64 2227730452

else406:                                          ; preds = %merge400
  br label %merge407

merge407:                                         ; preds = %else406
  %i408 = load i64, ptr %i, align 4
  %eq409 = icmp eq i64 %i408, 59
  %eq.i64410 = zext i1 %eq409 to i64
  %cond411 = trunc i64 %eq.i64410 to i1
  br i1 %cond411, label %then412, label %else413

then412:                                          ; preds = %merge407
  ret i64 2361852424

else413:                                          ; preds = %merge407
  br label %merge414

merge414:                                         ; preds = %else413
  %i415 = load i64, ptr %i, align 4
  %eq416 = icmp eq i64 %i415, 60
  %eq.i64417 = zext i1 %eq416 to i64
  %cond418 = trunc i64 %eq.i64417 to i1
  br i1 %cond418, label %then419, label %else420

then419:                                          ; preds = %merge414
  ret i64 2428436474

else420:                                          ; preds = %merge414
  br label %merge421

merge421:                                         ; preds = %else420
  %i422 = load i64, ptr %i, align 4
  %eq423 = icmp eq i64 %i422, 61
  %eq.i64424 = zext i1 %eq423 to i64
  %cond425 = trunc i64 %eq.i64424 to i1
  br i1 %cond425, label %then426, label %else427

then426:                                          ; preds = %merge421
  ret i64 2756734187

else427:                                          ; preds = %merge421
  br label %merge428

merge428:                                         ; preds = %else427
  %i429 = load i64, ptr %i, align 4
  %eq430 = icmp eq i64 %i429, 62
  %eq.i64431 = zext i1 %eq430 to i64
  %cond432 = trunc i64 %eq.i64431 to i1
  br i1 %cond432, label %then433, label %else434

then433:                                          ; preds = %merge428
  ret i64 3204031479

else434:                                          ; preds = %merge428
  br label %merge435

merge435:                                         ; preds = %else434
  %i436 = load i64, ptr %i, align 4
  %eq437 = icmp eq i64 %i436, 63
  %eq.i64438 = zext i1 %eq437 to i64
  %cond439 = trunc i64 %eq.i64438 to i1
  br i1 %cond439, label %then440, label %else441

then440:                                          ; preds = %merge435
  ret i64 3329325298

else441:                                          ; preds = %merge435
  br label %merge442

merge442:                                         ; preds = %else441
  ret i64 0
}

define internal i64 @_sha256_w_get(i64 %0, i64 %1) {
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

define internal i64 @_sha256_w_set(i64 %0, i64 %1, i64 %2) {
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

define internal i64 @_sha256_block(i64 %0, i64 %1, i64 %2) {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 4
  %block_buf = alloca i64, align 8
  store i64 %1, ptr %block_buf, align 4
  %block_start = alloca i64, align 8
  store i64 %2, ptr %block_start, align 4
  %call = call i64 @calloc(i64 64, i64 8)
  %t = alloca i64, align 8
  store i64 0, ptr %t, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %t1 = load i64, ptr %t, align 4
  %lt = icmp slt i64 %t1, 16
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %block_start2 = load i64, ptr %block_start, align 4
  %t3 = load i64, ptr %t, align 4
  %mul = mul i64 %t3, 4
  %add = add i64 %block_start2, %mul
  %block_buf4 = load i64, ptr %block_buf, align 4
  %call5 = call i64 @_sha256_w_get(i64 %block_buf4, i64 %add)
  %block_buf6 = load i64, ptr %block_buf, align 4
  %add7 = add i64 %add, 1
  %call8 = call i64 @_sha256_w_get(i64 %block_buf6, i64 %add7)
  %block_buf9 = load i64, ptr %block_buf, align 4
  %add10 = add i64 %add, 2
  %call11 = call i64 @_sha256_w_get(i64 %block_buf9, i64 %add10)
  %block_buf12 = load i64, ptr %block_buf, align 4
  %add13 = add i64 %add, 3
  %call14 = call i64 @_sha256_w_get(i64 %block_buf12, i64 %add13)
  %and = and i64 %call5, 255
  %shl = shl i64 %and, 24
  %and15 = and i64 %call8, 255
  %shl16 = shl i64 %and15, 16
  %or = or i64 %shl, %shl16
  %and17 = and i64 %call11, 255
  %shl18 = shl i64 %and17, 8
  %or19 = or i64 %or, %shl18
  %and20 = and i64 %call14, 255
  %or21 = or i64 %or19, %and20
  %t22 = load i64, ptr %t, align 4
  %call23 = call i64 @_sha256_w_set(i64 %call, i64 %t22, i64 %or21)
  %t24 = load i64, ptr %t, align 4
  %add25 = add i64 %t24, 1
  store i64 %add25, ptr %t, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  br label %while.cond26

while.cond26:                                     ; preds = %while.body27, %while.end
  %t29 = load i64, ptr %t, align 4
  %lt30 = icmp slt i64 %t29, 64
  %lt.i6431 = zext i1 %lt30 to i64
  %cond32 = trunc i64 %lt.i6431 to i1
  br i1 %cond32, label %while.body27, label %while.end28

while.body27:                                     ; preds = %while.cond26
  %t33 = load i64, ptr %t, align 4
  %sub = sub i64 %t33, 15
  %call34 = call i64 @_sha256_w_get(i64 %call, i64 %sub)
  %call35 = call i64 @_sha256_small_sigma0(i64 %call34)
  %t36 = load i64, ptr %t, align 4
  %sub37 = sub i64 %t36, 2
  %call38 = call i64 @_sha256_w_get(i64 %call, i64 %sub37)
  %call39 = call i64 @_sha256_small_sigma1(i64 %call38)
  %t40 = load i64, ptr %t, align 4
  %sub41 = sub i64 %t40, 16
  %call42 = call i64 @_sha256_w_get(i64 %call, i64 %sub41)
  %call43 = call i64 @_sha256_u32_add(i64 %call42, i64 %call35)
  %t44 = load i64, ptr %t, align 4
  %sub45 = sub i64 %t44, 7
  %call46 = call i64 @_sha256_w_get(i64 %call, i64 %sub45)
  %call47 = call i64 @_sha256_u32_add(i64 %call46, i64 %call39)
  %call48 = call i64 @_sha256_u32_add(i64 %call43, i64 %call47)
  %t49 = load i64, ptr %t, align 4
  %call50 = call i64 @_sha256_w_set(i64 %call, i64 %t49, i64 %call48)
  %t51 = load i64, ptr %t, align 4
  %add52 = add i64 %t51, 1
  store i64 %add52, ptr %t, align 4
  br label %while.cond26

while.end28:                                      ; preds = %while.cond26
  %a = alloca i64, align 8
  %state53 = load i64, ptr %state, align 4
  %call54 = call i64 @_sha256_w_get(i64 %state53, i64 0)
  store i64 %call54, ptr %a, align 4
  %b = alloca i64, align 8
  %state55 = load i64, ptr %state, align 4
  %call56 = call i64 @_sha256_w_get(i64 %state55, i64 1)
  store i64 %call56, ptr %b, align 4
  %c = alloca i64, align 8
  %state57 = load i64, ptr %state, align 4
  %call58 = call i64 @_sha256_w_get(i64 %state57, i64 2)
  store i64 %call58, ptr %c, align 4
  %d = alloca i64, align 8
  %state59 = load i64, ptr %state, align 4
  %call60 = call i64 @_sha256_w_get(i64 %state59, i64 3)
  store i64 %call60, ptr %d, align 4
  %e = alloca i64, align 8
  %state61 = load i64, ptr %state, align 4
  %call62 = call i64 @_sha256_w_get(i64 %state61, i64 4)
  store i64 %call62, ptr %e, align 4
  %f = alloca i64, align 8
  %state63 = load i64, ptr %state, align 4
  %call64 = call i64 @_sha256_w_get(i64 %state63, i64 5)
  store i64 %call64, ptr %f, align 4
  %g = alloca i64, align 8
  %state65 = load i64, ptr %state, align 4
  %call66 = call i64 @_sha256_w_get(i64 %state65, i64 6)
  store i64 %call66, ptr %g, align 4
  %h = alloca i64, align 8
  %state67 = load i64, ptr %state, align 4
  %call68 = call i64 @_sha256_w_get(i64 %state67, i64 7)
  store i64 %call68, ptr %h, align 4
  %r = alloca i64, align 8
  store i64 0, ptr %r, align 4
  br label %while.cond69

while.cond69:                                     ; preds = %while.body70, %while.end28
  %r72 = load i64, ptr %r, align 4
  %lt73 = icmp slt i64 %r72, 64
  %lt.i6474 = zext i1 %lt73 to i64
  %cond75 = trunc i64 %lt.i6474 to i1
  br i1 %cond75, label %while.body70, label %while.end71

while.body70:                                     ; preds = %while.cond69
  %h76 = load i64, ptr %h, align 4
  %e77 = load i64, ptr %e, align 4
  %call78 = call i64 @_sha256_big_sigma1(i64 %e77)
  %call79 = call i64 @_sha256_u32_add(i64 %h76, i64 %call78)
  %e80 = load i64, ptr %e, align 4
  %f81 = load i64, ptr %f, align 4
  %g82 = load i64, ptr %g, align 4
  %call83 = call i64 @_sha256_ch(i64 %e80, i64 %f81, i64 %g82)
  %r84 = load i64, ptr %r, align 4
  %call85 = call i64 @_sha256_k(i64 %r84)
  %r86 = load i64, ptr %r, align 4
  %call87 = call i64 @_sha256_w_get(i64 %call, i64 %r86)
  %call88 = call i64 @_sha256_u32_add(i64 %call85, i64 %call87)
  %call89 = call i64 @_sha256_u32_add(i64 %call83, i64 %call88)
  %call90 = call i64 @_sha256_u32_add(i64 %call79, i64 %call89)
  %a91 = load i64, ptr %a, align 4
  %call92 = call i64 @_sha256_big_sigma0(i64 %a91)
  %a93 = load i64, ptr %a, align 4
  %b94 = load i64, ptr %b, align 4
  %c95 = load i64, ptr %c, align 4
  %call96 = call i64 @_sha256_maj(i64 %a93, i64 %b94, i64 %c95)
  %call97 = call i64 @_sha256_u32_add(i64 %call92, i64 %call96)
  %g98 = load i64, ptr %g, align 4
  store i64 %g98, ptr %h, align 4
  %f99 = load i64, ptr %f, align 4
  store i64 %f99, ptr %g, align 4
  %e100 = load i64, ptr %e, align 4
  store i64 %e100, ptr %f, align 4
  %d101 = load i64, ptr %d, align 4
  %call102 = call i64 @_sha256_u32_add(i64 %d101, i64 %call90)
  store i64 %call102, ptr %e, align 4
  %c103 = load i64, ptr %c, align 4
  store i64 %c103, ptr %d, align 4
  %b104 = load i64, ptr %b, align 4
  store i64 %b104, ptr %c, align 4
  %a105 = load i64, ptr %a, align 4
  store i64 %a105, ptr %b, align 4
  %call106 = call i64 @_sha256_u32_add(i64 %call90, i64 %call97)
  store i64 %call106, ptr %a, align 4
  %r107 = load i64, ptr %r, align 4
  %add108 = add i64 %r107, 1
  store i64 %add108, ptr %r, align 4
  br label %while.cond69

while.end71:                                      ; preds = %while.cond69
  %state109 = load i64, ptr %state, align 4
  %state110 = load i64, ptr %state, align 4
  %call111 = call i64 @_sha256_w_get(i64 %state110, i64 0)
  %a112 = load i64, ptr %a, align 4
  %call113 = call i64 @_sha256_u32_add(i64 %call111, i64 %a112)
  %call114 = call i64 @_sha256_w_set(i64 %state109, i64 0, i64 %call113)
  %state115 = load i64, ptr %state, align 4
  %state116 = load i64, ptr %state, align 4
  %call117 = call i64 @_sha256_w_get(i64 %state116, i64 1)
  %b118 = load i64, ptr %b, align 4
  %call119 = call i64 @_sha256_u32_add(i64 %call117, i64 %b118)
  %call120 = call i64 @_sha256_w_set(i64 %state115, i64 1, i64 %call119)
  %state121 = load i64, ptr %state, align 4
  %state122 = load i64, ptr %state, align 4
  %call123 = call i64 @_sha256_w_get(i64 %state122, i64 2)
  %c124 = load i64, ptr %c, align 4
  %call125 = call i64 @_sha256_u32_add(i64 %call123, i64 %c124)
  %call126 = call i64 @_sha256_w_set(i64 %state121, i64 2, i64 %call125)
  %state127 = load i64, ptr %state, align 4
  %state128 = load i64, ptr %state, align 4
  %call129 = call i64 @_sha256_w_get(i64 %state128, i64 3)
  %d130 = load i64, ptr %d, align 4
  %call131 = call i64 @_sha256_u32_add(i64 %call129, i64 %d130)
  %call132 = call i64 @_sha256_w_set(i64 %state127, i64 3, i64 %call131)
  %state133 = load i64, ptr %state, align 4
  %state134 = load i64, ptr %state, align 4
  %call135 = call i64 @_sha256_w_get(i64 %state134, i64 4)
  %e136 = load i64, ptr %e, align 4
  %call137 = call i64 @_sha256_u32_add(i64 %call135, i64 %e136)
  %call138 = call i64 @_sha256_w_set(i64 %state133, i64 4, i64 %call137)
  %state139 = load i64, ptr %state, align 4
  %state140 = load i64, ptr %state, align 4
  %call141 = call i64 @_sha256_w_get(i64 %state140, i64 5)
  %f142 = load i64, ptr %f, align 4
  %call143 = call i64 @_sha256_u32_add(i64 %call141, i64 %f142)
  %call144 = call i64 @_sha256_w_set(i64 %state139, i64 5, i64 %call143)
  %state145 = load i64, ptr %state, align 4
  %state146 = load i64, ptr %state, align 4
  %call147 = call i64 @_sha256_w_get(i64 %state146, i64 6)
  %g148 = load i64, ptr %g, align 4
  %call149 = call i64 @_sha256_u32_add(i64 %call147, i64 %g148)
  %call150 = call i64 @_sha256_w_set(i64 %state145, i64 6, i64 %call149)
  %state151 = load i64, ptr %state, align 4
  %state152 = load i64, ptr %state, align 4
  %call153 = call i64 @_sha256_w_get(i64 %state152, i64 7)
  %h154 = load i64, ptr %h, align 4
  %call155 = call i64 @_sha256_u32_add(i64 %call153, i64 %h154)
  %call156 = call i64 @_sha256_w_set(i64 %state151, i64 7, i64 %call155)
  %call157 = call i64 @free(i64 %call)
  ret i64 0
}

define internal i64 @_sha256_hex_nibble(i64 %0) {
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

define internal i64 @_sha256_hex_byte(i64 %0) {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 4
  %val1 = load i64, ptr %val, align 4
  %shr = ashr i64 %val1, 4
  %and = and i64 %shr, 15
  %val2 = load i64, ptr %val, align 4
  %and3 = and i64 %val2, 15
  %call = call i64 @_sha256_hex_nibble(i64 %and)
  %call4 = call i64 @_sha256_hex_nibble(i64 %and3)
  ret i64 0
}

define internal i64 @_sha256_to_hex(i64 %0) {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 4
  %result = alloca i64, align 8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %result, align 4
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i1, 8
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %state2 = load i64, ptr %state, align 4
  %i3 = load i64, ptr %i, align 4
  %call = call i64 @_sha256_w_get(i64 %state2, i64 %i3)
  %shr = ashr i64 %call, 24
  %and = and i64 %shr, 255
  %shr4 = ashr i64 %call, 16
  %and5 = and i64 %shr4, 255
  %shr6 = ashr i64 %call, 8
  %and7 = and i64 %shr6, 255
  %and8 = and i64 %call, 255
  %call9 = call i64 @_sha256_hex_byte(i64 %and)
  %call10 = call i64 @_sha256_hex_byte(i64 %and5)
  %call11 = call i64 @_sha256_hex_byte(i64 %and7)
  %call12 = call i64 @_sha256_hex_byte(i64 %and8)
  store i64 0, ptr %result, align 4
  %i13 = load i64, ptr %i, align 4
  %add = add i64 %i13, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %result14 = load i64, ptr %result, align 4
  ret i64 %result14
}

define internal i64 @_sha256_hash_buf(i64 %0, i64 %1, i64 %2) {
entry:
  %buf = alloca i64, align 8
  store i64 %0, ptr %buf, align 4
  %len = alloca i64, align 8
  store i64 %1, ptr %len, align 4
  %state = alloca i64, align 8
  store i64 %2, ptr %state, align 4
  %state1 = load i64, ptr %state, align 4
  %call = call i64 @_sha256_w_set(i64 %state1, i64 0, i64 1779033703)
  %state2 = load i64, ptr %state, align 4
  %call3 = call i64 @_sha256_w_set(i64 %state2, i64 1, i64 3144134277)
  %state4 = load i64, ptr %state, align 4
  %call5 = call i64 @_sha256_w_set(i64 %state4, i64 2, i64 1013904242)
  %state6 = load i64, ptr %state, align 4
  %call7 = call i64 @_sha256_w_set(i64 %state6, i64 3, i64 2773480762)
  %state8 = load i64, ptr %state, align 4
  %call9 = call i64 @_sha256_w_set(i64 %state8, i64 4, i64 1359893119)
  %state10 = load i64, ptr %state, align 4
  %call11 = call i64 @_sha256_w_set(i64 %state10, i64 5, i64 2600822924)
  %state12 = load i64, ptr %state, align 4
  %call13 = call i64 @_sha256_w_set(i64 %state12, i64 6, i64 528734635)
  %state14 = load i64, ptr %state, align 4
  %call15 = call i64 @_sha256_w_set(i64 %state14, i64 7, i64 1541459225)
  %padded_len = alloca i64, align 8
  %len16 = load i64, ptr %len, align 4
  %add = add i64 %len16, 1
  %add17 = add i64 %add, 8
  store i64 %add17, ptr %padded_len, align 4
  %padded_len18 = load i64, ptr %padded_len, align 4
  %padded_len19 = load i64, ptr %padded_len, align 4
  %div = sdiv i64 %padded_len19, 64
  %mul = mul i64 %div, 64
  %sub = sub i64 %padded_len18, %mul
  %ne = icmp ne i64 %sub, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %padded_len20 = load i64, ptr %padded_len, align 4
  %sub21 = sub i64 64, %sub
  %add22 = add i64 %padded_len20, %sub21
  store i64 %add22, ptr %padded_len, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add22, %then ], [ 0, %else ]
  %padded_len23 = load i64, ptr %padded_len, align 4
  %call24 = call i64 @calloc(i64 %padded_len23, i64 8)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %merge
  %i25 = load i64, ptr %i, align 4
  %len26 = load i64, ptr %len, align 4
  %lt = icmp slt i64 %i25, %len26
  %lt.i64 = zext i1 %lt to i64
  %cond27 = trunc i64 %lt.i64 to i1
  br i1 %cond27, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i28 = load i64, ptr %i, align 4
  %buf29 = load i64, ptr %buf, align 4
  %i30 = load i64, ptr %i, align 4
  %call31 = call i64 @_sha256_w_get(i64 %buf29, i64 %i30)
  %call32 = call i64 @_sha256_w_set(i64 %call24, i64 %i28, i64 %call31)
  %i33 = load i64, ptr %i, align 4
  %add34 = add i64 %i33, 1
  store i64 %add34, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %len35 = load i64, ptr %len, align 4
  %call36 = call i64 @_sha256_w_set(i64 %call24, i64 %len35, i64 128)
  %len37 = load i64, ptr %len, align 4
  %mul38 = mul i64 %len37, 8
  %padded_len39 = load i64, ptr %padded_len, align 4
  %sub40 = sub i64 %padded_len39, 8
  %shr = ashr i64 %mul38, 56
  %and = and i64 %shr, 255
  %call41 = call i64 @_sha256_w_set(i64 %call24, i64 %sub40, i64 %and)
  %padded_len42 = load i64, ptr %padded_len, align 4
  %sub43 = sub i64 %padded_len42, 7
  %shr44 = ashr i64 %mul38, 48
  %and45 = and i64 %shr44, 255
  %call46 = call i64 @_sha256_w_set(i64 %call24, i64 %sub43, i64 %and45)
  %padded_len47 = load i64, ptr %padded_len, align 4
  %sub48 = sub i64 %padded_len47, 6
  %shr49 = ashr i64 %mul38, 40
  %and50 = and i64 %shr49, 255
  %call51 = call i64 @_sha256_w_set(i64 %call24, i64 %sub48, i64 %and50)
  %padded_len52 = load i64, ptr %padded_len, align 4
  %sub53 = sub i64 %padded_len52, 5
  %shr54 = ashr i64 %mul38, 32
  %and55 = and i64 %shr54, 255
  %call56 = call i64 @_sha256_w_set(i64 %call24, i64 %sub53, i64 %and55)
  %padded_len57 = load i64, ptr %padded_len, align 4
  %sub58 = sub i64 %padded_len57, 4
  %shr59 = ashr i64 %mul38, 24
  %and60 = and i64 %shr59, 255
  %call61 = call i64 @_sha256_w_set(i64 %call24, i64 %sub58, i64 %and60)
  %padded_len62 = load i64, ptr %padded_len, align 4
  %sub63 = sub i64 %padded_len62, 3
  %shr64 = ashr i64 %mul38, 16
  %and65 = and i64 %shr64, 255
  %call66 = call i64 @_sha256_w_set(i64 %call24, i64 %sub63, i64 %and65)
  %padded_len67 = load i64, ptr %padded_len, align 4
  %sub68 = sub i64 %padded_len67, 2
  %shr69 = ashr i64 %mul38, 8
  %and70 = and i64 %shr69, 255
  %call71 = call i64 @_sha256_w_set(i64 %call24, i64 %sub68, i64 %and70)
  %padded_len72 = load i64, ptr %padded_len, align 4
  %sub73 = sub i64 %padded_len72, 1
  %and74 = and i64 %mul38, 255
  %call75 = call i64 @_sha256_w_set(i64 %call24, i64 %sub73, i64 %and74)
  %block = alloca i64, align 8
  store i64 0, ptr %block, align 4
  br label %while.cond76

while.cond76:                                     ; preds = %while.body77, %while.end
  %block79 = load i64, ptr %block, align 4
  %padded_len80 = load i64, ptr %padded_len, align 4
  %lt81 = icmp slt i64 %block79, %padded_len80
  %lt.i6482 = zext i1 %lt81 to i64
  %cond83 = trunc i64 %lt.i6482 to i1
  br i1 %cond83, label %while.body77, label %while.end78

while.body77:                                     ; preds = %while.cond76
  %state84 = load i64, ptr %state, align 4
  %block85 = load i64, ptr %block, align 4
  %call86 = call i64 @_sha256_block(i64 %state84, i64 %call24, i64 %block85)
  %block87 = load i64, ptr %block, align 4
  %add88 = add i64 %block87, 64
  store i64 %add88, ptr %block, align 4
  br label %while.cond76

while.end78:                                      ; preds = %while.cond76
  %call89 = call i64 @free(i64 %call24)
  ret i64 0
}

define i64 @crypto_sha256(i64 %0) {
entry:
  %data = alloca i64, align 8
  store i64 %0, ptr %data, align 4
  %data1 = load i64, ptr %data, align 4
  %call = call i64 @len(i64 %data1)
  %call2 = call i64 @calloc(i64 %call, i64 8)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i3, %call
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 4
  %data5 = load i64, ptr %data, align 4
  %i6 = load i64, ptr %i, align 4
  %chr = call i64 @byte_at(i64 %data5, i64 %i6)
  %call7 = call i64 @_sha256_w_set(i64 %call2, i64 %i4, i64 %chr)
  %i8 = load i64, ptr %i, align 4
  %add = add i64 %i8, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %call9 = call i64 @calloc(i64 8, i64 8)
  %call10 = call i64 @_sha256_hash_buf(i64 %call2, i64 %call, i64 %call9)
  %call11 = call i64 @_sha256_to_hex(i64 %call9)
  %call12 = call i64 @free(i64 %call2)
  %call13 = call i64 @free(i64 %call9)
  ret i64 %call11
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @crypto_hmac_sha256_buf(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %key_buf = alloca i64, align 8
  store i64 %0, ptr %key_buf, align 4
  %key_len = alloca i64, align 8
  store i64 %1, ptr %key_len, align 4
  %msg_buf = alloca i64, align 8
  store i64 %2, ptr %msg_buf, align 4
  %msg_len = alloca i64, align 8
  store i64 %3, ptr %msg_len, align 4
  %call = call i64 @calloc(i64 64, i64 8)
  %key_len1 = load i64, ptr %key_len, align 4
  %gt = icmp sgt i64 %key_len1, 64
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %call2 = call i64 @calloc(i64 8, i64 8)
  %key_buf3 = load i64, ptr %key_buf, align 4
  %key_len4 = load i64, ptr %key_len, align 4
  %call5 = call i64 @_sha256_hash_buf(i64 %key_buf3, i64 %key_len4, i64 %call2)
  %wi = alloca i64, align 8
  store i64 0, ptr %wi, align 4
  br label %while.cond

else:                                             ; preds = %entry
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond31

merge:                                            ; preds = %while.end33, %while.end
  %ifval = phi i64 [ %call30, %while.end ], [ 0, %while.end33 ]
  %msg_len46 = load i64, ptr %msg_len, align 4
  %add47 = add i64 64, %msg_len46
  %call48 = call i64 @calloc(i64 %add47, i64 8)
  %i49 = alloca i64, align 8
  store i64 0, ptr %i49, align 4
  br label %while.cond50

while.cond:                                       ; preds = %while.body, %then
  %wi6 = load i64, ptr %wi, align 4
  %lt = icmp slt i64 %wi6, 8
  %lt.i64 = zext i1 %lt to i64
  %cond7 = trunc i64 %lt.i64 to i1
  br i1 %cond7, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %wi8 = load i64, ptr %wi, align 4
  %call9 = call i64 @_sha256_w_get(i64 %call2, i64 %wi8)
  %wi10 = load i64, ptr %wi, align 4
  %mul = mul i64 %wi10, 4
  %shr = ashr i64 %call9, 24
  %and = and i64 %shr, 255
  %call11 = call i64 @_sha256_w_set(i64 %call, i64 %mul, i64 %and)
  %wi12 = load i64, ptr %wi, align 4
  %mul13 = mul i64 %wi12, 4
  %add = add i64 %mul13, 1
  %shr14 = ashr i64 %call9, 16
  %and15 = and i64 %shr14, 255
  %call16 = call i64 @_sha256_w_set(i64 %call, i64 %add, i64 %and15)
  %wi17 = load i64, ptr %wi, align 4
  %mul18 = mul i64 %wi17, 4
  %add19 = add i64 %mul18, 2
  %shr20 = ashr i64 %call9, 8
  %and21 = and i64 %shr20, 255
  %call22 = call i64 @_sha256_w_set(i64 %call, i64 %add19, i64 %and21)
  %wi23 = load i64, ptr %wi, align 4
  %mul24 = mul i64 %wi23, 4
  %add25 = add i64 %mul24, 3
  %and26 = and i64 %call9, 255
  %call27 = call i64 @_sha256_w_set(i64 %call, i64 %add25, i64 %and26)
  %wi28 = load i64, ptr %wi, align 4
  %add29 = add i64 %wi28, 1
  store i64 %add29, ptr %wi, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %call30 = call i64 @free(i64 %call2)
  br label %merge

while.cond31:                                     ; preds = %while.body32, %else
  %i34 = load i64, ptr %i, align 4
  %key_len35 = load i64, ptr %key_len, align 4
  %lt36 = icmp slt i64 %i34, %key_len35
  %lt.i6437 = zext i1 %lt36 to i64
  %cond38 = trunc i64 %lt.i6437 to i1
  br i1 %cond38, label %while.body32, label %while.end33

while.body32:                                     ; preds = %while.cond31
  %i39 = load i64, ptr %i, align 4
  %key_buf40 = load i64, ptr %key_buf, align 4
  %i41 = load i64, ptr %i, align 4
  %call42 = call i64 @_sha256_w_get(i64 %key_buf40, i64 %i41)
  %call43 = call i64 @_sha256_w_set(i64 %call, i64 %i39, i64 %call42)
  %i44 = load i64, ptr %i, align 4
  %add45 = add i64 %i44, 1
  store i64 %add45, ptr %i, align 4
  br label %while.cond31

while.end33:                                      ; preds = %while.cond31
  br label %merge

while.cond50:                                     ; preds = %while.body51, %merge
  %i53 = load i64, ptr %i49, align 4
  %lt54 = icmp slt i64 %i53, 64
  %lt.i6455 = zext i1 %lt54 to i64
  %cond56 = trunc i64 %lt.i6455 to i1
  br i1 %cond56, label %while.body51, label %while.end52

while.body51:                                     ; preds = %while.cond50
  %i57 = load i64, ptr %i49, align 4
  %i58 = load i64, ptr %i49, align 4
  %call59 = call i64 @_sha256_w_get(i64 %call, i64 %i58)
  %xor = xor i64 %call59, 54
  %and60 = and i64 %xor, 255
  %call61 = call i64 @_sha256_w_set(i64 %call48, i64 %i57, i64 %and60)
  %i62 = load i64, ptr %i49, align 4
  %add63 = add i64 %i62, 1
  store i64 %add63, ptr %i49, align 4
  br label %while.cond50

while.end52:                                      ; preds = %while.cond50
  store i64 0, ptr %i49, align 4
  br label %while.cond64

while.cond64:                                     ; preds = %while.body65, %while.end52
  %i67 = load i64, ptr %i49, align 4
  %msg_len68 = load i64, ptr %msg_len, align 4
  %lt69 = icmp slt i64 %i67, %msg_len68
  %lt.i6470 = zext i1 %lt69 to i64
  %cond71 = trunc i64 %lt.i6470 to i1
  br i1 %cond71, label %while.body65, label %while.end66

while.body65:                                     ; preds = %while.cond64
  %i72 = load i64, ptr %i49, align 4
  %add73 = add i64 64, %i72
  %msg_buf74 = load i64, ptr %msg_buf, align 4
  %i75 = load i64, ptr %i49, align 4
  %call76 = call i64 @_sha256_w_get(i64 %msg_buf74, i64 %i75)
  %call77 = call i64 @_sha256_w_set(i64 %call48, i64 %add73, i64 %call76)
  %i78 = load i64, ptr %i49, align 4
  %add79 = add i64 %i78, 1
  store i64 %add79, ptr %i49, align 4
  br label %while.cond64

while.end66:                                      ; preds = %while.cond64
  %call80 = call i64 @calloc(i64 8, i64 8)
  %call81 = call i64 @_sha256_hash_buf(i64 %call48, i64 %add47, i64 %call80)
  %call82 = call i64 @free(i64 %call48)
  %call83 = call i64 @calloc(i64 96, i64 8)
  store i64 0, ptr %i49, align 4
  br label %while.cond84

while.cond84:                                     ; preds = %while.body85, %while.end66
  %i87 = load i64, ptr %i49, align 4
  %lt88 = icmp slt i64 %i87, 64
  %lt.i6489 = zext i1 %lt88 to i64
  %cond90 = trunc i64 %lt.i6489 to i1
  br i1 %cond90, label %while.body85, label %while.end86

while.body85:                                     ; preds = %while.cond84
  %i91 = load i64, ptr %i49, align 4
  %i92 = load i64, ptr %i49, align 4
  %call93 = call i64 @_sha256_w_get(i64 %call, i64 %i92)
  %xor94 = xor i64 %call93, 92
  %and95 = and i64 %xor94, 255
  %call96 = call i64 @_sha256_w_set(i64 %call83, i64 %i91, i64 %and95)
  %i97 = load i64, ptr %i49, align 4
  %add98 = add i64 %i97, 1
  store i64 %add98, ptr %i49, align 4
  br label %while.cond84

while.end86:                                      ; preds = %while.cond84
  %wi99 = alloca i64, align 8
  store i64 0, ptr %wi99, align 4
  br label %while.cond100

while.cond100:                                    ; preds = %while.body101, %while.end86
  %wi103 = load i64, ptr %wi99, align 4
  %lt104 = icmp slt i64 %wi103, 8
  %lt.i64105 = zext i1 %lt104 to i64
  %cond106 = trunc i64 %lt.i64105 to i1
  br i1 %cond106, label %while.body101, label %while.end102

while.body101:                                    ; preds = %while.cond100
  %wi107 = load i64, ptr %wi99, align 4
  %call108 = call i64 @_sha256_w_get(i64 %call80, i64 %wi107)
  %wi109 = load i64, ptr %wi99, align 4
  %mul110 = mul i64 %wi109, 4
  %add111 = add i64 64, %mul110
  %shr112 = ashr i64 %call108, 24
  %and113 = and i64 %shr112, 255
  %call114 = call i64 @_sha256_w_set(i64 %call83, i64 %add111, i64 %and113)
  %wi115 = load i64, ptr %wi99, align 4
  %mul116 = mul i64 %wi115, 4
  %add117 = add i64 64, %mul116
  %add118 = add i64 %add117, 1
  %shr119 = ashr i64 %call108, 16
  %and120 = and i64 %shr119, 255
  %call121 = call i64 @_sha256_w_set(i64 %call83, i64 %add118, i64 %and120)
  %wi122 = load i64, ptr %wi99, align 4
  %mul123 = mul i64 %wi122, 4
  %add124 = add i64 64, %mul123
  %add125 = add i64 %add124, 2
  %shr126 = ashr i64 %call108, 8
  %and127 = and i64 %shr126, 255
  %call128 = call i64 @_sha256_w_set(i64 %call83, i64 %add125, i64 %and127)
  %wi129 = load i64, ptr %wi99, align 4
  %mul130 = mul i64 %wi129, 4
  %add131 = add i64 64, %mul130
  %add132 = add i64 %add131, 3
  %and133 = and i64 %call108, 255
  %call134 = call i64 @_sha256_w_set(i64 %call83, i64 %add132, i64 %and133)
  %wi135 = load i64, ptr %wi99, align 4
  %add136 = add i64 %wi135, 1
  store i64 %add136, ptr %wi99, align 4
  br label %while.cond100

while.end102:                                     ; preds = %while.cond100
  %call137 = call i64 @calloc(i64 8, i64 8)
  %call138 = call i64 @_sha256_hash_buf(i64 %call83, i64 96, i64 %call137)
  %call139 = call i64 @_sha256_to_hex(i64 %call137)
  %call140 = call i64 @free(i64 %call83)
  %call141 = call i64 @free(i64 %call137)
  %call142 = call i64 @free(i64 %call80)
  %call143 = call i64 @free(i64 %call)
  ret i64 %call139
}

define i64 @crypto_hmac_sha256(i64 %0, i64 %1) {
entry:
  %key = alloca i64, align 8
  store i64 %0, ptr %key, align 4
  %message = alloca i64, align 8
  store i64 %1, ptr %message, align 4
  %key1 = load i64, ptr %key, align 4
  %call = call i64 @len(i64 %key1)
  %message2 = load i64, ptr %message, align 4
  %call3 = call i64 @len(i64 %message2)
  %call4 = call i64 @calloc(i64 %call, i64 8)
  %call5 = call i64 @calloc(i64 %call3, i64 8)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %i6 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i6, %call
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i7 = load i64, ptr %i, align 4
  %key8 = load i64, ptr %key, align 4
  %i9 = load i64, ptr %i, align 4
  %chr = call i64 @byte_at(i64 %key8, i64 %i9)
  %call10 = call i64 @_sha256_w_set(i64 %call4, i64 %i7, i64 %chr)
  %i11 = load i64, ptr %i, align 4
  %add = add i64 %i11, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 4
  br label %while.cond12

while.cond12:                                     ; preds = %while.body13, %while.end
  %i15 = load i64, ptr %i, align 4
  %lt16 = icmp slt i64 %i15, %call3
  %lt.i6417 = zext i1 %lt16 to i64
  %cond18 = trunc i64 %lt.i6417 to i1
  br i1 %cond18, label %while.body13, label %while.end14

while.body13:                                     ; preds = %while.cond12
  %i19 = load i64, ptr %i, align 4
  %message20 = load i64, ptr %message, align 4
  %i21 = load i64, ptr %i, align 4
  %chr22 = call i64 @byte_at(i64 %message20, i64 %i21)
  %call23 = call i64 @_sha256_w_set(i64 %call5, i64 %i19, i64 %chr22)
  %i24 = load i64, ptr %i, align 4
  %add25 = add i64 %i24, 1
  store i64 %add25, ptr %i, align 4
  br label %while.cond12

while.end14:                                      ; preds = %while.cond12
  %call26 = call i64 @crypto_hmac_sha256_buf(i64 %call4, i64 %call, i64 %call5, i64 %call3)
  %call27 = call i64 @free(i64 %call4)
  %call28 = call i64 @free(i64 %call5)
  ret i64 %call26
}
