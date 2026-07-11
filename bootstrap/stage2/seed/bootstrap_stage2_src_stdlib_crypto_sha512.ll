; ModuleID = 'bootstrap/stage2/src/stdlib/crypto/sha512.vl'
source_filename = "bootstrap/stage2/src/stdlib/crypto/sha512.vl"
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

declare i64 @println(i64)

declare i64 @calloc(i64, i64)

declare i64 @free(i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

declare i64 @__vela_crypto_rotr64(i64, i64)

declare i64 @__vela_crypto_lshr(i64, i64)

define internal i64 @_sha512_ch(i64 %0, i64 %1, i64 %2) {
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
  %xor = xor i64 %x3, -1
  %z4 = load i64, ptr %z, align 4
  %and5 = and i64 %xor, %z4
  %xor6 = xor i64 %and, %and5
  ret i64 %xor6
}

define internal i64 @_sha512_maj(i64 %0, i64 %1, i64 %2) {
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
  ret i64 %xor9
}

define internal i64 @_sha512_big_sigma0(i64 %0) {
entry:
  %x = alloca i64, align 8
  store i64 %0, ptr %x, align 4
  %x1 = load i64, ptr %x, align 4
  %call = call i64 @__vela_crypto_rotr64(i64 %x1, i64 28)
  %x2 = load i64, ptr %x, align 4
  %call3 = call i64 @__vela_crypto_rotr64(i64 %x2, i64 34)
  %xor = xor i64 %call, %call3
  %x4 = load i64, ptr %x, align 4
  %call5 = call i64 @__vela_crypto_rotr64(i64 %x4, i64 39)
  %xor6 = xor i64 %xor, %call5
  ret i64 %xor6
}

define internal i64 @_sha512_big_sigma1(i64 %0) {
entry:
  %x = alloca i64, align 8
  store i64 %0, ptr %x, align 4
  %x1 = load i64, ptr %x, align 4
  %call = call i64 @__vela_crypto_rotr64(i64 %x1, i64 14)
  %x2 = load i64, ptr %x, align 4
  %call3 = call i64 @__vela_crypto_rotr64(i64 %x2, i64 18)
  %xor = xor i64 %call, %call3
  %x4 = load i64, ptr %x, align 4
  %call5 = call i64 @__vela_crypto_rotr64(i64 %x4, i64 41)
  %xor6 = xor i64 %xor, %call5
  ret i64 %xor6
}

define internal i64 @_sha512_small_sigma0(i64 %0) {
entry:
  %x = alloca i64, align 8
  store i64 %0, ptr %x, align 4
  %x1 = load i64, ptr %x, align 4
  %call = call i64 @__vela_crypto_rotr64(i64 %x1, i64 1)
  %x2 = load i64, ptr %x, align 4
  %call3 = call i64 @__vela_crypto_rotr64(i64 %x2, i64 8)
  %xor = xor i64 %call, %call3
  %x4 = load i64, ptr %x, align 4
  %call5 = call i64 @__vela_crypto_lshr(i64 %x4, i64 7)
  %xor6 = xor i64 %xor, %call5
  ret i64 %xor6
}

define internal i64 @_sha512_small_sigma1(i64 %0) {
entry:
  %x = alloca i64, align 8
  store i64 %0, ptr %x, align 4
  %x1 = load i64, ptr %x, align 4
  %call = call i64 @__vela_crypto_rotr64(i64 %x1, i64 19)
  %x2 = load i64, ptr %x, align 4
  %call3 = call i64 @__vela_crypto_rotr64(i64 %x2, i64 61)
  %xor = xor i64 %call, %call3
  %x4 = load i64, ptr %x, align 4
  %call5 = call i64 @__vela_crypto_lshr(i64 %x4, i64 6)
  %xor6 = xor i64 %xor, %call5
  ret i64 %xor6
}

define internal i64 @_sha512_k(i64 %0) {
entry:
  %i = alloca i64, align 8
  store i64 %0, ptr %i, align 4
  %i1 = load i64, ptr %i, align 4
  %eq = icmp eq i64 %i1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 4794697086780616226

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %i2 = load i64, ptr %i, align 4
  %eq3 = icmp eq i64 %i2, 1
  %eq.i644 = zext i1 %eq3 to i64
  %cond5 = trunc i64 %eq.i644 to i1
  br i1 %cond5, label %then6, label %else7

then6:                                            ; preds = %merge
  ret i64 8158064640168781261

else7:                                            ; preds = %merge
  br label %merge8

merge8:                                           ; preds = %else7
  %i9 = load i64, ptr %i, align 4
  %eq10 = icmp eq i64 %i9, 2
  %eq.i6411 = zext i1 %eq10 to i64
  %cond12 = trunc i64 %eq.i6411 to i1
  br i1 %cond12, label %then13, label %else14

then13:                                           ; preds = %merge8
  ret i64 -5349999486874862801

else14:                                           ; preds = %merge8
  br label %merge15

merge15:                                          ; preds = %else14
  %i16 = load i64, ptr %i, align 4
  %eq17 = icmp eq i64 %i16, 3
  %eq.i6418 = zext i1 %eq17 to i64
  %cond19 = trunc i64 %eq.i6418 to i1
  br i1 %cond19, label %then20, label %else21

then20:                                           ; preds = %merge15
  ret i64 -1606136188198331460

else21:                                           ; preds = %merge15
  br label %merge22

merge22:                                          ; preds = %else21
  %i23 = load i64, ptr %i, align 4
  %eq24 = icmp eq i64 %i23, 4
  %eq.i6425 = zext i1 %eq24 to i64
  %cond26 = trunc i64 %eq.i6425 to i1
  br i1 %cond26, label %then27, label %else28

then27:                                           ; preds = %merge22
  ret i64 4131703408338449720

else28:                                           ; preds = %merge22
  br label %merge29

merge29:                                          ; preds = %else28
  %i30 = load i64, ptr %i, align 4
  %eq31 = icmp eq i64 %i30, 5
  %eq.i6432 = zext i1 %eq31 to i64
  %cond33 = trunc i64 %eq.i6432 to i1
  br i1 %cond33, label %then34, label %else35

then34:                                           ; preds = %merge29
  ret i64 6480981068601479193

else35:                                           ; preds = %merge29
  br label %merge36

merge36:                                          ; preds = %else35
  %i37 = load i64, ptr %i, align 4
  %eq38 = icmp eq i64 %i37, 6
  %eq.i6439 = zext i1 %eq38 to i64
  %cond40 = trunc i64 %eq.i6439 to i1
  br i1 %cond40, label %then41, label %else42

then41:                                           ; preds = %merge36
  ret i64 -7908458776815382629

else42:                                           ; preds = %merge36
  br label %merge43

merge43:                                          ; preds = %else42
  %i44 = load i64, ptr %i, align 4
  %eq45 = icmp eq i64 %i44, 7
  %eq.i6446 = zext i1 %eq45 to i64
  %cond47 = trunc i64 %eq.i6446 to i1
  br i1 %cond47, label %then48, label %else49

then48:                                           ; preds = %merge43
  ret i64 -6116909921290321640

else49:                                           ; preds = %merge43
  br label %merge50

merge50:                                          ; preds = %else49
  %i51 = load i64, ptr %i, align 4
  %eq52 = icmp eq i64 %i51, 8
  %eq.i6453 = zext i1 %eq52 to i64
  %cond54 = trunc i64 %eq.i6453 to i1
  br i1 %cond54, label %then55, label %else56

then55:                                           ; preds = %merge50
  ret i64 -2880145864133508542

else56:                                           ; preds = %merge50
  br label %merge57

merge57:                                          ; preds = %else56
  %i58 = load i64, ptr %i, align 4
  %eq59 = icmp eq i64 %i58, 9
  %eq.i6460 = zext i1 %eq59 to i64
  %cond61 = trunc i64 %eq.i6460 to i1
  br i1 %cond61, label %then62, label %else63

then62:                                           ; preds = %merge57
  ret i64 1334009975649890238

else63:                                           ; preds = %merge57
  br label %merge64

merge64:                                          ; preds = %else63
  %i65 = load i64, ptr %i, align 4
  %eq66 = icmp eq i64 %i65, 10
  %eq.i6467 = zext i1 %eq66 to i64
  %cond68 = trunc i64 %eq.i6467 to i1
  br i1 %cond68, label %then69, label %else70

then69:                                           ; preds = %merge64
  ret i64 2608012711638119052

else70:                                           ; preds = %merge64
  br label %merge71

merge71:                                          ; preds = %else70
  %i72 = load i64, ptr %i, align 4
  %eq73 = icmp eq i64 %i72, 11
  %eq.i6474 = zext i1 %eq73 to i64
  %cond75 = trunc i64 %eq.i6474 to i1
  br i1 %cond75, label %then76, label %else77

then76:                                           ; preds = %merge71
  ret i64 6128411473006802146

else77:                                           ; preds = %merge71
  br label %merge78

merge78:                                          ; preds = %else77
  %i79 = load i64, ptr %i, align 4
  %eq80 = icmp eq i64 %i79, 12
  %eq.i6481 = zext i1 %eq80 to i64
  %cond82 = trunc i64 %eq.i6481 to i1
  br i1 %cond82, label %then83, label %else84

then83:                                           ; preds = %merge78
  ret i64 8268148722764581231

else84:                                           ; preds = %merge78
  br label %merge85

merge85:                                          ; preds = %else84
  %i86 = load i64, ptr %i, align 4
  %eq87 = icmp eq i64 %i86, 13
  %eq.i6488 = zext i1 %eq87 to i64
  %cond89 = trunc i64 %eq.i6488 to i1
  br i1 %cond89, label %then90, label %else91

then90:                                           ; preds = %merge85
  ret i64 -9160688886553864527

else91:                                           ; preds = %merge85
  br label %merge92

merge92:                                          ; preds = %else91
  %i93 = load i64, ptr %i, align 4
  %eq94 = icmp eq i64 %i93, 14
  %eq.i6495 = zext i1 %eq94 to i64
  %cond96 = trunc i64 %eq.i6495 to i1
  br i1 %cond96, label %then97, label %else98

then97:                                           ; preds = %merge92
  ret i64 -7215885187991268811

else98:                                           ; preds = %merge92
  br label %merge99

merge99:                                          ; preds = %else98
  %i100 = load i64, ptr %i, align 4
  %eq101 = icmp eq i64 %i100, 15
  %eq.i64102 = zext i1 %eq101 to i64
  %cond103 = trunc i64 %eq.i64102 to i1
  br i1 %cond103, label %then104, label %else105

then104:                                          ; preds = %merge99
  ret i64 -4495734319001033068

else105:                                          ; preds = %merge99
  br label %merge106

merge106:                                         ; preds = %else105
  %i107 = load i64, ptr %i, align 4
  %eq108 = icmp eq i64 %i107, 16
  %eq.i64109 = zext i1 %eq108 to i64
  %cond110 = trunc i64 %eq.i64109 to i1
  br i1 %cond110, label %then111, label %else112

then111:                                          ; preds = %merge106
  ret i64 -1973867731355612462

else112:                                          ; preds = %merge106
  br label %merge113

merge113:                                         ; preds = %else112
  %i114 = load i64, ptr %i, align 4
  %eq115 = icmp eq i64 %i114, 17
  %eq.i64116 = zext i1 %eq115 to i64
  %cond117 = trunc i64 %eq.i64116 to i1
  br i1 %cond117, label %then118, label %else119

then118:                                          ; preds = %merge113
  ret i64 -1171420211273849373

else119:                                          ; preds = %merge113
  br label %merge120

merge120:                                         ; preds = %else119
  %i121 = load i64, ptr %i, align 4
  %eq122 = icmp eq i64 %i121, 18
  %eq.i64123 = zext i1 %eq122 to i64
  %cond124 = trunc i64 %eq.i64123 to i1
  br i1 %cond124, label %then125, label %else126

then125:                                          ; preds = %merge120
  ret i64 1135362057144423861

else126:                                          ; preds = %merge120
  br label %merge127

merge127:                                         ; preds = %else126
  %i128 = load i64, ptr %i, align 4
  %eq129 = icmp eq i64 %i128, 19
  %eq.i64130 = zext i1 %eq129 to i64
  %cond131 = trunc i64 %eq.i64130 to i1
  br i1 %cond131, label %then132, label %else133

then132:                                          ; preds = %merge127
  ret i64 2597628984639134821

else133:                                          ; preds = %merge127
  br label %merge134

merge134:                                         ; preds = %else133
  %i135 = load i64, ptr %i, align 4
  %eq136 = icmp eq i64 %i135, 20
  %eq.i64137 = zext i1 %eq136 to i64
  %cond138 = trunc i64 %eq.i64137 to i1
  br i1 %cond138, label %then139, label %else140

then139:                                          ; preds = %merge134
  ret i64 3308224258029322869

else140:                                          ; preds = %merge134
  br label %merge141

merge141:                                         ; preds = %else140
  %i142 = load i64, ptr %i, align 4
  %eq143 = icmp eq i64 %i142, 21
  %eq.i64144 = zext i1 %eq143 to i64
  %cond145 = trunc i64 %eq.i64144 to i1
  br i1 %cond145, label %then146, label %else147

then146:                                          ; preds = %merge141
  ret i64 5365058923640841347

else147:                                          ; preds = %merge141
  br label %merge148

merge148:                                         ; preds = %else147
  %i149 = load i64, ptr %i, align 4
  %eq150 = icmp eq i64 %i149, 22
  %eq.i64151 = zext i1 %eq150 to i64
  %cond152 = trunc i64 %eq.i64151 to i1
  br i1 %cond152, label %then153, label %else154

then153:                                          ; preds = %merge148
  ret i64 6679025012923562964

else154:                                          ; preds = %merge148
  br label %merge155

merge155:                                         ; preds = %else154
  %i156 = load i64, ptr %i, align 4
  %eq157 = icmp eq i64 %i156, 23
  %eq.i64158 = zext i1 %eq157 to i64
  %cond159 = trunc i64 %eq.i64158 to i1
  br i1 %cond159, label %then160, label %else161

then160:                                          ; preds = %merge155
  ret i64 8573033837759648693

else161:                                          ; preds = %merge155
  br label %merge162

merge162:                                         ; preds = %else161
  %i163 = load i64, ptr %i, align 4
  %eq164 = icmp eq i64 %i163, 24
  %eq.i64165 = zext i1 %eq164 to i64
  %cond166 = trunc i64 %eq.i64165 to i1
  br i1 %cond166, label %then167, label %else168

then167:                                          ; preds = %merge162
  ret i64 -7476448914759557205

else168:                                          ; preds = %merge162
  br label %merge169

merge169:                                         ; preds = %else168
  %i170 = load i64, ptr %i, align 4
  %eq171 = icmp eq i64 %i170, 25
  %eq.i64172 = zext i1 %eq171 to i64
  %cond173 = trunc i64 %eq.i64172 to i1
  br i1 %cond173, label %then174, label %else175

then174:                                          ; preds = %merge169
  ret i64 -6327057829258317296

else175:                                          ; preds = %merge169
  br label %merge176

merge176:                                         ; preds = %else175
  %i177 = load i64, ptr %i, align 4
  %eq178 = icmp eq i64 %i177, 26
  %eq.i64179 = zext i1 %eq178 to i64
  %cond180 = trunc i64 %eq.i64179 to i1
  br i1 %cond180, label %then181, label %else182

then181:                                          ; preds = %merge176
  ret i64 -5763719355590565569

else182:                                          ; preds = %merge176
  br label %merge183

merge183:                                         ; preds = %else182
  %i184 = load i64, ptr %i, align 4
  %eq185 = icmp eq i64 %i184, 27
  %eq.i64186 = zext i1 %eq185 to i64
  %cond187 = trunc i64 %eq.i64186 to i1
  br i1 %cond187, label %then188, label %else189

then188:                                          ; preds = %merge183
  ret i64 -4658551843659510044

else189:                                          ; preds = %merge183
  br label %merge190

merge190:                                         ; preds = %else189
  %i191 = load i64, ptr %i, align 4
  %eq192 = icmp eq i64 %i191, 28
  %eq.i64193 = zext i1 %eq192 to i64
  %cond194 = trunc i64 %eq.i64193 to i1
  br i1 %cond194, label %then195, label %else196

then195:                                          ; preds = %merge190
  ret i64 -4116276920077217854

else196:                                          ; preds = %merge190
  br label %merge197

merge197:                                         ; preds = %else196
  %i198 = load i64, ptr %i, align 4
  %eq199 = icmp eq i64 %i198, 29
  %eq.i64200 = zext i1 %eq199 to i64
  %cond201 = trunc i64 %eq.i64200 to i1
  br i1 %cond201, label %then202, label %else203

then202:                                          ; preds = %merge197
  ret i64 -3051310485924567259

else203:                                          ; preds = %merge197
  br label %merge204

merge204:                                         ; preds = %else203
  %i205 = load i64, ptr %i, align 4
  %eq206 = icmp eq i64 %i205, 30
  %eq.i64207 = zext i1 %eq206 to i64
  %cond208 = trunc i64 %eq.i64207 to i1
  br i1 %cond208, label %then209, label %else210

then209:                                          ; preds = %merge204
  ret i64 489312712824947311

else210:                                          ; preds = %merge204
  br label %merge211

merge211:                                         ; preds = %else210
  %i212 = load i64, ptr %i, align 4
  %eq213 = icmp eq i64 %i212, 31
  %eq.i64214 = zext i1 %eq213 to i64
  %cond215 = trunc i64 %eq.i64214 to i1
  br i1 %cond215, label %then216, label %else217

then216:                                          ; preds = %merge211
  ret i64 1452737877330783856

else217:                                          ; preds = %merge211
  br label %merge218

merge218:                                         ; preds = %else217
  %i219 = load i64, ptr %i, align 4
  %eq220 = icmp eq i64 %i219, 32
  %eq.i64221 = zext i1 %eq220 to i64
  %cond222 = trunc i64 %eq.i64221 to i1
  br i1 %cond222, label %then223, label %else224

then223:                                          ; preds = %merge218
  ret i64 2861767655752347644

else224:                                          ; preds = %merge218
  br label %merge225

merge225:                                         ; preds = %else224
  %i226 = load i64, ptr %i, align 4
  %eq227 = icmp eq i64 %i226, 33
  %eq.i64228 = zext i1 %eq227 to i64
  %cond229 = trunc i64 %eq.i64228 to i1
  br i1 %cond229, label %then230, label %else231

then230:                                          ; preds = %merge225
  ret i64 3322285676063803686

else231:                                          ; preds = %merge225
  br label %merge232

merge232:                                         ; preds = %else231
  %i233 = load i64, ptr %i, align 4
  %eq234 = icmp eq i64 %i233, 34
  %eq.i64235 = zext i1 %eq234 to i64
  %cond236 = trunc i64 %eq.i64235 to i1
  br i1 %cond236, label %then237, label %else238

then237:                                          ; preds = %merge232
  ret i64 5560940570517711597

else238:                                          ; preds = %merge232
  br label %merge239

merge239:                                         ; preds = %else238
  %i240 = load i64, ptr %i, align 4
  %eq241 = icmp eq i64 %i240, 35
  %eq.i64242 = zext i1 %eq241 to i64
  %cond243 = trunc i64 %eq.i64242 to i1
  br i1 %cond243, label %then244, label %else245

then244:                                          ; preds = %merge239
  ret i64 5996557281743188959

else245:                                          ; preds = %merge239
  br label %merge246

merge246:                                         ; preds = %else245
  %i247 = load i64, ptr %i, align 4
  %eq248 = icmp eq i64 %i247, 36
  %eq.i64249 = zext i1 %eq248 to i64
  %cond250 = trunc i64 %eq.i64249 to i1
  br i1 %cond250, label %then251, label %else252

then251:                                          ; preds = %merge246
  ret i64 7280758554555802590

else252:                                          ; preds = %merge246
  br label %merge253

merge253:                                         ; preds = %else252
  %i254 = load i64, ptr %i, align 4
  %eq255 = icmp eq i64 %i254, 37
  %eq.i64256 = zext i1 %eq255 to i64
  %cond257 = trunc i64 %eq.i64256 to i1
  br i1 %cond257, label %then258, label %else259

then258:                                          ; preds = %merge253
  ret i64 8532644243296465576

else259:                                          ; preds = %merge253
  br label %merge260

merge260:                                         ; preds = %else259
  %i261 = load i64, ptr %i, align 4
  %eq262 = icmp eq i64 %i261, 38
  %eq.i64263 = zext i1 %eq262 to i64
  %cond264 = trunc i64 %eq.i64263 to i1
  br i1 %cond264, label %then265, label %else266

then265:                                          ; preds = %merge260
  ret i64 -9096487096722542874

else266:                                          ; preds = %merge260
  br label %merge267

merge267:                                         ; preds = %else266
  %i268 = load i64, ptr %i, align 4
  %eq269 = icmp eq i64 %i268, 39
  %eq.i64270 = zext i1 %eq269 to i64
  %cond271 = trunc i64 %eq.i64270 to i1
  br i1 %cond271, label %then272, label %else273

then272:                                          ; preds = %merge267
  ret i64 -7894198246740708037

else273:                                          ; preds = %merge267
  br label %merge274

merge274:                                         ; preds = %else273
  %i275 = load i64, ptr %i, align 4
  %eq276 = icmp eq i64 %i275, 40
  %eq.i64277 = zext i1 %eq276 to i64
  %cond278 = trunc i64 %eq.i64277 to i1
  br i1 %cond278, label %then279, label %else280

then279:                                          ; preds = %merge274
  ret i64 -6719396339535248540

else280:                                          ; preds = %merge274
  br label %merge281

merge281:                                         ; preds = %else280
  %i282 = load i64, ptr %i, align 4
  %eq283 = icmp eq i64 %i282, 41
  %eq.i64284 = zext i1 %eq283 to i64
  %cond285 = trunc i64 %eq.i64284 to i1
  br i1 %cond285, label %then286, label %else287

then286:                                          ; preds = %merge281
  ret i64 -6333637450476146687

else287:                                          ; preds = %merge281
  br label %merge288

merge288:                                         ; preds = %else287
  %i289 = load i64, ptr %i, align 4
  %eq290 = icmp eq i64 %i289, 42
  %eq.i64291 = zext i1 %eq290 to i64
  %cond292 = trunc i64 %eq.i64291 to i1
  br i1 %cond292, label %then293, label %else294

then293:                                          ; preds = %merge288
  ret i64 -4446306890439682159

else294:                                          ; preds = %merge288
  br label %merge295

merge295:                                         ; preds = %else294
  %i296 = load i64, ptr %i, align 4
  %eq297 = icmp eq i64 %i296, 43
  %eq.i64298 = zext i1 %eq297 to i64
  %cond299 = trunc i64 %eq.i64298 to i1
  br i1 %cond299, label %then300, label %else301

then300:                                          ; preds = %merge295
  ret i64 -4076793802049405392

else301:                                          ; preds = %merge295
  br label %merge302

merge302:                                         ; preds = %else301
  %i303 = load i64, ptr %i, align 4
  %eq304 = icmp eq i64 %i303, 44
  %eq.i64305 = zext i1 %eq304 to i64
  %cond306 = trunc i64 %eq.i64305 to i1
  br i1 %cond306, label %then307, label %else308

then307:                                          ; preds = %merge302
  ret i64 -3345356375505022440

else308:                                          ; preds = %merge302
  br label %merge309

merge309:                                         ; preds = %else308
  %i310 = load i64, ptr %i, align 4
  %eq311 = icmp eq i64 %i310, 45
  %eq.i64312 = zext i1 %eq311 to i64
  %cond313 = trunc i64 %eq.i64312 to i1
  br i1 %cond313, label %then314, label %else315

then314:                                          ; preds = %merge309
  ret i64 -2983346525034927856

else315:                                          ; preds = %merge309
  br label %merge316

merge316:                                         ; preds = %else315
  %i317 = load i64, ptr %i, align 4
  %eq318 = icmp eq i64 %i317, 46
  %eq.i64319 = zext i1 %eq318 to i64
  %cond320 = trunc i64 %eq.i64319 to i1
  br i1 %cond320, label %then321, label %else322

then321:                                          ; preds = %merge316
  ret i64 -860691631967231958

else322:                                          ; preds = %merge316
  br label %merge323

merge323:                                         ; preds = %else322
  %i324 = load i64, ptr %i, align 4
  %eq325 = icmp eq i64 %i324, 47
  %eq.i64326 = zext i1 %eq325 to i64
  %cond327 = trunc i64 %eq.i64326 to i1
  br i1 %cond327, label %then328, label %else329

then328:                                          ; preds = %merge323
  ret i64 1182934255886127544

else329:                                          ; preds = %merge323
  br label %merge330

merge330:                                         ; preds = %else329
  %i331 = load i64, ptr %i, align 4
  %eq332 = icmp eq i64 %i331, 48
  %eq.i64333 = zext i1 %eq332 to i64
  %cond334 = trunc i64 %eq.i64333 to i1
  br i1 %cond334, label %then335, label %else336

then335:                                          ; preds = %merge330
  ret i64 1847814050463011016

else336:                                          ; preds = %merge330
  br label %merge337

merge337:                                         ; preds = %else336
  %i338 = load i64, ptr %i, align 4
  %eq339 = icmp eq i64 %i338, 49
  %eq.i64340 = zext i1 %eq339 to i64
  %cond341 = trunc i64 %eq.i64340 to i1
  br i1 %cond341, label %then342, label %else343

then342:                                          ; preds = %merge337
  ret i64 2177327727835720531

else343:                                          ; preds = %merge337
  br label %merge344

merge344:                                         ; preds = %else343
  %i345 = load i64, ptr %i, align 4
  %eq346 = icmp eq i64 %i345, 50
  %eq.i64347 = zext i1 %eq346 to i64
  %cond348 = trunc i64 %eq.i64347 to i1
  br i1 %cond348, label %then349, label %else350

then349:                                          ; preds = %merge344
  ret i64 2830643537854262169

else350:                                          ; preds = %merge344
  br label %merge351

merge351:                                         ; preds = %else350
  %i352 = load i64, ptr %i, align 4
  %eq353 = icmp eq i64 %i352, 51
  %eq.i64354 = zext i1 %eq353 to i64
  %cond355 = trunc i64 %eq.i64354 to i1
  br i1 %cond355, label %then356, label %else357

then356:                                          ; preds = %merge351
  ret i64 3796741975233480872

else357:                                          ; preds = %merge351
  br label %merge358

merge358:                                         ; preds = %else357
  %i359 = load i64, ptr %i, align 4
  %eq360 = icmp eq i64 %i359, 52
  %eq.i64361 = zext i1 %eq360 to i64
  %cond362 = trunc i64 %eq.i64361 to i1
  br i1 %cond362, label %then363, label %else364

then363:                                          ; preds = %merge358
  ret i64 4115178125766777443

else364:                                          ; preds = %merge358
  br label %merge365

merge365:                                         ; preds = %else364
  %i366 = load i64, ptr %i, align 4
  %eq367 = icmp eq i64 %i366, 53
  %eq.i64368 = zext i1 %eq367 to i64
  %cond369 = trunc i64 %eq.i64368 to i1
  br i1 %cond369, label %then370, label %else371

then370:                                          ; preds = %merge365
  ret i64 5681478168544905931

else371:                                          ; preds = %merge365
  br label %merge372

merge372:                                         ; preds = %else371
  %i373 = load i64, ptr %i, align 4
  %eq374 = icmp eq i64 %i373, 54
  %eq.i64375 = zext i1 %eq374 to i64
  %cond376 = trunc i64 %eq.i64375 to i1
  br i1 %cond376, label %then377, label %else378

then377:                                          ; preds = %merge372
  ret i64 6601373596472566643

else378:                                          ; preds = %merge372
  br label %merge379

merge379:                                         ; preds = %else378
  %i380 = load i64, ptr %i, align 4
  %eq381 = icmp eq i64 %i380, 55
  %eq.i64382 = zext i1 %eq381 to i64
  %cond383 = trunc i64 %eq.i64382 to i1
  br i1 %cond383, label %then384, label %else385

then384:                                          ; preds = %merge379
  ret i64 7507060721942968483

else385:                                          ; preds = %merge379
  br label %merge386

merge386:                                         ; preds = %else385
  %i387 = load i64, ptr %i, align 4
  %eq388 = icmp eq i64 %i387, 56
  %eq.i64389 = zext i1 %eq388 to i64
  %cond390 = trunc i64 %eq.i64389 to i1
  br i1 %cond390, label %then391, label %else392

then391:                                          ; preds = %merge386
  ret i64 8399075790359081724

else392:                                          ; preds = %merge386
  br label %merge393

merge393:                                         ; preds = %else392
  %i394 = load i64, ptr %i, align 4
  %eq395 = icmp eq i64 %i394, 57
  %eq.i64396 = zext i1 %eq395 to i64
  %cond397 = trunc i64 %eq.i64396 to i1
  br i1 %cond397, label %then398, label %else399

then398:                                          ; preds = %merge393
  ret i64 8693463985226723168

else399:                                          ; preds = %merge393
  br label %merge400

merge400:                                         ; preds = %else399
  %i401 = load i64, ptr %i, align 4
  %eq402 = icmp eq i64 %i401, 58
  %eq.i64403 = zext i1 %eq402 to i64
  %cond404 = trunc i64 %eq.i64403 to i1
  br i1 %cond404, label %then405, label %else406

then405:                                          ; preds = %merge400
  ret i64 -8878714635349349518

else406:                                          ; preds = %merge400
  br label %merge407

merge407:                                         ; preds = %else406
  %i408 = load i64, ptr %i, align 4
  %eq409 = icmp eq i64 %i408, 59
  %eq.i64410 = zext i1 %eq409 to i64
  %cond411 = trunc i64 %eq.i64410 to i1
  br i1 %cond411, label %then412, label %else413

then412:                                          ; preds = %merge407
  ret i64 -8302665154208450068

else413:                                          ; preds = %merge407
  br label %merge414

merge414:                                         ; preds = %else413
  %i415 = load i64, ptr %i, align 4
  %eq416 = icmp eq i64 %i415, 60
  %eq.i64417 = zext i1 %eq416 to i64
  %cond418 = trunc i64 %eq.i64417 to i1
  br i1 %cond418, label %then419, label %else420

then419:                                          ; preds = %merge414
  ret i64 -8016688836872298968

else420:                                          ; preds = %merge414
  br label %merge421

merge421:                                         ; preds = %else420
  %i422 = load i64, ptr %i, align 4
  %eq423 = icmp eq i64 %i422, 61
  %eq.i64424 = zext i1 %eq423 to i64
  %cond425 = trunc i64 %eq.i64424 to i1
  br i1 %cond425, label %then426, label %else427

then426:                                          ; preds = %merge421
  ret i64 -6606660893046293015

else427:                                          ; preds = %merge421
  br label %merge428

merge428:                                         ; preds = %else427
  %i429 = load i64, ptr %i, align 4
  %eq430 = icmp eq i64 %i429, 62
  %eq.i64431 = zext i1 %eq430 to i64
  %cond432 = trunc i64 %eq.i64431 to i1
  br i1 %cond432, label %then433, label %else434

then433:                                          ; preds = %merge428
  ret i64 -4685533653050689259

else434:                                          ; preds = %merge428
  br label %merge435

merge435:                                         ; preds = %else434
  %i436 = load i64, ptr %i, align 4
  %eq437 = icmp eq i64 %i436, 63
  %eq.i64438 = zext i1 %eq437 to i64
  %cond439 = trunc i64 %eq.i64438 to i1
  br i1 %cond439, label %then440, label %else441

then440:                                          ; preds = %merge435
  ret i64 -4147400797238176981

else441:                                          ; preds = %merge435
  br label %merge442

merge442:                                         ; preds = %else441
  %i443 = load i64, ptr %i, align 4
  %eq444 = icmp eq i64 %i443, 64
  %eq.i64445 = zext i1 %eq444 to i64
  %cond446 = trunc i64 %eq.i64445 to i1
  br i1 %cond446, label %then447, label %else448

then447:                                          ; preds = %merge442
  ret i64 -3880063495543823972

else448:                                          ; preds = %merge442
  br label %merge449

merge449:                                         ; preds = %else448
  %i450 = load i64, ptr %i, align 4
  %eq451 = icmp eq i64 %i450, 65
  %eq.i64452 = zext i1 %eq451 to i64
  %cond453 = trunc i64 %eq.i64452 to i1
  br i1 %cond453, label %then454, label %else455

then454:                                          ; preds = %merge449
  ret i64 -3348786107499101689

else455:                                          ; preds = %merge449
  br label %merge456

merge456:                                         ; preds = %else455
  %i457 = load i64, ptr %i, align 4
  %eq458 = icmp eq i64 %i457, 66
  %eq.i64459 = zext i1 %eq458 to i64
  %cond460 = trunc i64 %eq.i64459 to i1
  br i1 %cond460, label %then461, label %else462

then461:                                          ; preds = %merge456
  ret i64 -1523767162380948706

else462:                                          ; preds = %merge456
  br label %merge463

merge463:                                         ; preds = %else462
  %i464 = load i64, ptr %i, align 4
  %eq465 = icmp eq i64 %i464, 67
  %eq.i64466 = zext i1 %eq465 to i64
  %cond467 = trunc i64 %eq.i64466 to i1
  br i1 %cond467, label %then468, label %else469

then468:                                          ; preds = %merge463
  ret i64 -757361751448694408

else469:                                          ; preds = %merge463
  br label %merge470

merge470:                                         ; preds = %else469
  %i471 = load i64, ptr %i, align 4
  %eq472 = icmp eq i64 %i471, 68
  %eq.i64473 = zext i1 %eq472 to i64
  %cond474 = trunc i64 %eq.i64473 to i1
  br i1 %cond474, label %then475, label %else476

then475:                                          ; preds = %merge470
  ret i64 500013540394364858

else476:                                          ; preds = %merge470
  br label %merge477

merge477:                                         ; preds = %else476
  %i478 = load i64, ptr %i, align 4
  %eq479 = icmp eq i64 %i478, 69
  %eq.i64480 = zext i1 %eq479 to i64
  %cond481 = trunc i64 %eq.i64480 to i1
  br i1 %cond481, label %then482, label %else483

then482:                                          ; preds = %merge477
  ret i64 748580250866718886

else483:                                          ; preds = %merge477
  br label %merge484

merge484:                                         ; preds = %else483
  %i485 = load i64, ptr %i, align 4
  %eq486 = icmp eq i64 %i485, 70
  %eq.i64487 = zext i1 %eq486 to i64
  %cond488 = trunc i64 %eq.i64487 to i1
  br i1 %cond488, label %then489, label %else490

then489:                                          ; preds = %merge484
  ret i64 1242879168328830382

else490:                                          ; preds = %merge484
  br label %merge491

merge491:                                         ; preds = %else490
  %i492 = load i64, ptr %i, align 4
  %eq493 = icmp eq i64 %i492, 71
  %eq.i64494 = zext i1 %eq493 to i64
  %cond495 = trunc i64 %eq.i64494 to i1
  br i1 %cond495, label %then496, label %else497

then496:                                          ; preds = %merge491
  ret i64 1977374033974150939

else497:                                          ; preds = %merge491
  br label %merge498

merge498:                                         ; preds = %else497
  %i499 = load i64, ptr %i, align 4
  %eq500 = icmp eq i64 %i499, 72
  %eq.i64501 = zext i1 %eq500 to i64
  %cond502 = trunc i64 %eq.i64501 to i1
  br i1 %cond502, label %then503, label %else504

then503:                                          ; preds = %merge498
  ret i64 2944078676154940804

else504:                                          ; preds = %merge498
  br label %merge505

merge505:                                         ; preds = %else504
  %i506 = load i64, ptr %i, align 4
  %eq507 = icmp eq i64 %i506, 73
  %eq.i64508 = zext i1 %eq507 to i64
  %cond509 = trunc i64 %eq.i64508 to i1
  br i1 %cond509, label %then510, label %else511

then510:                                          ; preds = %merge505
  ret i64 3659926193048069267

else511:                                          ; preds = %merge505
  br label %merge512

merge512:                                         ; preds = %else511
  %i513 = load i64, ptr %i, align 4
  %eq514 = icmp eq i64 %i513, 74
  %eq.i64515 = zext i1 %eq514 to i64
  %cond516 = trunc i64 %eq.i64515 to i1
  br i1 %cond516, label %then517, label %else518

then517:                                          ; preds = %merge512
  ret i64 4368137639120453308

else518:                                          ; preds = %merge512
  br label %merge519

merge519:                                         ; preds = %else518
  %i520 = load i64, ptr %i, align 4
  %eq521 = icmp eq i64 %i520, 75
  %eq.i64522 = zext i1 %eq521 to i64
  %cond523 = trunc i64 %eq.i64522 to i1
  br i1 %cond523, label %then524, label %else525

then524:                                          ; preds = %merge519
  ret i64 4836135668995329356

else525:                                          ; preds = %merge519
  br label %merge526

merge526:                                         ; preds = %else525
  %i527 = load i64, ptr %i, align 4
  %eq528 = icmp eq i64 %i527, 76
  %eq.i64529 = zext i1 %eq528 to i64
  %cond530 = trunc i64 %eq.i64529 to i1
  br i1 %cond530, label %then531, label %else532

then531:                                          ; preds = %merge526
  ret i64 5532061633213252278

else532:                                          ; preds = %merge526
  br label %merge533

merge533:                                         ; preds = %else532
  %i534 = load i64, ptr %i, align 4
  %eq535 = icmp eq i64 %i534, 77
  %eq.i64536 = zext i1 %eq535 to i64
  %cond537 = trunc i64 %eq.i64536 to i1
  br i1 %cond537, label %then538, label %else539

then538:                                          ; preds = %merge533
  ret i64 6448918945643986474

else539:                                          ; preds = %merge533
  br label %merge540

merge540:                                         ; preds = %else539
  %i541 = load i64, ptr %i, align 4
  %eq542 = icmp eq i64 %i541, 78
  %eq.i64543 = zext i1 %eq542 to i64
  %cond544 = trunc i64 %eq.i64543 to i1
  br i1 %cond544, label %then545, label %else546

then545:                                          ; preds = %merge540
  ret i64 6902733635092675308

else546:                                          ; preds = %merge540
  br label %merge547

merge547:                                         ; preds = %else546
  %i548 = load i64, ptr %i, align 4
  %eq549 = icmp eq i64 %i548, 79
  %eq.i64550 = zext i1 %eq549 to i64
  %cond551 = trunc i64 %eq.i64550 to i1
  br i1 %cond551, label %then552, label %else553

then552:                                          ; preds = %merge547
  ret i64 7801388544844847127

else553:                                          ; preds = %merge547
  br label %merge554

merge554:                                         ; preds = %else553
  ret i64 0
}

define internal i64 @_sha512_w_get(i64 %0, i64 %1) {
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

define internal i64 @_sha512_w_set(i64 %0, i64 %1, i64 %2) {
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

define internal i64 @_sha512_block(i64 %0, i64 %1, i64 %2) {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 4
  %block_buf = alloca i64, align 8
  store i64 %1, ptr %block_buf, align 4
  %block_start = alloca i64, align 8
  store i64 %2, ptr %block_start, align 4
  %call = call i64 @calloc(i64 80, i64 8)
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
  %mul = mul i64 %t3, 8
  %add = add i64 %block_start2, %mul
  %block_buf4 = load i64, ptr %block_buf, align 4
  %call5 = call i64 @_sha512_w_get(i64 %block_buf4, i64 %add)
  %block_buf6 = load i64, ptr %block_buf, align 4
  %add7 = add i64 %add, 1
  %call8 = call i64 @_sha512_w_get(i64 %block_buf6, i64 %add7)
  %block_buf9 = load i64, ptr %block_buf, align 4
  %add10 = add i64 %add, 2
  %call11 = call i64 @_sha512_w_get(i64 %block_buf9, i64 %add10)
  %block_buf12 = load i64, ptr %block_buf, align 4
  %add13 = add i64 %add, 3
  %call14 = call i64 @_sha512_w_get(i64 %block_buf12, i64 %add13)
  %block_buf15 = load i64, ptr %block_buf, align 4
  %add16 = add i64 %add, 4
  %call17 = call i64 @_sha512_w_get(i64 %block_buf15, i64 %add16)
  %block_buf18 = load i64, ptr %block_buf, align 4
  %add19 = add i64 %add, 5
  %call20 = call i64 @_sha512_w_get(i64 %block_buf18, i64 %add19)
  %block_buf21 = load i64, ptr %block_buf, align 4
  %add22 = add i64 %add, 6
  %call23 = call i64 @_sha512_w_get(i64 %block_buf21, i64 %add22)
  %block_buf24 = load i64, ptr %block_buf, align 4
  %add25 = add i64 %add, 7
  %call26 = call i64 @_sha512_w_get(i64 %block_buf24, i64 %add25)
  %and = and i64 %call5, 255
  %shl = shl i64 %and, 56
  %and27 = and i64 %call8, 255
  %shl28 = shl i64 %and27, 48
  %or = or i64 %shl, %shl28
  %and29 = and i64 %call11, 255
  %shl30 = shl i64 %and29, 40
  %or31 = or i64 %or, %shl30
  %and32 = and i64 %call14, 255
  %shl33 = shl i64 %and32, 32
  %or34 = or i64 %or31, %shl33
  %and35 = and i64 %call17, 255
  %shl36 = shl i64 %and35, 24
  %or37 = or i64 %or34, %shl36
  %and38 = and i64 %call20, 255
  %shl39 = shl i64 %and38, 16
  %or40 = or i64 %or37, %shl39
  %and41 = and i64 %call23, 255
  %shl42 = shl i64 %and41, 8
  %or43 = or i64 %or40, %shl42
  %and44 = and i64 %call26, 255
  %or45 = or i64 %or43, %and44
  %t46 = load i64, ptr %t, align 4
  %call47 = call i64 @_sha512_w_set(i64 %call, i64 %t46, i64 %or45)
  %t48 = load i64, ptr %t, align 4
  %add49 = add i64 %t48, 1
  store i64 %add49, ptr %t, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  br label %while.cond50

while.cond50:                                     ; preds = %while.body51, %while.end
  %t53 = load i64, ptr %t, align 4
  %lt54 = icmp slt i64 %t53, 80
  %lt.i6455 = zext i1 %lt54 to i64
  %cond56 = trunc i64 %lt.i6455 to i1
  br i1 %cond56, label %while.body51, label %while.end52

while.body51:                                     ; preds = %while.cond50
  %t57 = load i64, ptr %t, align 4
  %sub = sub i64 %t57, 15
  %call58 = call i64 @_sha512_w_get(i64 %call, i64 %sub)
  %call59 = call i64 @_sha512_small_sigma0(i64 %call58)
  %t60 = load i64, ptr %t, align 4
  %sub61 = sub i64 %t60, 2
  %call62 = call i64 @_sha512_w_get(i64 %call, i64 %sub61)
  %call63 = call i64 @_sha512_small_sigma1(i64 %call62)
  %t64 = load i64, ptr %t, align 4
  %sub65 = sub i64 %t64, 16
  %call66 = call i64 @_sha512_w_get(i64 %call, i64 %sub65)
  %add67 = add i64 %call66, %call59
  %t68 = load i64, ptr %t, align 4
  %sub69 = sub i64 %t68, 7
  %call70 = call i64 @_sha512_w_get(i64 %call, i64 %sub69)
  %add71 = add i64 %add67, %call70
  %add72 = add i64 %add71, %call63
  %t73 = load i64, ptr %t, align 4
  %call74 = call i64 @_sha512_w_set(i64 %call, i64 %t73, i64 %add72)
  %t75 = load i64, ptr %t, align 4
  %add76 = add i64 %t75, 1
  store i64 %add76, ptr %t, align 4
  br label %while.cond50

while.end52:                                      ; preds = %while.cond50
  %a = alloca i64, align 8
  %state77 = load i64, ptr %state, align 4
  %call78 = call i64 @_sha512_w_get(i64 %state77, i64 0)
  store i64 %call78, ptr %a, align 4
  %b = alloca i64, align 8
  %state79 = load i64, ptr %state, align 4
  %call80 = call i64 @_sha512_w_get(i64 %state79, i64 1)
  store i64 %call80, ptr %b, align 4
  %c = alloca i64, align 8
  %state81 = load i64, ptr %state, align 4
  %call82 = call i64 @_sha512_w_get(i64 %state81, i64 2)
  store i64 %call82, ptr %c, align 4
  %d = alloca i64, align 8
  %state83 = load i64, ptr %state, align 4
  %call84 = call i64 @_sha512_w_get(i64 %state83, i64 3)
  store i64 %call84, ptr %d, align 4
  %e = alloca i64, align 8
  %state85 = load i64, ptr %state, align 4
  %call86 = call i64 @_sha512_w_get(i64 %state85, i64 4)
  store i64 %call86, ptr %e, align 4
  %f = alloca i64, align 8
  %state87 = load i64, ptr %state, align 4
  %call88 = call i64 @_sha512_w_get(i64 %state87, i64 5)
  store i64 %call88, ptr %f, align 4
  %g = alloca i64, align 8
  %state89 = load i64, ptr %state, align 4
  %call90 = call i64 @_sha512_w_get(i64 %state89, i64 6)
  store i64 %call90, ptr %g, align 4
  %h = alloca i64, align 8
  %state91 = load i64, ptr %state, align 4
  %call92 = call i64 @_sha512_w_get(i64 %state91, i64 7)
  store i64 %call92, ptr %h, align 4
  %r = alloca i64, align 8
  store i64 0, ptr %r, align 4
  br label %while.cond93

while.cond93:                                     ; preds = %while.body94, %while.end52
  %r96 = load i64, ptr %r, align 4
  %lt97 = icmp slt i64 %r96, 80
  %lt.i6498 = zext i1 %lt97 to i64
  %cond99 = trunc i64 %lt.i6498 to i1
  br i1 %cond99, label %while.body94, label %while.end95

while.body94:                                     ; preds = %while.cond93
  %h100 = load i64, ptr %h, align 4
  %e101 = load i64, ptr %e, align 4
  %call102 = call i64 @_sha512_big_sigma1(i64 %e101)
  %add103 = add i64 %h100, %call102
  %e104 = load i64, ptr %e, align 4
  %f105 = load i64, ptr %f, align 4
  %g106 = load i64, ptr %g, align 4
  %call107 = call i64 @_sha512_ch(i64 %e104, i64 %f105, i64 %g106)
  %add108 = add i64 %add103, %call107
  %r109 = load i64, ptr %r, align 4
  %call110 = call i64 @_sha512_k(i64 %r109)
  %add111 = add i64 %add108, %call110
  %r112 = load i64, ptr %r, align 4
  %call113 = call i64 @_sha512_w_get(i64 %call, i64 %r112)
  %add114 = add i64 %add111, %call113
  %a115 = load i64, ptr %a, align 4
  %call116 = call i64 @_sha512_big_sigma0(i64 %a115)
  %a117 = load i64, ptr %a, align 4
  %b118 = load i64, ptr %b, align 4
  %c119 = load i64, ptr %c, align 4
  %call120 = call i64 @_sha512_maj(i64 %a117, i64 %b118, i64 %c119)
  %add121 = add i64 %call116, %call120
  %g122 = load i64, ptr %g, align 4
  store i64 %g122, ptr %h, align 4
  %f123 = load i64, ptr %f, align 4
  store i64 %f123, ptr %g, align 4
  %e124 = load i64, ptr %e, align 4
  store i64 %e124, ptr %f, align 4
  %d125 = load i64, ptr %d, align 4
  %add126 = add i64 %d125, %add114
  store i64 %add126, ptr %e, align 4
  %c127 = load i64, ptr %c, align 4
  store i64 %c127, ptr %d, align 4
  %b128 = load i64, ptr %b, align 4
  store i64 %b128, ptr %c, align 4
  %a129 = load i64, ptr %a, align 4
  store i64 %a129, ptr %b, align 4
  %add130 = add i64 %add114, %add121
  store i64 %add130, ptr %a, align 4
  %r131 = load i64, ptr %r, align 4
  %add132 = add i64 %r131, 1
  store i64 %add132, ptr %r, align 4
  br label %while.cond93

while.end95:                                      ; preds = %while.cond93
  %state133 = load i64, ptr %state, align 4
  %state134 = load i64, ptr %state, align 4
  %call135 = call i64 @_sha512_w_get(i64 %state134, i64 0)
  %a136 = load i64, ptr %a, align 4
  %add137 = add i64 %call135, %a136
  %call138 = call i64 @_sha512_w_set(i64 %state133, i64 0, i64 %add137)
  %state139 = load i64, ptr %state, align 4
  %state140 = load i64, ptr %state, align 4
  %call141 = call i64 @_sha512_w_get(i64 %state140, i64 1)
  %b142 = load i64, ptr %b, align 4
  %add143 = add i64 %call141, %b142
  %call144 = call i64 @_sha512_w_set(i64 %state139, i64 1, i64 %add143)
  %state145 = load i64, ptr %state, align 4
  %state146 = load i64, ptr %state, align 4
  %call147 = call i64 @_sha512_w_get(i64 %state146, i64 2)
  %c148 = load i64, ptr %c, align 4
  %add149 = add i64 %call147, %c148
  %call150 = call i64 @_sha512_w_set(i64 %state145, i64 2, i64 %add149)
  %state151 = load i64, ptr %state, align 4
  %state152 = load i64, ptr %state, align 4
  %call153 = call i64 @_sha512_w_get(i64 %state152, i64 3)
  %d154 = load i64, ptr %d, align 4
  %add155 = add i64 %call153, %d154
  %call156 = call i64 @_sha512_w_set(i64 %state151, i64 3, i64 %add155)
  %state157 = load i64, ptr %state, align 4
  %state158 = load i64, ptr %state, align 4
  %call159 = call i64 @_sha512_w_get(i64 %state158, i64 4)
  %e160 = load i64, ptr %e, align 4
  %add161 = add i64 %call159, %e160
  %call162 = call i64 @_sha512_w_set(i64 %state157, i64 4, i64 %add161)
  %state163 = load i64, ptr %state, align 4
  %state164 = load i64, ptr %state, align 4
  %call165 = call i64 @_sha512_w_get(i64 %state164, i64 5)
  %f166 = load i64, ptr %f, align 4
  %add167 = add i64 %call165, %f166
  %call168 = call i64 @_sha512_w_set(i64 %state163, i64 5, i64 %add167)
  %state169 = load i64, ptr %state, align 4
  %state170 = load i64, ptr %state, align 4
  %call171 = call i64 @_sha512_w_get(i64 %state170, i64 6)
  %g172 = load i64, ptr %g, align 4
  %add173 = add i64 %call171, %g172
  %call174 = call i64 @_sha512_w_set(i64 %state169, i64 6, i64 %add173)
  %state175 = load i64, ptr %state, align 4
  %state176 = load i64, ptr %state, align 4
  %call177 = call i64 @_sha512_w_get(i64 %state176, i64 7)
  %h178 = load i64, ptr %h, align 4
  %add179 = add i64 %call177, %h178
  %call180 = call i64 @_sha512_w_set(i64 %state175, i64 7, i64 %add179)
  %call181 = call i64 @free(i64 %call)
  ret i64 0
}

define internal i64 @_sha512_hex_nibble(i64 %0) {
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

define internal i64 @_sha512_hex_byte(i64 %0) {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 4
  %val1 = load i64, ptr %val, align 4
  %call = call i64 @__vela_crypto_lshr(i64 %val1, i64 4)
  %and = and i64 %call, 15
  %val2 = load i64, ptr %val, align 4
  %and3 = and i64 %val2, 15
  %call4 = call i64 @_sha512_hex_nibble(i64 %and)
  %call5 = call i64 @_sha512_hex_nibble(i64 %and3)
  ret i64 0
}

define internal i64 @_sha512_to_hex(i64 %0) {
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
  %call = call i64 @_sha512_w_get(i64 %state2, i64 %i3)
  %call4 = call i64 @__vela_crypto_lshr(i64 %call, i64 56)
  %and = and i64 %call4, 255
  %call5 = call i64 @__vela_crypto_lshr(i64 %call, i64 48)
  %and6 = and i64 %call5, 255
  %call7 = call i64 @__vela_crypto_lshr(i64 %call, i64 40)
  %and8 = and i64 %call7, 255
  %call9 = call i64 @__vela_crypto_lshr(i64 %call, i64 32)
  %and10 = and i64 %call9, 255
  %call11 = call i64 @__vela_crypto_lshr(i64 %call, i64 24)
  %and12 = and i64 %call11, 255
  %call13 = call i64 @__vela_crypto_lshr(i64 %call, i64 16)
  %and14 = and i64 %call13, 255
  %call15 = call i64 @__vela_crypto_lshr(i64 %call, i64 8)
  %and16 = and i64 %call15, 255
  %and17 = and i64 %call, 255
  %call18 = call i64 @_sha512_hex_byte(i64 %and)
  %call19 = call i64 @_sha512_hex_byte(i64 %and6)
  %call20 = call i64 @_sha512_hex_byte(i64 %and8)
  %call21 = call i64 @_sha512_hex_byte(i64 %and10)
  %call22 = call i64 @_sha512_hex_byte(i64 %and12)
  %call23 = call i64 @_sha512_hex_byte(i64 %and14)
  %call24 = call i64 @_sha512_hex_byte(i64 %and16)
  %call25 = call i64 @_sha512_hex_byte(i64 %and17)
  store i64 0, ptr %result, align 4
  %i26 = load i64, ptr %i, align 4
  %add = add i64 %i26, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %result27 = load i64, ptr %result, align 4
  ret i64 %result27
}

define i64 @crypto_sha512_buf(i64 %0, i64 %1, i64 %2) {
entry:
  %buf = alloca i64, align 8
  store i64 %0, ptr %buf, align 4
  %len = alloca i64, align 8
  store i64 %1, ptr %len, align 4
  %state = alloca i64, align 8
  store i64 %2, ptr %state, align 4
  %state1 = load i64, ptr %state, align 4
  %call = call i64 @_sha512_w_set(i64 %state1, i64 0, i64 7640891576956012808)
  %state2 = load i64, ptr %state, align 4
  %call3 = call i64 @_sha512_w_set(i64 %state2, i64 1, i64 -4942790177534073029)
  %state4 = load i64, ptr %state, align 4
  %call5 = call i64 @_sha512_w_set(i64 %state4, i64 2, i64 4354685564936845355)
  %state6 = load i64, ptr %state, align 4
  %call7 = call i64 @_sha512_w_set(i64 %state6, i64 3, i64 -6534734903238641935)
  %state8 = load i64, ptr %state, align 4
  %call9 = call i64 @_sha512_w_set(i64 %state8, i64 4, i64 5840696475078001361)
  %state10 = load i64, ptr %state, align 4
  %call11 = call i64 @_sha512_w_set(i64 %state10, i64 5, i64 -7276294671716946913)
  %state12 = load i64, ptr %state, align 4
  %call13 = call i64 @_sha512_w_set(i64 %state12, i64 6, i64 2270897969802886507)
  %state14 = load i64, ptr %state, align 4
  %call15 = call i64 @_sha512_w_set(i64 %state14, i64 7, i64 6620516959819538809)
  %padded_len = alloca i64, align 8
  %len16 = load i64, ptr %len, align 4
  %add = add i64 %len16, 1
  %add17 = add i64 %add, 16
  store i64 %add17, ptr %padded_len, align 4
  %padded_len18 = load i64, ptr %padded_len, align 4
  %padded_len19 = load i64, ptr %padded_len, align 4
  %div = sdiv i64 %padded_len19, 128
  %mul = mul i64 %div, 128
  %sub = sub i64 %padded_len18, %mul
  %ne = icmp ne i64 %sub, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %padded_len20 = load i64, ptr %padded_len, align 4
  %sub21 = sub i64 128, %sub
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
  %call31 = call i64 @_sha512_w_get(i64 %buf29, i64 %i30)
  %call32 = call i64 @_sha512_w_set(i64 %call24, i64 %i28, i64 %call31)
  %i33 = load i64, ptr %i, align 4
  %add34 = add i64 %i33, 1
  store i64 %add34, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %len35 = load i64, ptr %len, align 4
  %call36 = call i64 @_sha512_w_set(i64 %call24, i64 %len35, i64 128)
  %len37 = load i64, ptr %len, align 4
  %mul38 = mul i64 %len37, 8
  %padded_len39 = load i64, ptr %padded_len, align 4
  %sub40 = sub i64 %padded_len39, 8
  %call41 = call i64 @__vela_crypto_lshr(i64 %mul38, i64 56)
  %and = and i64 %call41, 255
  %call42 = call i64 @_sha512_w_set(i64 %call24, i64 %sub40, i64 %and)
  %padded_len43 = load i64, ptr %padded_len, align 4
  %sub44 = sub i64 %padded_len43, 7
  %call45 = call i64 @__vela_crypto_lshr(i64 %mul38, i64 48)
  %and46 = and i64 %call45, 255
  %call47 = call i64 @_sha512_w_set(i64 %call24, i64 %sub44, i64 %and46)
  %padded_len48 = load i64, ptr %padded_len, align 4
  %sub49 = sub i64 %padded_len48, 6
  %call50 = call i64 @__vela_crypto_lshr(i64 %mul38, i64 40)
  %and51 = and i64 %call50, 255
  %call52 = call i64 @_sha512_w_set(i64 %call24, i64 %sub49, i64 %and51)
  %padded_len53 = load i64, ptr %padded_len, align 4
  %sub54 = sub i64 %padded_len53, 5
  %call55 = call i64 @__vela_crypto_lshr(i64 %mul38, i64 32)
  %and56 = and i64 %call55, 255
  %call57 = call i64 @_sha512_w_set(i64 %call24, i64 %sub54, i64 %and56)
  %padded_len58 = load i64, ptr %padded_len, align 4
  %sub59 = sub i64 %padded_len58, 4
  %call60 = call i64 @__vela_crypto_lshr(i64 %mul38, i64 24)
  %and61 = and i64 %call60, 255
  %call62 = call i64 @_sha512_w_set(i64 %call24, i64 %sub59, i64 %and61)
  %padded_len63 = load i64, ptr %padded_len, align 4
  %sub64 = sub i64 %padded_len63, 3
  %call65 = call i64 @__vela_crypto_lshr(i64 %mul38, i64 16)
  %and66 = and i64 %call65, 255
  %call67 = call i64 @_sha512_w_set(i64 %call24, i64 %sub64, i64 %and66)
  %padded_len68 = load i64, ptr %padded_len, align 4
  %sub69 = sub i64 %padded_len68, 2
  %call70 = call i64 @__vela_crypto_lshr(i64 %mul38, i64 8)
  %and71 = and i64 %call70, 255
  %call72 = call i64 @_sha512_w_set(i64 %call24, i64 %sub69, i64 %and71)
  %padded_len73 = load i64, ptr %padded_len, align 4
  %sub74 = sub i64 %padded_len73, 1
  %and75 = and i64 %mul38, 255
  %call76 = call i64 @_sha512_w_set(i64 %call24, i64 %sub74, i64 %and75)
  %block = alloca i64, align 8
  store i64 0, ptr %block, align 4
  br label %while.cond77

while.cond77:                                     ; preds = %while.body78, %while.end
  %block80 = load i64, ptr %block, align 4
  %padded_len81 = load i64, ptr %padded_len, align 4
  %lt82 = icmp slt i64 %block80, %padded_len81
  %lt.i6483 = zext i1 %lt82 to i64
  %cond84 = trunc i64 %lt.i6483 to i1
  br i1 %cond84, label %while.body78, label %while.end79

while.body78:                                     ; preds = %while.cond77
  %state85 = load i64, ptr %state, align 4
  %block86 = load i64, ptr %block, align 4
  %call87 = call i64 @_sha512_block(i64 %state85, i64 %call24, i64 %block86)
  %block88 = load i64, ptr %block, align 4
  %add89 = add i64 %block88, 128
  store i64 %add89, ptr %block, align 4
  br label %while.cond77

while.end79:                                      ; preds = %while.cond77
  %call90 = call i64 @free(i64 %call24)
  ret i64 0
}

define i64 @crypto_sha512_state_to_hex(i64 %0) {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 4
  %state1 = load i64, ptr %state, align 4
  %call = call i64 @_sha512_to_hex(i64 %state1)
  ret i64 %call
}

define i64 @crypto_sha512(i64 %0) {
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
  %call7 = call i64 @_sha512_w_set(i64 %call2, i64 %i4, i64 %chr)
  %i8 = load i64, ptr %i, align 4
  %add = add i64 %i8, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %call9 = call i64 @calloc(i64 8, i64 8)
  %call10 = call i64 @crypto_sha512_buf(i64 %call2, i64 %call, i64 %call9)
  %call11 = call i64 @crypto_sha512_state_to_hex(i64 %call9)
  %call12 = call i64 @free(i64 %call2)
  %call13 = call i64 @free(i64 %call9)
  ret i64 %call11
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)
