; ModuleID = 'bootstrap/stage2/src/stdlib/string_encoding.vl'
source_filename = "bootstrap/stage2/src/stdlib/string_encoding.vl"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @__vela_string_concat(i64, i64)

declare i64 @byte_at(i64, i64)

declare i64 @__vela_string_from_ptr_len(i64, i64)

declare i64 @__vela_raw_cstr(i64)

declare i64 @__vela_string_data_ptr(i64)

define i64 @utf8_validate(i64 %0) {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 4
  %s1 = load i64, ptr %s, align 4
  %call = call i64 @len(i64 %s1)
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
  %s3 = load i64, ptr %s, align 4
  %i4 = load i64, ptr %i, align 4
  %call5 = call i64 @byte_at(i64 %s3, i64 %i4)
  %lt6 = icmp slt i64 %call5, 128
  %lt.i647 = zext i1 %lt6 to i64
  %cond8 = trunc i64 %lt.i647 to i1
  br i1 %cond8, label %then, label %else

while.end:                                        ; preds = %while.cond
  ret i64 1

then:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 4
  %add = add i64 %i9, 1
  store i64 %add, ptr %i, align 4
  br label %merge

else:                                             ; preds = %while.body
  %and = and i64 %call5, 0
  %eq = icmp eq i64 %and, 0
  %eq.i64 = zext i1 %eq to i64
  %cond10 = trunc i64 %eq.i64 to i1
  br i1 %cond10, label %then11, label %else12

merge:                                            ; preds = %merge13, %then
  %ifval173 = phi i64 [ %add, %then ], [ %ifval172, %merge13 ]
  br label %while.cond

then11:                                           ; preds = %else
  %i14 = load i64, ptr %i, align 4
  %add15 = add i64 %i14, 1
  %ge = icmp sge i64 %add15, %call
  %ge.i64 = zext i1 %ge to i64
  %cond16 = trunc i64 %ge.i64 to i1
  br i1 %cond16, label %then17, label %else18

else12:                                           ; preds = %else
  %and39 = and i64 %call5, 0
  %eq40 = icmp eq i64 %and39, 0
  %eq.i6441 = zext i1 %eq40 to i64
  %cond42 = trunc i64 %eq.i6441 to i1
  br i1 %cond42, label %then43, label %else44

merge13:                                          ; preds = %merge45, %merge36
  %ifval172 = phi i64 [ %add38, %merge36 ], [ %ifval171, %merge45 ]
  br label %merge

then17:                                           ; preds = %then11
  ret i64 0

else18:                                           ; preds = %then11
  br label %merge19

merge19:                                          ; preds = %else18
  %s20 = load i64, ptr %s, align 4
  %i21 = load i64, ptr %i, align 4
  %add22 = add i64 %i21, 1
  %call23 = call i64 @byte_at(i64 %s20, i64 %add22)
  %and24 = and i64 %call23, 0
  %ne = icmp ne i64 %and24, 80
  %ne.i64 = zext i1 %ne to i64
  %cond25 = trunc i64 %ne.i64 to i1
  br i1 %cond25, label %then26, label %else27

then26:                                           ; preds = %merge19
  ret i64 0

else27:                                           ; preds = %merge19
  br label %merge28

merge28:                                          ; preds = %else27
  %and29 = and i64 %call5, 1
  %shl = shl i64 %and29, 6
  %and30 = and i64 %call23, 3
  %or = or i64 %shl, %and30
  %lt31 = icmp slt i64 %or, 80
  %lt.i6432 = zext i1 %lt31 to i64
  %cond33 = trunc i64 %lt.i6432 to i1
  br i1 %cond33, label %then34, label %else35

then34:                                           ; preds = %merge28
  ret i64 0

else35:                                           ; preds = %merge28
  br label %merge36

merge36:                                          ; preds = %else35
  %i37 = load i64, ptr %i, align 4
  %add38 = add i64 %i37, 2
  store i64 %add38, ptr %i, align 4
  br label %merge13

then43:                                           ; preds = %else12
  %i46 = load i64, ptr %i, align 4
  %add47 = add i64 %i46, 2
  %ge48 = icmp sge i64 %add47, %call
  %ge.i6449 = zext i1 %ge48 to i64
  %cond50 = trunc i64 %ge.i6449 to i1
  br i1 %cond50, label %then51, label %else52

else44:                                           ; preds = %else12
  %and101 = and i64 %call5, 8
  %eq102 = icmp eq i64 %and101, 0
  %eq.i64103 = zext i1 %eq102 to i64
  %cond104 = trunc i64 %eq.i64103 to i1
  br i1 %cond104, label %then105, label %else106

merge45:                                          ; preds = %merge107, %merge94
  %ifval171 = phi i64 [ %add100, %merge94 ], [ %add170, %merge107 ]
  br label %merge13

then51:                                           ; preds = %then43
  ret i64 0

else52:                                           ; preds = %then43
  br label %merge53

merge53:                                          ; preds = %else52
  %s54 = load i64, ptr %s, align 4
  %i55 = load i64, ptr %i, align 4
  %add56 = add i64 %i55, 1
  %call57 = call i64 @byte_at(i64 %s54, i64 %add56)
  %s58 = load i64, ptr %s, align 4
  %i59 = load i64, ptr %i, align 4
  %add60 = add i64 %i59, 2
  %call61 = call i64 @byte_at(i64 %s58, i64 %add60)
  %and62 = and i64 %call57, 0
  %ne63 = icmp ne i64 %and62, 80
  %ne.i6464 = zext i1 %ne63 to i64
  %cond65 = trunc i64 %ne.i6464 to i1
  br i1 %cond65, label %then66, label %else67

then66:                                           ; preds = %merge53
  ret i64 0

else67:                                           ; preds = %merge53
  br label %merge68

merge68:                                          ; preds = %else67
  %and69 = and i64 %call61, 0
  %ne70 = icmp ne i64 %and69, 80
  %ne.i6471 = zext i1 %ne70 to i64
  %cond72 = trunc i64 %ne.i6471 to i1
  br i1 %cond72, label %then73, label %else74

then73:                                           ; preds = %merge68
  ret i64 0

else74:                                           ; preds = %merge68
  br label %merge75

merge75:                                          ; preds = %else74
  %and76 = and i64 %call5, 0
  %shl77 = shl i64 %and76, 12
  %and78 = and i64 %call57, 3
  %shl79 = shl i64 %and78, 6
  %or80 = or i64 %shl77, %shl79
  %and81 = and i64 %call61, 3
  %or82 = or i64 %or80, %and81
  %lt83 = icmp slt i64 %or82, 800
  %lt.i6484 = zext i1 %lt83 to i64
  %cond85 = trunc i64 %lt.i6484 to i1
  br i1 %cond85, label %then86, label %else87

then86:                                           ; preds = %merge75
  ret i64 0

else87:                                           ; preds = %merge75
  br label %merge88

merge88:                                          ; preds = %else87
  %ge89 = icmp sge i64 %or82, 800
  %ge.i6490 = zext i1 %ge89 to i64
  %cond91 = trunc i64 %ge.i6490 to i1
  br i1 %cond91, label %then92, label %else93

then92:                                           ; preds = %merge88
  %le = icmp sle i64 %or82, 0
  %le.i64 = zext i1 %le to i64
  %cond95 = trunc i64 %le.i64 to i1
  br i1 %cond95, label %then96, label %else97

else93:                                           ; preds = %merge88
  br label %merge94

merge94:                                          ; preds = %else93, %merge98
  %ifval = phi i64 [ 0, %merge98 ], [ 0, %else93 ]
  %i99 = load i64, ptr %i, align 4
  %add100 = add i64 %i99, 3
  store i64 %add100, ptr %i, align 4
  br label %merge45

then96:                                           ; preds = %then92
  ret i64 0

else97:                                           ; preds = %then92
  br label %merge98

merge98:                                          ; preds = %else97
  br label %merge94

then105:                                          ; preds = %else44
  %i108 = load i64, ptr %i, align 4
  %add109 = add i64 %i108, 3
  %ge110 = icmp sge i64 %add109, %call
  %ge.i64111 = zext i1 %ge110 to i64
  %cond112 = trunc i64 %ge.i64111 to i1
  br i1 %cond112, label %then113, label %else114

else106:                                          ; preds = %else44
  ret i64 0

merge107:                                         ; preds = %merge168
  br label %merge45

then113:                                          ; preds = %then105
  ret i64 0

else114:                                          ; preds = %then105
  br label %merge115

merge115:                                         ; preds = %else114
  %s116 = load i64, ptr %s, align 4
  %i117 = load i64, ptr %i, align 4
  %add118 = add i64 %i117, 1
  %call119 = call i64 @byte_at(i64 %s116, i64 %add118)
  %s120 = load i64, ptr %s, align 4
  %i121 = load i64, ptr %i, align 4
  %add122 = add i64 %i121, 2
  %call123 = call i64 @byte_at(i64 %s120, i64 %add122)
  %s124 = load i64, ptr %s, align 4
  %i125 = load i64, ptr %i, align 4
  %add126 = add i64 %i125, 3
  %call127 = call i64 @byte_at(i64 %s124, i64 %add126)
  %and128 = and i64 %call119, 0
  %ne129 = icmp ne i64 %and128, 80
  %ne.i64130 = zext i1 %ne129 to i64
  %cond131 = trunc i64 %ne.i64130 to i1
  br i1 %cond131, label %then132, label %else133

then132:                                          ; preds = %merge115
  ret i64 0

else133:                                          ; preds = %merge115
  br label %merge134

merge134:                                         ; preds = %else133
  %and135 = and i64 %call123, 0
  %ne136 = icmp ne i64 %and135, 80
  %ne.i64137 = zext i1 %ne136 to i64
  %cond138 = trunc i64 %ne.i64137 to i1
  br i1 %cond138, label %then139, label %else140

then139:                                          ; preds = %merge134
  ret i64 0

else140:                                          ; preds = %merge134
  br label %merge141

merge141:                                         ; preds = %else140
  %and142 = and i64 %call127, 0
  %ne143 = icmp ne i64 %and142, 80
  %ne.i64144 = zext i1 %ne143 to i64
  %cond145 = trunc i64 %ne.i64144 to i1
  br i1 %cond145, label %then146, label %else147

then146:                                          ; preds = %merge141
  ret i64 0

else147:                                          ; preds = %merge141
  br label %merge148

merge148:                                         ; preds = %else147
  %and149 = and i64 %call5, 7
  %shl150 = shl i64 %and149, 18
  %and151 = and i64 %call119, 3
  %shl152 = shl i64 %and151, 12
  %or153 = or i64 %shl150, %shl152
  %and154 = and i64 %call123, 3
  %shl155 = shl i64 %and154, 6
  %or156 = or i64 %or153, %shl155
  %and157 = and i64 %call127, 3
  %or158 = or i64 %or156, %and157
  %lt159 = icmp slt i64 %or158, 10000
  %lt.i64160 = zext i1 %lt159 to i64
  %cond161 = trunc i64 %lt.i64160 to i1
  br i1 %cond161, label %then162, label %else163

then162:                                          ; preds = %merge148
  ret i64 0

else163:                                          ; preds = %merge148
  br label %merge164

merge164:                                         ; preds = %else163
  %gt = icmp sgt i64 %or158, 10
  %gt.i64 = zext i1 %gt to i64
  %cond165 = trunc i64 %gt.i64 to i1
  br i1 %cond165, label %then166, label %else167

then166:                                          ; preds = %merge164
  ret i64 0

else167:                                          ; preds = %merge164
  br label %merge168

merge168:                                         ; preds = %else167
  %i169 = load i64, ptr %i, align 4
  %add170 = add i64 %i169, 4
  store i64 %add170, ptr %i, align 4
  br label %merge107
}

declare i64 @len(i64)

define i64 @utf8_error_position(i64 %0) {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 4
  %s1 = load i64, ptr %s, align 4
  %call = call i64 @len(i64 %s1)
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
  %s3 = load i64, ptr %s, align 4
  %i4 = load i64, ptr %i, align 4
  %call5 = call i64 @byte_at(i64 %s3, i64 %i4)
  %lt6 = icmp slt i64 %call5, 128
  %lt.i647 = zext i1 %lt6 to i64
  %cond8 = trunc i64 %lt.i647 to i1
  br i1 %cond8, label %then, label %else

while.end:                                        ; preds = %while.cond
  ret i64 -1

then:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 4
  %add = add i64 %i9, 1
  store i64 %add, ptr %i, align 4
  br label %merge

else:                                             ; preds = %while.body
  %and = and i64 %call5, 0
  %eq = icmp eq i64 %and, 0
  %eq.i64 = zext i1 %eq to i64
  %cond10 = trunc i64 %eq.i64 to i1
  br i1 %cond10, label %then11, label %else12

merge:                                            ; preds = %merge13, %then
  %ifval188 = phi i64 [ %add, %then ], [ %ifval187, %merge13 ]
  br label %while.cond

then11:                                           ; preds = %else
  %i14 = load i64, ptr %i, align 4
  %add15 = add i64 %i14, 1
  %ge = icmp sge i64 %add15, %call
  %ge.i64 = zext i1 %ge to i64
  %cond16 = trunc i64 %ge.i64 to i1
  br i1 %cond16, label %then17, label %else18

else12:                                           ; preds = %else
  %and42 = and i64 %call5, 0
  %eq43 = icmp eq i64 %and42, 0
  %eq.i6444 = zext i1 %eq43 to i64
  %cond45 = trunc i64 %eq.i6444 to i1
  br i1 %cond45, label %then46, label %else47

merge13:                                          ; preds = %merge48, %merge38
  %ifval187 = phi i64 [ %add41, %merge38 ], [ %ifval186, %merge48 ]
  br label %merge

then17:                                           ; preds = %then11
  %i20 = load i64, ptr %i, align 4
  ret i64 %i20

else18:                                           ; preds = %then11
  br label %merge19

merge19:                                          ; preds = %else18
  %s21 = load i64, ptr %s, align 4
  %i22 = load i64, ptr %i, align 4
  %add23 = add i64 %i22, 1
  %call24 = call i64 @byte_at(i64 %s21, i64 %add23)
  %and25 = and i64 %call24, 0
  %ne = icmp ne i64 %and25, 80
  %ne.i64 = zext i1 %ne to i64
  %cond26 = trunc i64 %ne.i64 to i1
  br i1 %cond26, label %then27, label %else28

then27:                                           ; preds = %merge19
  %i30 = load i64, ptr %i, align 4
  ret i64 %i30

else28:                                           ; preds = %merge19
  br label %merge29

merge29:                                          ; preds = %else28
  %and31 = and i64 %call5, 1
  %shl = shl i64 %and31, 6
  %and32 = and i64 %call24, 3
  %or = or i64 %shl, %and32
  %lt33 = icmp slt i64 %or, 80
  %lt.i6434 = zext i1 %lt33 to i64
  %cond35 = trunc i64 %lt.i6434 to i1
  br i1 %cond35, label %then36, label %else37

then36:                                           ; preds = %merge29
  %i39 = load i64, ptr %i, align 4
  ret i64 %i39

else37:                                           ; preds = %merge29
  br label %merge38

merge38:                                          ; preds = %else37
  %i40 = load i64, ptr %i, align 4
  %add41 = add i64 %i40, 2
  store i64 %add41, ptr %i, align 4
  br label %merge13

then46:                                           ; preds = %else12
  %i49 = load i64, ptr %i, align 4
  %add50 = add i64 %i49, 2
  %ge51 = icmp sge i64 %add50, %call
  %ge.i6452 = zext i1 %ge51 to i64
  %cond53 = trunc i64 %ge.i6452 to i1
  br i1 %cond53, label %then54, label %else55

else47:                                           ; preds = %else12
  %and109 = and i64 %call5, 8
  %eq110 = icmp eq i64 %and109, 0
  %eq.i64111 = zext i1 %eq110 to i64
  %cond112 = trunc i64 %eq.i64111 to i1
  br i1 %cond112, label %then113, label %else114

merge48:                                          ; preds = %merge115, %merge101
  %ifval186 = phi i64 [ %add108, %merge101 ], [ %add184, %merge115 ]
  br label %merge13

then54:                                           ; preds = %then46
  %i57 = load i64, ptr %i, align 4
  ret i64 %i57

else55:                                           ; preds = %then46
  br label %merge56

merge56:                                          ; preds = %else55
  %s58 = load i64, ptr %s, align 4
  %i59 = load i64, ptr %i, align 4
  %add60 = add i64 %i59, 1
  %call61 = call i64 @byte_at(i64 %s58, i64 %add60)
  %s62 = load i64, ptr %s, align 4
  %i63 = load i64, ptr %i, align 4
  %add64 = add i64 %i63, 2
  %call65 = call i64 @byte_at(i64 %s62, i64 %add64)
  %and66 = and i64 %call61, 0
  %ne67 = icmp ne i64 %and66, 80
  %ne.i6468 = zext i1 %ne67 to i64
  %cond69 = trunc i64 %ne.i6468 to i1
  br i1 %cond69, label %then70, label %else71

then70:                                           ; preds = %merge56
  %i73 = load i64, ptr %i, align 4
  ret i64 %i73

else71:                                           ; preds = %merge56
  br label %merge72

merge72:                                          ; preds = %else71
  %and74 = and i64 %call65, 0
  %ne75 = icmp ne i64 %and74, 80
  %ne.i6476 = zext i1 %ne75 to i64
  %cond77 = trunc i64 %ne.i6476 to i1
  br i1 %cond77, label %then78, label %else79

then78:                                           ; preds = %merge72
  %i81 = load i64, ptr %i, align 4
  ret i64 %i81

else79:                                           ; preds = %merge72
  br label %merge80

merge80:                                          ; preds = %else79
  %and82 = and i64 %call5, 0
  %shl83 = shl i64 %and82, 12
  %and84 = and i64 %call61, 3
  %shl85 = shl i64 %and84, 6
  %or86 = or i64 %shl83, %shl85
  %and87 = and i64 %call65, 3
  %or88 = or i64 %or86, %and87
  %lt89 = icmp slt i64 %or88, 800
  %lt.i6490 = zext i1 %lt89 to i64
  %cond91 = trunc i64 %lt.i6490 to i1
  br i1 %cond91, label %then92, label %else93

then92:                                           ; preds = %merge80
  %i95 = load i64, ptr %i, align 4
  ret i64 %i95

else93:                                           ; preds = %merge80
  br label %merge94

merge94:                                          ; preds = %else93
  %ge96 = icmp sge i64 %or88, 800
  %ge.i6497 = zext i1 %ge96 to i64
  %cond98 = trunc i64 %ge.i6497 to i1
  br i1 %cond98, label %then99, label %else100

then99:                                           ; preds = %merge94
  %le = icmp sle i64 %or88, 0
  %le.i64 = zext i1 %le to i64
  %cond102 = trunc i64 %le.i64 to i1
  br i1 %cond102, label %then103, label %else104

else100:                                          ; preds = %merge94
  br label %merge101

merge101:                                         ; preds = %else100, %merge105
  %ifval = phi i64 [ 0, %merge105 ], [ 0, %else100 ]
  %i107 = load i64, ptr %i, align 4
  %add108 = add i64 %i107, 3
  store i64 %add108, ptr %i, align 4
  br label %merge48

then103:                                          ; preds = %then99
  %i106 = load i64, ptr %i, align 4
  ret i64 %i106

else104:                                          ; preds = %then99
  br label %merge105

merge105:                                         ; preds = %else104
  br label %merge101

then113:                                          ; preds = %else47
  %i116 = load i64, ptr %i, align 4
  %add117 = add i64 %i116, 3
  %ge118 = icmp sge i64 %add117, %call
  %ge.i64119 = zext i1 %ge118 to i64
  %cond120 = trunc i64 %ge.i64119 to i1
  br i1 %cond120, label %then121, label %else122

else114:                                          ; preds = %else47
  %i185 = load i64, ptr %i, align 4
  ret i64 %i185

merge115:                                         ; preds = %merge181
  br label %merge48

then121:                                          ; preds = %then113
  %i124 = load i64, ptr %i, align 4
  ret i64 %i124

else122:                                          ; preds = %then113
  br label %merge123

merge123:                                         ; preds = %else122
  %s125 = load i64, ptr %s, align 4
  %i126 = load i64, ptr %i, align 4
  %add127 = add i64 %i126, 1
  %call128 = call i64 @byte_at(i64 %s125, i64 %add127)
  %s129 = load i64, ptr %s, align 4
  %i130 = load i64, ptr %i, align 4
  %add131 = add i64 %i130, 2
  %call132 = call i64 @byte_at(i64 %s129, i64 %add131)
  %s133 = load i64, ptr %s, align 4
  %i134 = load i64, ptr %i, align 4
  %add135 = add i64 %i134, 3
  %call136 = call i64 @byte_at(i64 %s133, i64 %add135)
  %and137 = and i64 %call128, 0
  %ne138 = icmp ne i64 %and137, 80
  %ne.i64139 = zext i1 %ne138 to i64
  %cond140 = trunc i64 %ne.i64139 to i1
  br i1 %cond140, label %then141, label %else142

then141:                                          ; preds = %merge123
  %i144 = load i64, ptr %i, align 4
  ret i64 %i144

else142:                                          ; preds = %merge123
  br label %merge143

merge143:                                         ; preds = %else142
  %and145 = and i64 %call132, 0
  %ne146 = icmp ne i64 %and145, 80
  %ne.i64147 = zext i1 %ne146 to i64
  %cond148 = trunc i64 %ne.i64147 to i1
  br i1 %cond148, label %then149, label %else150

then149:                                          ; preds = %merge143
  %i152 = load i64, ptr %i, align 4
  ret i64 %i152

else150:                                          ; preds = %merge143
  br label %merge151

merge151:                                         ; preds = %else150
  %and153 = and i64 %call136, 0
  %ne154 = icmp ne i64 %and153, 80
  %ne.i64155 = zext i1 %ne154 to i64
  %cond156 = trunc i64 %ne.i64155 to i1
  br i1 %cond156, label %then157, label %else158

then157:                                          ; preds = %merge151
  %i160 = load i64, ptr %i, align 4
  ret i64 %i160

else158:                                          ; preds = %merge151
  br label %merge159

merge159:                                         ; preds = %else158
  %and161 = and i64 %call5, 7
  %shl162 = shl i64 %and161, 18
  %and163 = and i64 %call128, 3
  %shl164 = shl i64 %and163, 12
  %or165 = or i64 %shl162, %shl164
  %and166 = and i64 %call132, 3
  %shl167 = shl i64 %and166, 6
  %or168 = or i64 %or165, %shl167
  %and169 = and i64 %call136, 3
  %or170 = or i64 %or168, %and169
  %lt171 = icmp slt i64 %or170, 10000
  %lt.i64172 = zext i1 %lt171 to i64
  %cond173 = trunc i64 %lt.i64172 to i1
  br i1 %cond173, label %then174, label %else175

then174:                                          ; preds = %merge159
  %i177 = load i64, ptr %i, align 4
  ret i64 %i177

else175:                                          ; preds = %merge159
  br label %merge176

merge176:                                         ; preds = %else175
  %gt = icmp sgt i64 %or170, 10
  %gt.i64 = zext i1 %gt to i64
  %cond178 = trunc i64 %gt.i64 to i1
  br i1 %cond178, label %then179, label %else180

then179:                                          ; preds = %merge176
  %i182 = load i64, ptr %i, align 4
  ret i64 %i182

else180:                                          ; preds = %merge176
  br label %merge181

merge181:                                         ; preds = %else180
  %i183 = load i64, ptr %i, align 4
  %add184 = add i64 %i183, 4
  store i64 %add184, ptr %i, align 4
  br label %merge115
}

define i64 @ascii_validate(i64 %0) {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 4
  %s1 = load i64, ptr %s, align 4
  %call = call i64 @len(i64 %s1)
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
  %s3 = load i64, ptr %s, align 4
  %i4 = load i64, ptr %i, align 4
  %call5 = call i64 @byte_at(i64 %s3, i64 %i4)
  %ge = icmp sge i64 %call5, 128
  %ge.i64 = zext i1 %ge to i64
  %cond6 = trunc i64 %ge.i64 to i1
  br i1 %cond6, label %then, label %else

while.end:                                        ; preds = %while.cond
  ret i64 1

then:                                             ; preds = %while.body
  ret i64 0

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 4
  %add = add i64 %i7, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond
}

define i64 @ascii_error_position(i64 %0) {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 4
  %s1 = load i64, ptr %s, align 4
  %call = call i64 @len(i64 %s1)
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
  %s3 = load i64, ptr %s, align 4
  %i4 = load i64, ptr %i, align 4
  %call5 = call i64 @byte_at(i64 %s3, i64 %i4)
  %ge = icmp sge i64 %call5, 128
  %ge.i64 = zext i1 %ge to i64
  %cond6 = trunc i64 %ge.i64 to i1
  br i1 %cond6, label %then, label %else

while.end:                                        ; preds = %while.cond
  ret i64 -1

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 4
  ret i64 %i7

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 4
  %add = add i64 %i8, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond
}

define i64 @utf8_char_count(i64 %0) {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 4
  %s1 = load i64, ptr %s, align 4
  %call = call i64 @len(i64 %s1)
  %count = alloca i64, align 8
  store i64 0, ptr %count, align 4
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
  %s3 = load i64, ptr %s, align 4
  %i4 = load i64, ptr %i, align 4
  %call5 = call i64 @byte_at(i64 %s3, i64 %i4)
  %and = and i64 %call5, 0
  %ne = icmp ne i64 %and, 80
  %ne.i64 = zext i1 %ne to i64
  %cond6 = trunc i64 %ne.i64 to i1
  br i1 %cond6, label %then, label %else

while.end:                                        ; preds = %while.cond
  %count10 = load i64, ptr %count, align 4
  ret i64 %count10

then:                                             ; preds = %while.body
  %count7 = load i64, ptr %count, align 4
  %add = add i64 %count7, 1
  store i64 %add, ptr %count, align 4
  br label %merge

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ]
  %i8 = load i64, ptr %i, align 4
  %add9 = add i64 %i8, 1
  store i64 %add9, ptr %i, align 4
  br label %while.cond
}

define i64 @utf8_codepoint_at(i64 %0, i64 %1) {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 4
  %offset = alloca i64, align 8
  store i64 %1, ptr %offset, align 4
  %s1 = load i64, ptr %s, align 4
  %call = call i64 @len(i64 %s1)
  %offset2 = load i64, ptr %offset, align 4
  %ge = icmp sge i64 %offset2, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 -1

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %s3 = load i64, ptr %s, align 4
  %offset4 = load i64, ptr %offset, align 4
  %call5 = call i64 @byte_at(i64 %s3, i64 %offset4)
  %lt = icmp slt i64 %call5, 128
  %lt.i64 = zext i1 %lt to i64
  %cond6 = trunc i64 %lt.i64 to i1
  br i1 %cond6, label %then7, label %else8

then7:                                            ; preds = %merge
  ret i64 %call5

else8:                                            ; preds = %merge
  br label %merge9

merge9:                                           ; preds = %else8
  %and = and i64 %call5, 0
  %eq = icmp eq i64 %and, 0
  %eq.i64 = zext i1 %eq to i64
  %cond10 = trunc i64 %eq.i64 to i1
  br i1 %cond10, label %then11, label %else12

then11:                                           ; preds = %merge9
  %offset14 = load i64, ptr %offset, align 4
  %add = add i64 %offset14, 1
  %ge15 = icmp sge i64 %add, %call
  %ge.i6416 = zext i1 %ge15 to i64
  %cond17 = trunc i64 %ge.i6416 to i1
  br i1 %cond17, label %then18, label %else19

else12:                                           ; preds = %merge9
  br label %merge13

merge13:                                          ; preds = %else12
  %and38 = and i64 %call5, 0
  %eq39 = icmp eq i64 %and38, 0
  %eq.i6440 = zext i1 %eq39 to i64
  %cond41 = trunc i64 %eq.i6440 to i1
  br i1 %cond41, label %then42, label %else43

then18:                                           ; preds = %then11
  ret i64 -1

else19:                                           ; preds = %then11
  br label %merge20

merge20:                                          ; preds = %else19
  %s21 = load i64, ptr %s, align 4
  %offset22 = load i64, ptr %offset, align 4
  %add23 = add i64 %offset22, 1
  %call24 = call i64 @byte_at(i64 %s21, i64 %add23)
  %and25 = and i64 %call24, 0
  %ne = icmp ne i64 %and25, 80
  %ne.i64 = zext i1 %ne to i64
  %cond26 = trunc i64 %ne.i64 to i1
  br i1 %cond26, label %then27, label %else28

then27:                                           ; preds = %merge20
  ret i64 -1

else28:                                           ; preds = %merge20
  br label %merge29

merge29:                                          ; preds = %else28
  %and30 = and i64 %call5, 1
  %shl = shl i64 %and30, 6
  %and31 = and i64 %call24, 3
  %or = or i64 %shl, %and31
  %lt32 = icmp slt i64 %or, 80
  %lt.i6433 = zext i1 %lt32 to i64
  %cond34 = trunc i64 %lt.i6433 to i1
  br i1 %cond34, label %then35, label %else36

then35:                                           ; preds = %merge29
  ret i64 -1

else36:                                           ; preds = %merge29
  br label %merge37

merge37:                                          ; preds = %else36
  ret i64 %or

then42:                                           ; preds = %merge13
  %offset45 = load i64, ptr %offset, align 4
  %add46 = add i64 %offset45, 2
  %ge47 = icmp sge i64 %add46, %call
  %ge.i6448 = zext i1 %ge47 to i64
  %cond49 = trunc i64 %ge.i6448 to i1
  br i1 %cond49, label %then50, label %else51

else43:                                           ; preds = %merge13
  br label %merge44

merge44:                                          ; preds = %else43
  %and98 = and i64 %call5, 8
  %eq99 = icmp eq i64 %and98, 0
  %eq.i64100 = zext i1 %eq99 to i64
  %cond101 = trunc i64 %eq.i64100 to i1
  br i1 %cond101, label %then102, label %else103

then50:                                           ; preds = %then42
  ret i64 -1

else51:                                           ; preds = %then42
  br label %merge52

merge52:                                          ; preds = %else51
  %s53 = load i64, ptr %s, align 4
  %offset54 = load i64, ptr %offset, align 4
  %add55 = add i64 %offset54, 1
  %call56 = call i64 @byte_at(i64 %s53, i64 %add55)
  %s57 = load i64, ptr %s, align 4
  %offset58 = load i64, ptr %offset, align 4
  %add59 = add i64 %offset58, 2
  %call60 = call i64 @byte_at(i64 %s57, i64 %add59)
  %and61 = and i64 %call56, 0
  %ne62 = icmp ne i64 %and61, 80
  %ne.i6463 = zext i1 %ne62 to i64
  %cond64 = trunc i64 %ne.i6463 to i1
  br i1 %cond64, label %then65, label %else66

then65:                                           ; preds = %merge52
  ret i64 -1

else66:                                           ; preds = %merge52
  br label %merge67

merge67:                                          ; preds = %else66
  %and68 = and i64 %call60, 0
  %ne69 = icmp ne i64 %and68, 80
  %ne.i6470 = zext i1 %ne69 to i64
  %cond71 = trunc i64 %ne.i6470 to i1
  br i1 %cond71, label %then72, label %else73

then72:                                           ; preds = %merge67
  ret i64 -1

else73:                                           ; preds = %merge67
  br label %merge74

merge74:                                          ; preds = %else73
  %and75 = and i64 %call5, 0
  %shl76 = shl i64 %and75, 12
  %and77 = and i64 %call56, 3
  %shl78 = shl i64 %and77, 6
  %or79 = or i64 %shl76, %shl78
  %and80 = and i64 %call60, 3
  %or81 = or i64 %or79, %and80
  %lt82 = icmp slt i64 %or81, 800
  %lt.i6483 = zext i1 %lt82 to i64
  %cond84 = trunc i64 %lt.i6483 to i1
  br i1 %cond84, label %then85, label %else86

then85:                                           ; preds = %merge74
  ret i64 -1

else86:                                           ; preds = %merge74
  br label %merge87

merge87:                                          ; preds = %else86
  %ge88 = icmp sge i64 %or81, 800
  %ge.i6489 = zext i1 %ge88 to i64
  %cond90 = trunc i64 %ge.i6489 to i1
  br i1 %cond90, label %then91, label %else92

then91:                                           ; preds = %merge87
  %le = icmp sle i64 %or81, 0
  %le.i64 = zext i1 %le to i64
  %cond94 = trunc i64 %le.i64 to i1
  br i1 %cond94, label %then95, label %else96

else92:                                           ; preds = %merge87
  br label %merge93

merge93:                                          ; preds = %else92, %merge97
  %ifval = phi i64 [ 0, %merge97 ], [ 0, %else92 ]
  ret i64 %or81

then95:                                           ; preds = %then91
  ret i64 -1

else96:                                           ; preds = %then91
  br label %merge97

merge97:                                          ; preds = %else96
  br label %merge93

then102:                                          ; preds = %merge44
  %offset105 = load i64, ptr %offset, align 4
  %add106 = add i64 %offset105, 3
  %ge107 = icmp sge i64 %add106, %call
  %ge.i64108 = zext i1 %ge107 to i64
  %cond109 = trunc i64 %ge.i64108 to i1
  br i1 %cond109, label %then110, label %else111

else103:                                          ; preds = %merge44
  br label %merge104

merge104:                                         ; preds = %else103
  ret i64 -1

then110:                                          ; preds = %then102
  ret i64 -1

else111:                                          ; preds = %then102
  br label %merge112

merge112:                                         ; preds = %else111
  %s113 = load i64, ptr %s, align 4
  %offset114 = load i64, ptr %offset, align 4
  %add115 = add i64 %offset114, 1
  %call116 = call i64 @byte_at(i64 %s113, i64 %add115)
  %s117 = load i64, ptr %s, align 4
  %offset118 = load i64, ptr %offset, align 4
  %add119 = add i64 %offset118, 2
  %call120 = call i64 @byte_at(i64 %s117, i64 %add119)
  %s121 = load i64, ptr %s, align 4
  %offset122 = load i64, ptr %offset, align 4
  %add123 = add i64 %offset122, 3
  %call124 = call i64 @byte_at(i64 %s121, i64 %add123)
  %and125 = and i64 %call116, 0
  %ne126 = icmp ne i64 %and125, 80
  %ne.i64127 = zext i1 %ne126 to i64
  %cond128 = trunc i64 %ne.i64127 to i1
  br i1 %cond128, label %then129, label %else130

then129:                                          ; preds = %merge112
  ret i64 -1

else130:                                          ; preds = %merge112
  br label %merge131

merge131:                                         ; preds = %else130
  %and132 = and i64 %call120, 0
  %ne133 = icmp ne i64 %and132, 80
  %ne.i64134 = zext i1 %ne133 to i64
  %cond135 = trunc i64 %ne.i64134 to i1
  br i1 %cond135, label %then136, label %else137

then136:                                          ; preds = %merge131
  ret i64 -1

else137:                                          ; preds = %merge131
  br label %merge138

merge138:                                         ; preds = %else137
  %and139 = and i64 %call124, 0
  %ne140 = icmp ne i64 %and139, 80
  %ne.i64141 = zext i1 %ne140 to i64
  %cond142 = trunc i64 %ne.i64141 to i1
  br i1 %cond142, label %then143, label %else144

then143:                                          ; preds = %merge138
  ret i64 -1

else144:                                          ; preds = %merge138
  br label %merge145

merge145:                                         ; preds = %else144
  %and146 = and i64 %call5, 7
  %shl147 = shl i64 %and146, 18
  %and148 = and i64 %call116, 3
  %shl149 = shl i64 %and148, 12
  %or150 = or i64 %shl147, %shl149
  %and151 = and i64 %call120, 3
  %shl152 = shl i64 %and151, 6
  %or153 = or i64 %or150, %shl152
  %and154 = and i64 %call124, 3
  %or155 = or i64 %or153, %and154
  %lt156 = icmp slt i64 %or155, 10000
  %lt.i64157 = zext i1 %lt156 to i64
  %cond158 = trunc i64 %lt.i64157 to i1
  br i1 %cond158, label %then159, label %else160

then159:                                          ; preds = %merge145
  ret i64 -1

else160:                                          ; preds = %merge145
  br label %merge161

merge161:                                         ; preds = %else160
  %gt = icmp sgt i64 %or155, 10
  %gt.i64 = zext i1 %gt to i64
  %cond162 = trunc i64 %gt.i64 to i1
  br i1 %cond162, label %then163, label %else164

then163:                                          ; preds = %merge161
  ret i64 -1

else164:                                          ; preds = %merge161
  br label %merge165

merge165:                                         ; preds = %else164
  ret i64 %or155
}

define i64 @utf8_sequence_len(i64 %0, i64 %1) {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 4
  %offset = alloca i64, align 8
  store i64 %1, ptr %offset, align 4
  %s1 = load i64, ptr %s, align 4
  %call = call i64 @len(i64 %s1)
  %offset2 = load i64, ptr %offset, align 4
  %ge = icmp sge i64 %offset2, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %s3 = load i64, ptr %s, align 4
  %offset4 = load i64, ptr %offset, align 4
  %call5 = call i64 @byte_at(i64 %s3, i64 %offset4)
  %lt = icmp slt i64 %call5, 128
  %lt.i64 = zext i1 %lt to i64
  %cond6 = trunc i64 %lt.i64 to i1
  br i1 %cond6, label %then7, label %else8

then7:                                            ; preds = %merge
  ret i64 1

else8:                                            ; preds = %merge
  br label %merge9

merge9:                                           ; preds = %else8
  %and = and i64 %call5, 0
  %eq = icmp eq i64 %and, 0
  %eq.i64 = zext i1 %eq to i64
  %cond10 = trunc i64 %eq.i64 to i1
  br i1 %cond10, label %then11, label %else12

then11:                                           ; preds = %merge9
  ret i64 2

else12:                                           ; preds = %merge9
  br label %merge13

merge13:                                          ; preds = %else12
  %and14 = and i64 %call5, 0
  %eq15 = icmp eq i64 %and14, 0
  %eq.i6416 = zext i1 %eq15 to i64
  %cond17 = trunc i64 %eq.i6416 to i1
  br i1 %cond17, label %then18, label %else19

then18:                                           ; preds = %merge13
  ret i64 3

else19:                                           ; preds = %merge13
  br label %merge20

merge20:                                          ; preds = %else19
  %and21 = and i64 %call5, 8
  %eq22 = icmp eq i64 %and21, 0
  %eq.i6423 = zext i1 %eq22 to i64
  %cond24 = trunc i64 %eq.i6423 to i1
  br i1 %cond24, label %then25, label %else26

then25:                                           ; preds = %merge20
  ret i64 4

else26:                                           ; preds = %merge20
  br label %merge27

merge27:                                          ; preds = %else26
  ret i64 0
}

define i64 @string_from_raw(i64 %0, i64 %1) {
entry:
  %ptr = alloca i64, align 8
  store i64 %0, ptr %ptr, align 4
  %len = alloca i64, align 8
  store i64 %1, ptr %len, align 4
  %ptr1 = load i64, ptr %ptr, align 4
  %eq = icmp eq i64 %ptr1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %len2 = load i64, ptr %len, align 4
  %le = icmp sle i64 %len2, 0
  %le.i64 = zext i1 %le to i64
  %cond3 = trunc i64 %le.i64 to i1
  br i1 %cond3, label %then4, label %else5

then4:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)

else5:                                            ; preds = %merge
  br label %merge6

merge6:                                           ; preds = %else5
  %ptr7 = load i64, ptr %ptr, align 4
  %len8 = load i64, ptr %len, align 4
  %call = call i64 @__vela_string_from_ptr_len(i64 %ptr7, i64 %len8)
  ret i64 %call
}

define i64 @string_from_cstr(i64 %0) {
entry:
  %ptr = alloca i64, align 8
  store i64 %0, ptr %ptr, align 4
  %ptr1 = load i64, ptr %ptr, align 4
  %eq = icmp eq i64 %ptr1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %ptr2 = load i64, ptr %ptr, align 4
  %call = call i64 @__vela_raw_cstr(i64 %ptr2)
  ret i64 %call
}

define i64 @string_data_ptr(i64 %0) {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 4
  %s1 = load i64, ptr %s, align 4
  %call = call i64 @len(i64 %s1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 4
  %call3 = call i64 @__vela_string_data_ptr(i64 %s2)
  ret i64 %call3
}

define i64 @string_byte_at(i64 %0, i64 %1) {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %idx1 = load i64, ptr %idx, align 4
  %lt = icmp slt i64 %idx1, 0
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 -1

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %idx2 = load i64, ptr %idx, align 4
  %s3 = load i64, ptr %s, align 4
  %call = call i64 @len(i64 %s3)
  %ge = icmp sge i64 %idx2, %call
  %ge.i64 = zext i1 %ge to i64
  %cond4 = trunc i64 %ge.i64 to i1
  br i1 %cond4, label %then5, label %else6

then5:                                            ; preds = %merge
  ret i64 -1

else6:                                            ; preds = %merge
  br label %merge7

merge7:                                           ; preds = %else6
  %s8 = load i64, ptr %s, align 4
  %idx9 = load i64, ptr %idx, align 4
  %call10 = call i64 @byte_at(i64 %s8, i64 %idx9)
  ret i64 %call10
}

define i64 @string_from_utf8(i64 %0, i64 %1) {
entry:
  %ptr = alloca i64, align 8
  store i64 %0, ptr %ptr, align 4
  %len = alloca i64, align 8
  store i64 %1, ptr %len, align 4
  %ptr1 = load i64, ptr %ptr, align 4
  %eq = icmp eq i64 %ptr1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %len2 = load i64, ptr %len, align 4
  %le = icmp sle i64 %len2, 0
  %le.i64 = zext i1 %le to i64
  %cond3 = trunc i64 %le.i64 to i1
  br i1 %cond3, label %then4, label %else5

then4:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)

else5:                                            ; preds = %merge
  br label %merge6

merge6:                                           ; preds = %else5
  %ptr7 = load i64, ptr %ptr, align 4
  %len8 = load i64, ptr %len, align 4
  %call = call i64 @__vela_string_from_ptr_len(i64 %ptr7, i64 %len8)
  %call9 = call i64 @utf8_validate(i64 %call)
  %cond10 = trunc i64 %call9 to i1
  br i1 %cond10, label %then11, label %else12

then11:                                           ; preds = %merge6
  ret i64 %call

else12:                                           ; preds = %merge6
  br label %merge13

merge13:                                          ; preds = %else12
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)
}

define i64 @string_from_ascii(i64 %0, i64 %1) {
entry:
  %ptr = alloca i64, align 8
  store i64 %0, ptr %ptr, align 4
  %len = alloca i64, align 8
  store i64 %1, ptr %len, align 4
  %ptr1 = load i64, ptr %ptr, align 4
  %eq = icmp eq i64 %ptr1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %len2 = load i64, ptr %len, align 4
  %le = icmp sle i64 %len2, 0
  %le.i64 = zext i1 %le to i64
  %cond3 = trunc i64 %le.i64 to i1
  br i1 %cond3, label %then4, label %else5

then4:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)

else5:                                            ; preds = %merge
  br label %merge6

merge6:                                           ; preds = %else5
  %ptr7 = load i64, ptr %ptr, align 4
  %len8 = load i64, ptr %len, align 4
  %call = call i64 @__vela_string_from_ptr_len(i64 %ptr7, i64 %len8)
  %call9 = call i64 @ascii_validate(i64 %call)
  %cond10 = trunc i64 %call9 to i1
  br i1 %cond10, label %then11, label %else12

then11:                                           ; preds = %merge6
  ret i64 %call

else12:                                           ; preds = %merge6
  br label %merge13

merge13:                                          ; preds = %else12
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)
}
