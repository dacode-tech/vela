; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/tier2/structural.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/tier2/structural.vl"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @println(i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @__tui_buf_store(i64, i64, i64)

declare i64 @__tui_buf_load(i64, i64)

declare i64 @__tui_str_byte(i64, i64)

declare i64 @strlen(i64)

declare i64 @__json_si_get_pos(i64, i64)

declare i64 @__json_si_append_pos(i64, i64)

define i64 @json_structural_new(i64 %0) {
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

define i64 @json_is_structural_char(i64 %0) {
entry:
  %ch = alloca i64, align 8
  store i64 %0, ptr %ch, align 4
  %ch1 = load i64, ptr %ch, align 4
  %eq = icmp eq i64 %ch1, 91
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 1

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 4
  %eq3 = icmp eq i64 %ch2, 93
  %eq.i644 = zext i1 %eq3 to i64
  %cond5 = trunc i64 %eq.i644 to i1
  br i1 %cond5, label %then6, label %else7

then6:                                            ; preds = %merge
  ret i64 1

else7:                                            ; preds = %merge
  br label %merge8

merge8:                                           ; preds = %else7
  %ch9 = load i64, ptr %ch, align 4
  %eq10 = icmp eq i64 %ch9, 123
  %eq.i6411 = zext i1 %eq10 to i64
  %cond12 = trunc i64 %eq.i6411 to i1
  br i1 %cond12, label %then13, label %else14

then13:                                           ; preds = %merge8
  ret i64 1

else14:                                           ; preds = %merge8
  br label %merge15

merge15:                                          ; preds = %else14
  %ch16 = load i64, ptr %ch, align 4
  %eq17 = icmp eq i64 %ch16, 125
  %eq.i6418 = zext i1 %eq17 to i64
  %cond19 = trunc i64 %eq.i6418 to i1
  br i1 %cond19, label %then20, label %else21

then20:                                           ; preds = %merge15
  ret i64 1

else21:                                           ; preds = %merge15
  br label %merge22

merge22:                                          ; preds = %else21
  %ch23 = load i64, ptr %ch, align 4
  %eq24 = icmp eq i64 %ch23, 58
  %eq.i6425 = zext i1 %eq24 to i64
  %cond26 = trunc i64 %eq.i6425 to i1
  br i1 %cond26, label %then27, label %else28

then27:                                           ; preds = %merge22
  ret i64 1

else28:                                           ; preds = %merge22
  br label %merge29

merge29:                                          ; preds = %else28
  %ch30 = load i64, ptr %ch, align 4
  %eq31 = icmp eq i64 %ch30, 44
  %eq.i6432 = zext i1 %eq31 to i64
  %cond33 = trunc i64 %eq.i6432 to i1
  br i1 %cond33, label %then34, label %else35

then34:                                           ; preds = %merge29
  ret i64 1

else35:                                           ; preds = %merge29
  br label %merge36

merge36:                                          ; preds = %else35
  %ch37 = load i64, ptr %ch, align 4
  %eq38 = icmp eq i64 %ch37, 34
  %eq.i6439 = zext i1 %eq38 to i64
  %cond40 = trunc i64 %eq.i6439 to i1
  br i1 %cond40, label %then41, label %else42

then41:                                           ; preds = %merge36
  ret i64 1

else42:                                           ; preds = %merge36
  br label %merge43

merge43:                                          ; preds = %else42
  ret i64 0
}

define internal i64 @json_structural_append(i64 %0, i64 %1) {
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

define i64 @json_structural_reset(i64 %0) {
entry:
  %handle = alloca i64, align 8
  store i64 %0, ptr %handle, align 4
  %handle1 = load i64, ptr %handle, align 4
  %call = call i64 @__tui_buf_store(i64 %handle1, i64 0, i64 0)
  ret i64 0
}

define i64 @json_structural_scan_into(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %handle = alloca i64, align 8
  store i64 %1, ptr %handle, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  %in_string = alloca i64, align 8
  store i64 0, ptr %in_string, align 4
  %escaped = alloca i64, align 8
  store i64 0, ptr %escaped, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge55, %then44, %merge36, %then15, %then, %entry
  %i2 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i2, %call
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input3 = load i64, ptr %input, align 4
  %i4 = load i64, ptr %i, align 4
  %call5 = call i64 @__tui_str_byte(i64 %input3, i64 %i4)
  %escaped6 = load i64, ptr %escaped, align 4
  %cond7 = trunc i64 %escaped6 to i1
  br i1 %cond7, label %then, label %else

while.end:                                        ; preds = %while.cond
  ret i64 0

then:                                             ; preds = %while.body
  store i64 0, ptr %escaped, align 4
  %i8 = load i64, ptr %i, align 4
  %add = add i64 %i8, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ]
  %eq = icmp eq i64 %call5, 92
  %eq.i64 = zext i1 %eq to i64
  %cond9 = trunc i64 %eq.i64 to i1
  br i1 %cond9, label %then10, label %else11

post.cont:                                        ; No predecessors!
  br label %merge

then10:                                           ; preds = %merge
  %in_string13 = load i64, ptr %in_string, align 4
  %cond14 = trunc i64 %in_string13 to i1
  br i1 %cond14, label %then15, label %else16

else11:                                           ; preds = %merge
  br label %merge12

merge12:                                          ; preds = %else11, %merge17
  %ifval22 = phi i64 [ %ifval21, %merge17 ], [ 0, %else11 ]
  %eq23 = icmp eq i64 %call5, 34
  %eq.i6424 = zext i1 %eq23 to i64
  %cond25 = trunc i64 %eq.i6424 to i1
  br i1 %cond25, label %then26, label %else27

then15:                                           ; preds = %then10
  store i64 1, ptr %escaped, align 4
  %i18 = load i64, ptr %i, align 4
  %add19 = add i64 %i18, 1
  store i64 %add19, ptr %i, align 4
  br label %while.cond

else16:                                           ; preds = %then10
  br label %merge17

merge17:                                          ; preds = %else16, %post.cont20
  %ifval21 = phi i64 [ 0, %post.cont20 ], [ 0, %else16 ]
  br label %merge12

post.cont20:                                      ; No predecessors!
  br label %merge17

then26:                                           ; preds = %merge12
  %handle29 = load i64, ptr %handle, align 4
  %i30 = load i64, ptr %i, align 4
  %call31 = call i64 @json_structural_append(i64 %handle29, i64 %i30)
  %in_string32 = load i64, ptr %in_string, align 4
  %cond33 = trunc i64 %in_string32 to i1
  br i1 %cond33, label %then34, label %else35

else27:                                           ; preds = %merge12
  br label %merge28

merge28:                                          ; preds = %else27, %post.cont40
  %ifval41 = phi i64 [ 0, %post.cont40 ], [ 0, %else27 ]
  %in_string42 = load i64, ptr %in_string, align 4
  %cond43 = trunc i64 %in_string42 to i1
  br i1 %cond43, label %then44, label %else45

then34:                                           ; preds = %then26
  store i64 0, ptr %in_string, align 4
  br label %merge36

else35:                                           ; preds = %then26
  store i64 1, ptr %in_string, align 4
  br label %merge36

merge36:                                          ; preds = %else35, %then34
  %ifval37 = phi i64 [ 0, %then34 ], [ 1, %else35 ]
  %i38 = load i64, ptr %i, align 4
  %add39 = add i64 %i38, 1
  store i64 %add39, ptr %i, align 4
  br label %while.cond

post.cont40:                                      ; No predecessors!
  br label %merge28

then44:                                           ; preds = %merge28
  %i47 = load i64, ptr %i, align 4
  %add48 = add i64 %i47, 1
  store i64 %add48, ptr %i, align 4
  br label %while.cond

else45:                                           ; preds = %merge28
  br label %merge46

merge46:                                          ; preds = %else45, %post.cont49
  %ifval50 = phi i64 [ 0, %post.cont49 ], [ 0, %else45 ]
  %call51 = call i64 @json_is_structural_char(i64 %call5)
  %cond52 = trunc i64 %call51 to i1
  br i1 %cond52, label %then53, label %else54

post.cont49:                                      ; No predecessors!
  br label %merge46

then53:                                           ; preds = %merge46
  %handle56 = load i64, ptr %handle, align 4
  %i57 = load i64, ptr %i, align 4
  %call58 = call i64 @json_structural_append(i64 %handle56, i64 %i57)
  br label %merge55

else54:                                           ; preds = %merge46
  br label %merge55

merge55:                                          ; preds = %else54, %then53
  %ifval59 = phi i64 [ %call58, %then53 ], [ 0, %else54 ]
  %i60 = load i64, ptr %i, align 4
  %add61 = add i64 %i60, 1
  store i64 %add61, ptr %i, align 4
  br label %while.cond
}

define i64 @json_structural_scan(i64 %0) {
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
  %call2 = call i64 @json_structural_new(i64 64)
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
  %call11 = call i64 @json_structural_new(i64 %cap10)
  %input12 = load i64, ptr %input, align 4
  %call13 = call i64 @json_structural_scan_into(i64 %input12, i64 %call11)
  ret i64 %call11
}

define i64 @json_structural_count(i64 %0) {
entry:
  %handle = alloca i64, align 8
  store i64 %0, ptr %handle, align 4
  %handle1 = load i64, ptr %handle, align 4
  %call = call i64 @__tui_buf_load(i64 %handle1, i64 0)
  ret i64 %call
}

define i64 @json_structural_get(i64 %0, i64 %1) {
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

define i64 @json_structural_char_at(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %handle = alloca i64, align 8
  store i64 %1, ptr %handle, align 4
  %idx = alloca i64, align 8
  store i64 %2, ptr %idx, align 4
  %handle1 = load i64, ptr %handle, align 4
  %idx2 = load i64, ptr %idx, align 4
  %call = call i64 @json_structural_get(i64 %handle1, i64 %idx2)
  %input3 = load i64, ptr %input, align 4
  %call4 = call i64 @__tui_str_byte(i64 %input3, i64 %call)
  ret i64 %call4
}

define i64 @json_structural_valid(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %handle = alloca i64, align 8
  store i64 %1, ptr %handle, align 4
  %handle1 = load i64, ptr %handle, align 4
  %call = call i64 @json_structural_count(i64 %handle1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 1

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %mul = mul i64 %call, 8
  %call2 = call i64 @__vela_page_alloc(i64 %mul)
  %depth = alloca i64, align 8
  store i64 0, ptr %depth, align 4
  %quote_count = alloca i64, align 8
  store i64 0, ptr %quote_count, align 4
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge68, %merge
  %i3 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i3, %call
  %lt.i64 = zext i1 %lt to i64
  %cond4 = trunc i64 %lt.i64 to i1
  br i1 %cond4, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input5 = load i64, ptr %input, align 4
  %handle6 = load i64, ptr %handle, align 4
  %i7 = load i64, ptr %i, align 4
  %call8 = call i64 @json_structural_char_at(i64 %input5, i64 %handle6, i64 %i7)
  %eq9 = icmp eq i64 %call8, 34
  %eq.i6410 = zext i1 %eq9 to i64
  %cond11 = trunc i64 %eq.i6410 to i1
  br i1 %cond11, label %then12, label %else13

while.end:                                        ; preds = %while.cond
  %quote_count91 = load i64, ptr %quote_count, align 4
  %quote_count92 = load i64, ptr %quote_count, align 4
  %div = sdiv i64 %quote_count92, 2
  %mul93 = mul i64 %div, 2
  %sub94 = sub i64 %quote_count91, %mul93
  %ne95 = icmp ne i64 %sub94, 0
  %ne.i6496 = zext i1 %ne95 to i64
  %cond97 = trunc i64 %ne.i6496 to i1
  br i1 %cond97, label %then98, label %else99

then12:                                           ; preds = %while.body
  %quote_count15 = load i64, ptr %quote_count, align 4
  %add = add i64 %quote_count15, 1
  store i64 %add, ptr %quote_count, align 4
  br label %merge14

else13:                                           ; preds = %while.body
  br label %merge14

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %add, %then12 ], [ 0, %else13 ]
  %eq16 = icmp eq i64 %call8, 91
  %eq.i6417 = zext i1 %eq16 to i64
  %cond18 = trunc i64 %eq.i6417 to i1
  br i1 %cond18, label %then19, label %else20

then19:                                           ; preds = %merge14
  %depth22 = load i64, ptr %depth, align 4
  %mul23 = mul i64 %depth22, 8
  %call24 = call i64 @__tui_buf_store(i64 %call2, i64 %mul23, i64 91)
  %depth25 = load i64, ptr %depth, align 4
  %add26 = add i64 %depth25, 1
  store i64 %add26, ptr %depth, align 4
  br label %merge21

else20:                                           ; preds = %merge14
  br label %merge21

merge21:                                          ; preds = %else20, %then19
  %ifval27 = phi i64 [ %add26, %then19 ], [ 0, %else20 ]
  %eq28 = icmp eq i64 %call8, 123
  %eq.i6429 = zext i1 %eq28 to i64
  %cond30 = trunc i64 %eq.i6429 to i1
  br i1 %cond30, label %then31, label %else32

then31:                                           ; preds = %merge21
  %depth34 = load i64, ptr %depth, align 4
  %mul35 = mul i64 %depth34, 8
  %call36 = call i64 @__tui_buf_store(i64 %call2, i64 %mul35, i64 123)
  %depth37 = load i64, ptr %depth, align 4
  %add38 = add i64 %depth37, 1
  store i64 %add38, ptr %depth, align 4
  br label %merge33

else32:                                           ; preds = %merge21
  br label %merge33

merge33:                                          ; preds = %else32, %then31
  %ifval39 = phi i64 [ %add38, %then31 ], [ 0, %else32 ]
  %eq40 = icmp eq i64 %call8, 93
  %eq.i6441 = zext i1 %eq40 to i64
  %cond42 = trunc i64 %eq.i6441 to i1
  br i1 %cond42, label %then43, label %else44

then43:                                           ; preds = %merge33
  %depth46 = load i64, ptr %depth, align 4
  %lt47 = icmp slt i64 %depth46, 1
  %lt.i6448 = zext i1 %lt47 to i64
  %cond49 = trunc i64 %lt.i6448 to i1
  br i1 %cond49, label %then50, label %else51

else44:                                           ; preds = %merge33
  br label %merge45

merge45:                                          ; preds = %else44, %merge59
  %ifval62 = phi i64 [ %sub61, %merge59 ], [ 0, %else44 ]
  %eq63 = icmp eq i64 %call8, 125
  %eq.i6464 = zext i1 %eq63 to i64
  %cond65 = trunc i64 %eq.i6464 to i1
  br i1 %cond65, label %then66, label %else67

then50:                                           ; preds = %then43
  ret i64 0

else51:                                           ; preds = %then43
  br label %merge52

merge52:                                          ; preds = %else51
  %depth53 = load i64, ptr %depth, align 4
  %sub = sub i64 %depth53, 1
  %mul54 = mul i64 %sub, 8
  %call55 = call i64 @__tui_buf_load(i64 %call2, i64 %mul54)
  %ne = icmp ne i64 %call55, 91
  %ne.i64 = zext i1 %ne to i64
  %cond56 = trunc i64 %ne.i64 to i1
  br i1 %cond56, label %then57, label %else58

then57:                                           ; preds = %merge52
  ret i64 0

else58:                                           ; preds = %merge52
  br label %merge59

merge59:                                          ; preds = %else58
  %depth60 = load i64, ptr %depth, align 4
  %sub61 = sub i64 %depth60, 1
  store i64 %sub61, ptr %depth, align 4
  br label %merge45

then66:                                           ; preds = %merge45
  %depth69 = load i64, ptr %depth, align 4
  %lt70 = icmp slt i64 %depth69, 1
  %lt.i6471 = zext i1 %lt70 to i64
  %cond72 = trunc i64 %lt.i6471 to i1
  br i1 %cond72, label %then73, label %else74

else67:                                           ; preds = %merge45
  br label %merge68

merge68:                                          ; preds = %else67, %merge85
  %ifval88 = phi i64 [ %sub87, %merge85 ], [ 0, %else67 ]
  %i89 = load i64, ptr %i, align 4
  %add90 = add i64 %i89, 1
  store i64 %add90, ptr %i, align 4
  br label %while.cond

then73:                                           ; preds = %then66
  ret i64 0

else74:                                           ; preds = %then66
  br label %merge75

merge75:                                          ; preds = %else74
  %depth76 = load i64, ptr %depth, align 4
  %sub77 = sub i64 %depth76, 1
  %mul78 = mul i64 %sub77, 8
  %call79 = call i64 @__tui_buf_load(i64 %call2, i64 %mul78)
  %ne80 = icmp ne i64 %call79, 123
  %ne.i6481 = zext i1 %ne80 to i64
  %cond82 = trunc i64 %ne.i6481 to i1
  br i1 %cond82, label %then83, label %else84

then83:                                           ; preds = %merge75
  ret i64 0

else84:                                           ; preds = %merge75
  br label %merge85

merge85:                                          ; preds = %else84
  %depth86 = load i64, ptr %depth, align 4
  %sub87 = sub i64 %depth86, 1
  store i64 %sub87, ptr %depth, align 4
  br label %merge68

then98:                                           ; preds = %while.end
  ret i64 0

else99:                                           ; preds = %while.end
  br label %merge100

merge100:                                         ; preds = %else99
  %depth101 = load i64, ptr %depth, align 4
  %ne102 = icmp ne i64 %depth101, 0
  %ne.i64103 = zext i1 %ne102 to i64
  %cond104 = trunc i64 %ne.i64103 to i1
  br i1 %cond104, label %then105, label %else106

then105:                                          ; preds = %merge100
  ret i64 0

else106:                                          ; preds = %merge100
  br label %merge107

merge107:                                         ; preds = %else106
  ret i64 1
}
