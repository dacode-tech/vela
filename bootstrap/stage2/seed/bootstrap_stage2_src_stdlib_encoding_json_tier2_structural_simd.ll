; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/tier2/structural_simd.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/tier2/structural_simd.vl"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @__vela_page_alloc(i64)

declare i64 @__tui_buf_store(i64, i64, i64)

declare i64 @__tui_buf_load(i64, i64)

declare i64 @__tui_str_byte(i64, i64)

declare i64 @strlen(i64)

declare i64 @__json_si_get_pos(i64, i64)

declare i64 @__json_si_append_pos(i64, i64)

declare i64 @__simd_json_scan_chunk(i64, i64)

declare i64 @__simd_cttz(i64)

declare i64 @__simd_clear_lowest_bit(i64)

declare i64 @__simd_json_classify(i64, i64)

declare i64 @__simd_json_find_escaped(i64, i64)

declare i64 @__simd_prefix_xor_16(i64)

declare i64 @__simd_json_write_positions(i64, i64, i64)

declare i64 @__simd_json_write_positions_32(i64, i64, i64)

declare i64 @json_is_structural_char(i64)

define i64 @json_structural_new_simd(i64 %0) {
entry:
  %capacity = alloca i64, align 8
  store i64 %0, ptr %capacity, align 4
  %capacity1 = load i64, ptr %capacity, align 4
  %mul = mul i64 %capacity1, 4
  %add = add i64 8, %mul
  %call = call i64 @__vela_page_alloc(i64 %add)
  %call2 = call i64 @__tui_buf_store(i64 %call, i64 0, i64 0)
  ret i64 %call
}

define i64 @json_structural_reset_simd(i64 %0) {
entry:
  %handle = alloca i64, align 8
  store i64 %0, ptr %handle, align 4
  %handle1 = load i64, ptr %handle, align 4
  %call = call i64 @__tui_buf_store(i64 %handle1, i64 0, i64 0)
  ret i64 0
}

define i64 @json_structural_count_simd(i64 %0) {
entry:
  %handle = alloca i64, align 8
  store i64 %0, ptr %handle, align 4
  %handle1 = load i64, ptr %handle, align 4
  %call = call i64 @__tui_buf_load(i64 %handle1, i64 0)
  ret i64 %call
}

define i64 @json_structural_get_simd(i64 %0, i64 %1) {
entry:
  %handle = alloca i64, align 8
  store i64 %0, ptr %handle, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %handle1 = load i64, ptr %handle, align 4
  %idx2 = load i64, ptr %idx, align 4
  %call = call i64 @__json_si_get_pos(i64 %handle1, i64 %idx2)
  ret i64 %call
}

define i64 @json_structural_char_at_simd(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %handle = alloca i64, align 8
  store i64 %1, ptr %handle, align 4
  %idx = alloca i64, align 8
  store i64 %2, ptr %idx, align 4
  %handle1 = load i64, ptr %handle, align 4
  %idx2 = load i64, ptr %idx, align 4
  %call = call i64 @__json_si_get_pos(i64 %handle1, i64 %idx2)
  %input3 = load i64, ptr %input, align 4
  %call4 = call i64 @__tui_str_byte(i64 %input3, i64 %call)
  ret i64 %call4
}

define internal i64 @json_simd_append(i64 %0, i64 %1) {
entry:
  %handle = alloca i64, align 8
  store i64 %0, ptr %handle, align 4
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 4
  %handle1 = load i64, ptr %handle, align 4
  %pos2 = load i64, ptr %pos, align 4
  %call = call i64 @__json_si_append_pos(i64 %handle1, i64 %pos2)
  ret i64 0
}

define i64 @json_structural_scan_simd(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %gt = icmp sgt i64 %call, 2147483647
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %call2 = call i64 @json_structural_new_simd(i64 64)
  ret i64 %call2

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %cap = alloca i64, align 8
  store i64 4096, ptr %cap, align 4
  %cap3 = load i64, ptr %cap, align 4
  %gt4 = icmp sgt i64 %call, %cap3
  %gt.i645 = zext i1 %gt4 to i64
  %cond6 = trunc i64 %gt.i645 to i1
  br i1 %cond6, label %then7, label %else8

then7:                                            ; preds = %merge
  store i64 %call, ptr %cap, align 4
  br label %merge9

else8:                                            ; preds = %merge
  br label %merge9

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ %call, %then7 ], [ 0, %else8 ]
  %cap10 = load i64, ptr %cap, align 4
  %call11 = call i64 @json_structural_new_simd(i64 %cap10)
  %input12 = load i64, ptr %input, align 4
  %call13 = call i64 @json_structural_scan_simd_into(i64 %input12, i64 %call11)
  ret i64 %call11
}

define i64 @json_structural_scan_simd_into(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %handle = alloca i64, align 8
  store i64 %1, ptr %handle, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %in_string = alloca i64, align 8
  store i64 0, ptr %in_string, align 4
  %escaped = alloca i64, align 8
  store i64 0, ptr %escaped, align 4
  %escape_origin = alloca i64, align 8
  store i64 -1, ptr %escape_origin, align 4
  %offset = alloca i64, align 8
  store i64 0, ptr %offset, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.end8, %entry
  %offset2 = load i64, ptr %offset, align 4
  %add = add i64 %offset2, 16
  %le = icmp sle i64 %add, %call
  %le.i64 = zext i1 %le to i64
  %cond = trunc i64 %le.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input3 = load i64, ptr %input, align 4
  %offset4 = load i64, ptr %offset, align 4
  %call5 = call i64 @__simd_json_scan_chunk(i64 %input3, i64 %offset4)
  %mask = alloca i64, align 8
  store i64 %call5, ptr %mask, align 4
  br label %while.cond6

while.end:                                        ; preds = %while.cond
  %escaped70 = load i64, ptr %escaped, align 4
  %cond71 = trunc i64 %escaped70 to i1
  br i1 %cond71, label %then72, label %else73

while.cond6:                                      ; preds = %merge33, %then22, %while.body
  %mask9 = load i64, ptr %mask, align 4
  %ne = icmp ne i64 %mask9, 0
  %ne.i64 = zext i1 %ne to i64
  %cond10 = trunc i64 %ne.i64 to i1
  br i1 %cond10, label %while.body7, label %while.end8

while.body7:                                      ; preds = %while.cond6
  %mask11 = load i64, ptr %mask, align 4
  %call12 = call i64 @__simd_cttz(i64 %mask11)
  %offset13 = load i64, ptr %offset, align 4
  %add14 = add i64 %offset13, %call12
  %input15 = load i64, ptr %input, align 4
  %call16 = call i64 @__tui_str_byte(i64 %input15, i64 %add14)
  %escaped17 = load i64, ptr %escaped, align 4
  %cond18 = trunc i64 %escaped17 to i1
  br i1 %cond18, label %then, label %else

while.end8:                                       ; preds = %while.cond6
  %offset68 = load i64, ptr %offset, align 4
  %add69 = add i64 %offset68, 16
  store i64 %add69, ptr %offset, align 4
  br label %while.cond

then:                                             ; preds = %while.body7
  %escape_origin19 = load i64, ptr %escape_origin, align 4
  %add20 = add i64 %escape_origin19, 1
  %eq = icmp eq i64 %add14, %add20
  %eq.i64 = zext i1 %eq to i64
  %cond21 = trunc i64 %eq.i64 to i1
  br i1 %cond21, label %then22, label %else23

else:                                             ; preds = %while.body7
  br label %merge

merge:                                            ; preds = %else, %merge24
  %ifval27 = phi i64 [ 0, %merge24 ], [ 0, %else ]
  %eq28 = icmp eq i64 %call16, 92
  %eq.i6429 = zext i1 %eq28 to i64
  %cond30 = trunc i64 %eq.i6429 to i1
  br i1 %cond30, label %then31, label %else32

then22:                                           ; preds = %then
  store i64 0, ptr %escaped, align 4
  %mask25 = load i64, ptr %mask, align 4
  %call26 = call i64 @__simd_clear_lowest_bit(i64 %mask25)
  store i64 %call26, ptr %mask, align 4
  br label %while.cond6

else23:                                           ; preds = %then
  br label %merge24

merge24:                                          ; preds = %else23, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else23 ]
  store i64 0, ptr %escaped, align 4
  br label %merge

post.cont:                                        ; No predecessors!
  br label %merge24

then31:                                           ; preds = %merge
  %in_string34 = load i64, ptr %in_string, align 4
  %cond35 = trunc i64 %in_string34 to i1
  br i1 %cond35, label %then36, label %else37

else32:                                           ; preds = %merge
  %eq40 = icmp eq i64 %call16, 34
  %eq.i6441 = zext i1 %eq40 to i64
  %cond42 = trunc i64 %eq.i6441 to i1
  br i1 %cond42, label %then43, label %else44

merge33:                                          ; preds = %merge45, %merge38
  %ifval65 = phi i64 [ %ifval39, %merge38 ], [ %ifval64, %merge45 ]
  %mask66 = load i64, ptr %mask, align 4
  %call67 = call i64 @__simd_clear_lowest_bit(i64 %mask66)
  store i64 %call67, ptr %mask, align 4
  br label %while.cond6

then36:                                           ; preds = %then31
  store i64 1, ptr %escaped, align 4
  store i64 %add14, ptr %escape_origin, align 4
  br label %merge38

else37:                                           ; preds = %then31
  br label %merge38

merge38:                                          ; preds = %else37, %then36
  %ifval39 = phi i64 [ %add14, %then36 ], [ 0, %else37 ]
  br label %merge33

then43:                                           ; preds = %else32
  %handle46 = load i64, ptr %handle, align 4
  %call47 = call i64 @json_simd_append(i64 %handle46, i64 %add14)
  %in_string48 = load i64, ptr %in_string, align 4
  %cond49 = trunc i64 %in_string48 to i1
  br i1 %cond49, label %then50, label %else51

else44:                                           ; preds = %else32
  %in_string54 = load i64, ptr %in_string, align 4
  %eq55 = icmp eq i64 %in_string54, 0
  %eq.i6456 = zext i1 %eq55 to i64
  %cond57 = trunc i64 %eq.i6456 to i1
  br i1 %cond57, label %then58, label %else59

merge45:                                          ; preds = %merge60, %merge52
  %ifval64 = phi i64 [ %ifval53, %merge52 ], [ %ifval63, %merge60 ]
  br label %merge33

then50:                                           ; preds = %then43
  store i64 0, ptr %in_string, align 4
  br label %merge52

else51:                                           ; preds = %then43
  store i64 1, ptr %in_string, align 4
  br label %merge52

merge52:                                          ; preds = %else51, %then50
  %ifval53 = phi i64 [ 0, %then50 ], [ 1, %else51 ]
  br label %merge45

then58:                                           ; preds = %else44
  %handle61 = load i64, ptr %handle, align 4
  %call62 = call i64 @json_simd_append(i64 %handle61, i64 %add14)
  br label %merge60

else59:                                           ; preds = %else44
  br label %merge60

merge60:                                          ; preds = %else59, %then58
  %ifval63 = phi i64 [ %call62, %then58 ], [ 0, %else59 ]
  br label %merge45

then72:                                           ; preds = %while.end
  %offset75 = load i64, ptr %offset, align 4
  %escape_origin76 = load i64, ptr %escape_origin, align 4
  %add77 = add i64 %escape_origin76, 1
  %gt = icmp sgt i64 %offset75, %add77
  %gt.i64 = zext i1 %gt to i64
  %cond78 = trunc i64 %gt.i64 to i1
  br i1 %cond78, label %then79, label %else80

else73:                                           ; preds = %while.end
  br label %merge74

merge74:                                          ; preds = %else73, %merge81
  %ifval83 = phi i64 [ %ifval82, %merge81 ], [ 0, %else73 ]
  br label %while.cond84

then79:                                           ; preds = %then72
  store i64 0, ptr %escaped, align 4
  br label %merge81

else80:                                           ; preds = %then72
  br label %merge81

merge81:                                          ; preds = %else80, %then79
  %ifval82 = phi i64 [ 0, %then79 ], [ 0, %else80 ]
  br label %merge74

while.cond84:                                     ; preds = %merge149, %then138, %merge130, %then109, %then94, %merge74
  %offset87 = load i64, ptr %offset, align 4
  %lt = icmp slt i64 %offset87, %call
  %lt.i64 = zext i1 %lt to i64
  %cond88 = trunc i64 %lt.i64 to i1
  br i1 %cond88, label %while.body85, label %while.end86

while.body85:                                     ; preds = %while.cond84
  %input89 = load i64, ptr %input, align 4
  %offset90 = load i64, ptr %offset, align 4
  %call91 = call i64 @__tui_str_byte(i64 %input89, i64 %offset90)
  %escaped92 = load i64, ptr %escaped, align 4
  %cond93 = trunc i64 %escaped92 to i1
  br i1 %cond93, label %then94, label %else95

while.end86:                                      ; preds = %while.cond84
  ret i64 0

then94:                                           ; preds = %while.body85
  store i64 0, ptr %escaped, align 4
  %offset97 = load i64, ptr %offset, align 4
  %add98 = add i64 %offset97, 1
  store i64 %add98, ptr %offset, align 4
  br label %while.cond84

else95:                                           ; preds = %while.body85
  br label %merge96

merge96:                                          ; preds = %else95, %post.cont99
  %ifval100 = phi i64 [ 0, %post.cont99 ], [ 0, %else95 ]
  %eq101 = icmp eq i64 %call91, 92
  %eq.i64102 = zext i1 %eq101 to i64
  %cond103 = trunc i64 %eq.i64102 to i1
  br i1 %cond103, label %then104, label %else105

post.cont99:                                      ; No predecessors!
  br label %merge96

then104:                                          ; preds = %merge96
  %in_string107 = load i64, ptr %in_string, align 4
  %cond108 = trunc i64 %in_string107 to i1
  br i1 %cond108, label %then109, label %else110

else105:                                          ; preds = %merge96
  br label %merge106

merge106:                                         ; preds = %else105, %merge111
  %ifval116 = phi i64 [ %ifval115, %merge111 ], [ 0, %else105 ]
  %eq117 = icmp eq i64 %call91, 34
  %eq.i64118 = zext i1 %eq117 to i64
  %cond119 = trunc i64 %eq.i64118 to i1
  br i1 %cond119, label %then120, label %else121

then109:                                          ; preds = %then104
  store i64 1, ptr %escaped, align 4
  %offset112 = load i64, ptr %offset, align 4
  %add113 = add i64 %offset112, 1
  store i64 %add113, ptr %offset, align 4
  br label %while.cond84

else110:                                          ; preds = %then104
  br label %merge111

merge111:                                         ; preds = %else110, %post.cont114
  %ifval115 = phi i64 [ 0, %post.cont114 ], [ 0, %else110 ]
  br label %merge106

post.cont114:                                     ; No predecessors!
  br label %merge111

then120:                                          ; preds = %merge106
  %handle123 = load i64, ptr %handle, align 4
  %offset124 = load i64, ptr %offset, align 4
  %call125 = call i64 @json_simd_append(i64 %handle123, i64 %offset124)
  %in_string126 = load i64, ptr %in_string, align 4
  %cond127 = trunc i64 %in_string126 to i1
  br i1 %cond127, label %then128, label %else129

else121:                                          ; preds = %merge106
  br label %merge122

merge122:                                         ; preds = %else121, %post.cont134
  %ifval135 = phi i64 [ 0, %post.cont134 ], [ 0, %else121 ]
  %in_string136 = load i64, ptr %in_string, align 4
  %cond137 = trunc i64 %in_string136 to i1
  br i1 %cond137, label %then138, label %else139

then128:                                          ; preds = %then120
  store i64 0, ptr %in_string, align 4
  br label %merge130

else129:                                          ; preds = %then120
  store i64 1, ptr %in_string, align 4
  br label %merge130

merge130:                                         ; preds = %else129, %then128
  %ifval131 = phi i64 [ 0, %then128 ], [ 1, %else129 ]
  %offset132 = load i64, ptr %offset, align 4
  %add133 = add i64 %offset132, 1
  store i64 %add133, ptr %offset, align 4
  br label %while.cond84

post.cont134:                                     ; No predecessors!
  br label %merge122

then138:                                          ; preds = %merge122
  %offset141 = load i64, ptr %offset, align 4
  %add142 = add i64 %offset141, 1
  store i64 %add142, ptr %offset, align 4
  br label %while.cond84

else139:                                          ; preds = %merge122
  br label %merge140

merge140:                                         ; preds = %else139, %post.cont143
  %ifval144 = phi i64 [ 0, %post.cont143 ], [ 0, %else139 ]
  %call145 = call i64 @json_is_structural_char(i64 %call91)
  %cond146 = trunc i64 %call145 to i1
  br i1 %cond146, label %then147, label %else148

post.cont143:                                     ; No predecessors!
  br label %merge140

then147:                                          ; preds = %merge140
  %handle150 = load i64, ptr %handle, align 4
  %offset151 = load i64, ptr %offset, align 4
  %call152 = call i64 @json_simd_append(i64 %handle150, i64 %offset151)
  br label %merge149

else148:                                          ; preds = %merge140
  br label %merge149

merge149:                                         ; preds = %else148, %then147
  %ifval153 = phi i64 [ %call152, %then147 ], [ 0, %else148 ]
  %offset154 = load i64, ptr %offset, align 4
  %add155 = add i64 %offset154, 1
  store i64 %add155, ptr %offset, align 4
  br label %while.cond84
}

define i64 @json_structural_scan_branchless_into(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %handle = alloca i64, align 8
  store i64 %1, ptr %handle, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %offset = alloca i64, align 8
  store i64 0, ptr %offset, align 4
  %esc_carry = alloca i64, align 8
  store i64 0, ptr %esc_carry, align 4
  %str_carry = alloca i64, align 8
  store i64 0, ptr %str_carry, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge31, %entry
  %offset2 = load i64, ptr %offset, align 4
  %add = add i64 %offset2, 16
  %le = icmp sle i64 %add, %call
  %le.i64 = zext i1 %le to i64
  %cond = trunc i64 %le.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input3 = load i64, ptr %input, align 4
  %offset4 = load i64, ptr %offset, align 4
  %call5 = call i64 @__simd_json_classify(i64 %input3, i64 %offset4)
  %and = and i64 %call5, 65535
  %shr = ashr i64 %call5, 16
  %and6 = and i64 %shr, 65535
  %shr7 = ashr i64 %call5, 32
  %and8 = and i64 %shr7, 65535
  %esc_carry9 = load i64, ptr %esc_carry, align 4
  %call10 = call i64 @__simd_json_find_escaped(i64 %and8, i64 %esc_carry9)
  %and11 = and i64 %call10, 65535
  %shr12 = ashr i64 %call10, 16
  %and13 = and i64 %shr12, 1
  store i64 %and13, ptr %esc_carry, align 4
  %xor = xor i64 %and11, 65535
  %and14 = and i64 %xor, 65535
  %and15 = and i64 %and6, %and14
  %call16 = call i64 @__simd_prefix_xor_16(i64 %and15)
  %str_carry17 = load i64, ptr %str_carry, align 4
  %xor18 = xor i64 %call16, %str_carry17
  %and19 = and i64 %xor18, 65535
  %shr20 = ashr i64 %and19, 15
  %and21 = and i64 %shr20, 1
  %ne = icmp ne i64 %and21, 0
  %ne.i64 = zext i1 %ne to i64
  %cond22 = trunc i64 %ne.i64 to i1
  br i1 %cond22, label %then, label %else

while.end:                                        ; preds = %while.cond
  %in_string = alloca i64, align 8
  store i64 0, ptr %in_string, align 4
  %str_carry38 = load i64, ptr %str_carry, align 4
  %ne39 = icmp ne i64 %str_carry38, 0
  %ne.i6440 = zext i1 %ne39 to i64
  %cond41 = trunc i64 %ne.i6440 to i1
  br i1 %cond41, label %then42, label %else43

then:                                             ; preds = %while.body
  store i64 65535, ptr %str_carry, align 4
  br label %merge

else:                                             ; preds = %while.body
  store i64 0, ptr %str_carry, align 4
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 65535, %then ], [ 0, %else ]
  %xor23 = xor i64 %and19, 65535
  %and24 = and i64 %xor23, 65535
  %and25 = and i64 %and, %and24
  %or = or i64 %and15, %and25
  %ne26 = icmp ne i64 %or, 0
  %ne.i6427 = zext i1 %ne26 to i64
  %cond28 = trunc i64 %ne.i6427 to i1
  br i1 %cond28, label %then29, label %else30

then29:                                           ; preds = %merge
  %handle32 = load i64, ptr %handle, align 4
  %offset33 = load i64, ptr %offset, align 4
  %call34 = call i64 @__simd_json_write_positions(i64 %handle32, i64 %offset33, i64 %or)
  br label %merge31

else30:                                           ; preds = %merge
  br label %merge31

merge31:                                          ; preds = %else30, %then29
  %ifval35 = phi i64 [ %call34, %then29 ], [ 0, %else30 ]
  %offset36 = load i64, ptr %offset, align 4
  %add37 = add i64 %offset36, 16
  store i64 %add37, ptr %offset, align 4
  br label %while.cond

then42:                                           ; preds = %while.end
  store i64 1, ptr %in_string, align 4
  br label %merge44

else43:                                           ; preds = %while.end
  br label %merge44

merge44:                                          ; preds = %else43, %then42
  %ifval45 = phi i64 [ 1, %then42 ], [ 0, %else43 ]
  %tail_escaped = alloca i64, align 8
  store i64 0, ptr %tail_escaped, align 4
  %esc_carry46 = load i64, ptr %esc_carry, align 4
  %ne47 = icmp ne i64 %esc_carry46, 0
  %ne.i6448 = zext i1 %ne47 to i64
  %cond49 = trunc i64 %ne.i6448 to i1
  br i1 %cond49, label %then50, label %else51

then50:                                           ; preds = %merge44
  store i64 1, ptr %tail_escaped, align 4
  br label %merge52

else51:                                           ; preds = %merge44
  br label %merge52

merge52:                                          ; preds = %else51, %then50
  %ifval53 = phi i64 [ 1, %then50 ], [ 0, %else51 ]
  br label %while.cond54

while.cond54:                                     ; preds = %merge116, %then105, %merge97, %then76, %then64, %merge52
  %offset57 = load i64, ptr %offset, align 4
  %lt = icmp slt i64 %offset57, %call
  %lt.i64 = zext i1 %lt to i64
  %cond58 = trunc i64 %lt.i64 to i1
  br i1 %cond58, label %while.body55, label %while.end56

while.body55:                                     ; preds = %while.cond54
  %input59 = load i64, ptr %input, align 4
  %offset60 = load i64, ptr %offset, align 4
  %call61 = call i64 @__tui_str_byte(i64 %input59, i64 %offset60)
  %tail_escaped62 = load i64, ptr %tail_escaped, align 4
  %cond63 = trunc i64 %tail_escaped62 to i1
  br i1 %cond63, label %then64, label %else65

while.end56:                                      ; preds = %while.cond54
  ret i64 0

then64:                                           ; preds = %while.body55
  store i64 0, ptr %tail_escaped, align 4
  %offset67 = load i64, ptr %offset, align 4
  %add68 = add i64 %offset67, 1
  store i64 %add68, ptr %offset, align 4
  br label %while.cond54

else65:                                           ; preds = %while.body55
  br label %merge66

merge66:                                          ; preds = %else65, %post.cont
  %ifval69 = phi i64 [ 0, %post.cont ], [ 0, %else65 ]
  %eq = icmp eq i64 %call61, 92
  %eq.i64 = zext i1 %eq to i64
  %cond70 = trunc i64 %eq.i64 to i1
  br i1 %cond70, label %then71, label %else72

post.cont:                                        ; No predecessors!
  br label %merge66

then71:                                           ; preds = %merge66
  %in_string74 = load i64, ptr %in_string, align 4
  %cond75 = trunc i64 %in_string74 to i1
  br i1 %cond75, label %then76, label %else77

else72:                                           ; preds = %merge66
  br label %merge73

merge73:                                          ; preds = %else72, %merge78
  %ifval83 = phi i64 [ %ifval82, %merge78 ], [ 0, %else72 ]
  %eq84 = icmp eq i64 %call61, 34
  %eq.i6485 = zext i1 %eq84 to i64
  %cond86 = trunc i64 %eq.i6485 to i1
  br i1 %cond86, label %then87, label %else88

then76:                                           ; preds = %then71
  store i64 1, ptr %tail_escaped, align 4
  %offset79 = load i64, ptr %offset, align 4
  %add80 = add i64 %offset79, 1
  store i64 %add80, ptr %offset, align 4
  br label %while.cond54

else77:                                           ; preds = %then71
  br label %merge78

merge78:                                          ; preds = %else77, %post.cont81
  %ifval82 = phi i64 [ 0, %post.cont81 ], [ 0, %else77 ]
  br label %merge73

post.cont81:                                      ; No predecessors!
  br label %merge78

then87:                                           ; preds = %merge73
  %handle90 = load i64, ptr %handle, align 4
  %offset91 = load i64, ptr %offset, align 4
  %call92 = call i64 @json_simd_append(i64 %handle90, i64 %offset91)
  %in_string93 = load i64, ptr %in_string, align 4
  %cond94 = trunc i64 %in_string93 to i1
  br i1 %cond94, label %then95, label %else96

else88:                                           ; preds = %merge73
  br label %merge89

merge89:                                          ; preds = %else88, %post.cont101
  %ifval102 = phi i64 [ 0, %post.cont101 ], [ 0, %else88 ]
  %in_string103 = load i64, ptr %in_string, align 4
  %cond104 = trunc i64 %in_string103 to i1
  br i1 %cond104, label %then105, label %else106

then95:                                           ; preds = %then87
  store i64 0, ptr %in_string, align 4
  br label %merge97

else96:                                           ; preds = %then87
  store i64 1, ptr %in_string, align 4
  br label %merge97

merge97:                                          ; preds = %else96, %then95
  %ifval98 = phi i64 [ 0, %then95 ], [ 1, %else96 ]
  %offset99 = load i64, ptr %offset, align 4
  %add100 = add i64 %offset99, 1
  store i64 %add100, ptr %offset, align 4
  br label %while.cond54

post.cont101:                                     ; No predecessors!
  br label %merge89

then105:                                          ; preds = %merge89
  %offset108 = load i64, ptr %offset, align 4
  %add109 = add i64 %offset108, 1
  store i64 %add109, ptr %offset, align 4
  br label %while.cond54

else106:                                          ; preds = %merge89
  br label %merge107

merge107:                                         ; preds = %else106, %post.cont110
  %ifval111 = phi i64 [ 0, %post.cont110 ], [ 0, %else106 ]
  %call112 = call i64 @json_is_structural_char(i64 %call61)
  %cond113 = trunc i64 %call112 to i1
  br i1 %cond113, label %then114, label %else115

post.cont110:                                     ; No predecessors!
  br label %merge107

then114:                                          ; preds = %merge107
  %handle117 = load i64, ptr %handle, align 4
  %offset118 = load i64, ptr %offset, align 4
  %call119 = call i64 @json_simd_append(i64 %handle117, i64 %offset118)
  br label %merge116

else115:                                          ; preds = %merge107
  br label %merge116

merge116:                                         ; preds = %else115, %then114
  %ifval120 = phi i64 [ %call119, %then114 ], [ 0, %else115 ]
  %offset121 = load i64, ptr %offset, align 4
  %add122 = add i64 %offset121, 1
  store i64 %add122, ptr %offset, align 4
  br label %while.cond54
}

define internal i64 @json_branchless_chunk(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %offset = alloca i64, align 8
  store i64 %1, ptr %offset, align 4
  %esc_carry = alloca i64, align 8
  store i64 %2, ptr %esc_carry, align 4
  %str_carry = alloca i64, align 8
  store i64 %3, ptr %str_carry, align 4
  %input1 = load i64, ptr %input, align 4
  %offset2 = load i64, ptr %offset, align 4
  %call = call i64 @__simd_json_classify(i64 %input1, i64 %offset2)
  %and = and i64 %call, 65535
  %shr = ashr i64 %call, 16
  %and3 = and i64 %shr, 65535
  %shr4 = ashr i64 %call, 32
  %and5 = and i64 %shr4, 65535
  %esc_carry6 = load i64, ptr %esc_carry, align 4
  %call7 = call i64 @__simd_json_find_escaped(i64 %and5, i64 %esc_carry6)
  %and8 = and i64 %call7, 65535
  %shr9 = ashr i64 %call7, 16
  %and10 = and i64 %shr9, 1
  %xor = xor i64 %and8, 65535
  %and11 = and i64 %xor, 65535
  %and12 = and i64 %and3, %and11
  %call13 = call i64 @__simd_prefix_xor_16(i64 %and12)
  %str_carry14 = load i64, ptr %str_carry, align 4
  %xor15 = xor i64 %call13, %str_carry14
  %and16 = and i64 %xor15, 65535
  %shr17 = ashr i64 %and16, 15
  %and18 = and i64 %shr17, 1
  %new_str_carry = alloca i64, align 8
  store i64 0, ptr %new_str_carry, align 4
  %ne = icmp ne i64 %and18, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  store i64 65535, ptr %new_str_carry, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 65535, %then ], [ 0, %else ]
  %xor19 = xor i64 %and16, 65535
  %and20 = and i64 %xor19, 65535
  %and21 = and i64 %and, %and20
  %or = or i64 %and12, %and21
  %shl = shl i64 %and10, 16
  %new_str_carry22 = load i64, ptr %new_str_carry, align 4
  %and23 = and i64 %new_str_carry22, 65535
  %shl24 = shl i64 %and23, 32
  %or25 = or i64 %or, %shl
  %or26 = or i64 %or25, %shl24
  ret i64 %or26
}

define i64 @json_structural_scan_branchless2x_into(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %handle = alloca i64, align 8
  store i64 %1, ptr %handle, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %offset = alloca i64, align 8
  store i64 0, ptr %offset, align 4
  %esc_carry = alloca i64, align 8
  store i64 0, ptr %esc_carry, align 4
  %str_carry = alloca i64, align 8
  store i64 0, ptr %str_carry, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge, %entry
  %offset2 = load i64, ptr %offset, align 4
  %add = add i64 %offset2, 32
  %le = icmp sle i64 %add, %call
  %le.i64 = zext i1 %le to i64
  %cond = trunc i64 %le.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input3 = load i64, ptr %input, align 4
  %offset4 = load i64, ptr %offset, align 4
  %esc_carry5 = load i64, ptr %esc_carry, align 4
  %str_carry6 = load i64, ptr %str_carry, align 4
  %call7 = call i64 @json_branchless_chunk(i64 %input3, i64 %offset4, i64 %esc_carry5, i64 %str_carry6)
  %and = and i64 %call7, 65535
  %shr = ashr i64 %call7, 16
  %and8 = and i64 %shr, 1
  %shr9 = ashr i64 %call7, 32
  %and10 = and i64 %shr9, 65535
  %offset11 = load i64, ptr %offset, align 4
  %add12 = add i64 %offset11, 16
  %input13 = load i64, ptr %input, align 4
  %call14 = call i64 @json_branchless_chunk(i64 %input13, i64 %add12, i64 %and8, i64 %and10)
  %and15 = and i64 %call14, 65535
  %shr16 = ashr i64 %call14, 16
  %and17 = and i64 %shr16, 1
  store i64 %and17, ptr %esc_carry, align 4
  %shr18 = ashr i64 %call14, 32
  %and19 = and i64 %shr18, 65535
  store i64 %and19, ptr %str_carry, align 4
  %shl = shl i64 %and15, 16
  %or = or i64 %and, %shl
  %ne = icmp ne i64 %or, 0
  %ne.i64 = zext i1 %ne to i64
  %cond20 = trunc i64 %ne.i64 to i1
  br i1 %cond20, label %then, label %else

while.end:                                        ; preds = %while.cond
  %offset26 = load i64, ptr %offset, align 4
  %add27 = add i64 %offset26, 16
  %le28 = icmp sle i64 %add27, %call
  %le.i6429 = zext i1 %le28 to i64
  %cond30 = trunc i64 %le.i6429 to i1
  br i1 %cond30, label %then31, label %else32

then:                                             ; preds = %while.body
  %handle21 = load i64, ptr %handle, align 4
  %offset22 = load i64, ptr %offset, align 4
  %call23 = call i64 @__simd_json_write_positions_32(i64 %handle21, i64 %offset22, i64 %or)
  br label %merge

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call23, %then ], [ 0, %else ]
  %offset24 = load i64, ptr %offset, align 4
  %add25 = add i64 %offset24, 32
  store i64 %add25, ptr %offset, align 4
  br label %while.cond

then31:                                           ; preds = %while.end
  %input34 = load i64, ptr %input, align 4
  %offset35 = load i64, ptr %offset, align 4
  %esc_carry36 = load i64, ptr %esc_carry, align 4
  %str_carry37 = load i64, ptr %str_carry, align 4
  %call38 = call i64 @json_branchless_chunk(i64 %input34, i64 %offset35, i64 %esc_carry36, i64 %str_carry37)
  %and39 = and i64 %call38, 65535
  %shr40 = ashr i64 %call38, 16
  %and41 = and i64 %shr40, 1
  store i64 %and41, ptr %esc_carry, align 4
  %shr42 = ashr i64 %call38, 32
  %and43 = and i64 %shr42, 65535
  store i64 %and43, ptr %str_carry, align 4
  %ne44 = icmp ne i64 %and39, 0
  %ne.i6445 = zext i1 %ne44 to i64
  %cond46 = trunc i64 %ne.i6445 to i1
  br i1 %cond46, label %then47, label %else48

else32:                                           ; preds = %while.end
  br label %merge33

merge33:                                          ; preds = %else32, %merge49
  %ifval56 = phi i64 [ %add55, %merge49 ], [ 0, %else32 ]
  %in_string = alloca i64, align 8
  store i64 0, ptr %in_string, align 4
  %str_carry57 = load i64, ptr %str_carry, align 4
  %ne58 = icmp ne i64 %str_carry57, 0
  %ne.i6459 = zext i1 %ne58 to i64
  %cond60 = trunc i64 %ne.i6459 to i1
  br i1 %cond60, label %then61, label %else62

then47:                                           ; preds = %then31
  %handle50 = load i64, ptr %handle, align 4
  %offset51 = load i64, ptr %offset, align 4
  %call52 = call i64 @__simd_json_write_positions(i64 %handle50, i64 %offset51, i64 %and39)
  br label %merge49

else48:                                           ; preds = %then31
  br label %merge49

merge49:                                          ; preds = %else48, %then47
  %ifval53 = phi i64 [ %call52, %then47 ], [ 0, %else48 ]
  %offset54 = load i64, ptr %offset, align 4
  %add55 = add i64 %offset54, 16
  store i64 %add55, ptr %offset, align 4
  br label %merge33

then61:                                           ; preds = %merge33
  store i64 1, ptr %in_string, align 4
  br label %merge63

else62:                                           ; preds = %merge33
  br label %merge63

merge63:                                          ; preds = %else62, %then61
  %ifval64 = phi i64 [ 1, %then61 ], [ 0, %else62 ]
  %tail_escaped = alloca i64, align 8
  store i64 0, ptr %tail_escaped, align 4
  %esc_carry65 = load i64, ptr %esc_carry, align 4
  %ne66 = icmp ne i64 %esc_carry65, 0
  %ne.i6467 = zext i1 %ne66 to i64
  %cond68 = trunc i64 %ne.i6467 to i1
  br i1 %cond68, label %then69, label %else70

then69:                                           ; preds = %merge63
  store i64 1, ptr %tail_escaped, align 4
  br label %merge71

else70:                                           ; preds = %merge63
  br label %merge71

merge71:                                          ; preds = %else70, %then69
  %ifval72 = phi i64 [ 1, %then69 ], [ 0, %else70 ]
  br label %while.cond73

while.cond73:                                     ; preds = %merge135, %then124, %merge116, %then95, %then83, %merge71
  %offset76 = load i64, ptr %offset, align 4
  %lt = icmp slt i64 %offset76, %call
  %lt.i64 = zext i1 %lt to i64
  %cond77 = trunc i64 %lt.i64 to i1
  br i1 %cond77, label %while.body74, label %while.end75

while.body74:                                     ; preds = %while.cond73
  %input78 = load i64, ptr %input, align 4
  %offset79 = load i64, ptr %offset, align 4
  %call80 = call i64 @__tui_str_byte(i64 %input78, i64 %offset79)
  %tail_escaped81 = load i64, ptr %tail_escaped, align 4
  %cond82 = trunc i64 %tail_escaped81 to i1
  br i1 %cond82, label %then83, label %else84

while.end75:                                      ; preds = %while.cond73
  ret i64 0

then83:                                           ; preds = %while.body74
  store i64 0, ptr %tail_escaped, align 4
  %offset86 = load i64, ptr %offset, align 4
  %add87 = add i64 %offset86, 1
  store i64 %add87, ptr %offset, align 4
  br label %while.cond73

else84:                                           ; preds = %while.body74
  br label %merge85

merge85:                                          ; preds = %else84, %post.cont
  %ifval88 = phi i64 [ 0, %post.cont ], [ 0, %else84 ]
  %eq = icmp eq i64 %call80, 92
  %eq.i64 = zext i1 %eq to i64
  %cond89 = trunc i64 %eq.i64 to i1
  br i1 %cond89, label %then90, label %else91

post.cont:                                        ; No predecessors!
  br label %merge85

then90:                                           ; preds = %merge85
  %in_string93 = load i64, ptr %in_string, align 4
  %cond94 = trunc i64 %in_string93 to i1
  br i1 %cond94, label %then95, label %else96

else91:                                           ; preds = %merge85
  br label %merge92

merge92:                                          ; preds = %else91, %merge97
  %ifval102 = phi i64 [ %ifval101, %merge97 ], [ 0, %else91 ]
  %eq103 = icmp eq i64 %call80, 34
  %eq.i64104 = zext i1 %eq103 to i64
  %cond105 = trunc i64 %eq.i64104 to i1
  br i1 %cond105, label %then106, label %else107

then95:                                           ; preds = %then90
  store i64 1, ptr %tail_escaped, align 4
  %offset98 = load i64, ptr %offset, align 4
  %add99 = add i64 %offset98, 1
  store i64 %add99, ptr %offset, align 4
  br label %while.cond73

else96:                                           ; preds = %then90
  br label %merge97

merge97:                                          ; preds = %else96, %post.cont100
  %ifval101 = phi i64 [ 0, %post.cont100 ], [ 0, %else96 ]
  br label %merge92

post.cont100:                                     ; No predecessors!
  br label %merge97

then106:                                          ; preds = %merge92
  %handle109 = load i64, ptr %handle, align 4
  %offset110 = load i64, ptr %offset, align 4
  %call111 = call i64 @json_simd_append(i64 %handle109, i64 %offset110)
  %in_string112 = load i64, ptr %in_string, align 4
  %cond113 = trunc i64 %in_string112 to i1
  br i1 %cond113, label %then114, label %else115

else107:                                          ; preds = %merge92
  br label %merge108

merge108:                                         ; preds = %else107, %post.cont120
  %ifval121 = phi i64 [ 0, %post.cont120 ], [ 0, %else107 ]
  %in_string122 = load i64, ptr %in_string, align 4
  %cond123 = trunc i64 %in_string122 to i1
  br i1 %cond123, label %then124, label %else125

then114:                                          ; preds = %then106
  store i64 0, ptr %in_string, align 4
  br label %merge116

else115:                                          ; preds = %then106
  store i64 1, ptr %in_string, align 4
  br label %merge116

merge116:                                         ; preds = %else115, %then114
  %ifval117 = phi i64 [ 0, %then114 ], [ 1, %else115 ]
  %offset118 = load i64, ptr %offset, align 4
  %add119 = add i64 %offset118, 1
  store i64 %add119, ptr %offset, align 4
  br label %while.cond73

post.cont120:                                     ; No predecessors!
  br label %merge108

then124:                                          ; preds = %merge108
  %offset127 = load i64, ptr %offset, align 4
  %add128 = add i64 %offset127, 1
  store i64 %add128, ptr %offset, align 4
  br label %while.cond73

else125:                                          ; preds = %merge108
  br label %merge126

merge126:                                         ; preds = %else125, %post.cont129
  %ifval130 = phi i64 [ 0, %post.cont129 ], [ 0, %else125 ]
  %call131 = call i64 @json_is_structural_char(i64 %call80)
  %cond132 = trunc i64 %call131 to i1
  br i1 %cond132, label %then133, label %else134

post.cont129:                                     ; No predecessors!
  br label %merge126

then133:                                          ; preds = %merge126
  %handle136 = load i64, ptr %handle, align 4
  %offset137 = load i64, ptr %offset, align 4
  %call138 = call i64 @json_simd_append(i64 %handle136, i64 %offset137)
  br label %merge135

else134:                                          ; preds = %merge126
  br label %merge135

merge135:                                         ; preds = %else134, %then133
  %ifval139 = phi i64 [ %call138, %then133 ], [ 0, %else134 ]
  %offset140 = load i64, ptr %offset, align 4
  %add141 = add i64 %offset140, 1
  store i64 %add141, ptr %offset, align 4
  br label %while.cond73
}
