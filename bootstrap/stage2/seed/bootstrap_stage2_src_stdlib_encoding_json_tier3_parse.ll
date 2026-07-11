; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/tier3/parse.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/tier3/parse.vl"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.2 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"object\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"array\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.5 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"number\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"number\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"object\00" }>
@.vstr.18 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"array\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"number\00" }>
@.vstr.21 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.35 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.38 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.41 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"[]\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.48 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>

declare i64 @println(i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @__tui_buf_store(i64, i64, i64)

declare i64 @__tui_buf_load(i64, i64)

declare i64 @__tui_str_byte(i64, i64)

declare i64 @strlen(i64)

declare i64 @json_is_whitespace(i64)

declare i64 @json_skip_whitespace(i64, i64)

declare i64 @json_is_valid_escape(i64)

declare i64 @json_dq_char()

declare i64 @json_bs_char()

declare i64 @json_skip_string(i64, i64)

declare i64 @json_skip_number(i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @json_cat(i64, i64)

declare i64 @fmt_newline_str()

declare i64 @fmt_cr_str()

declare i64 @fmt_tab_str()

declare i64 @fmt_backslash_str()

declare i64 @fmt_fslash_str()

define internal i64 @T_NULL() {
entry:
  ret i64 0
}

define internal i64 @T_BOOL() {
entry:
  ret i64 1
}

define internal i64 @T_NUMBER() {
entry:
  ret i64 2
}

define internal i64 @T_STRING() {
entry:
  ret i64 3
}

define internal i64 @T_ARRAY() {
entry:
  ret i64 4
}

define internal i64 @T_OBJECT() {
entry:
  ret i64 5
}

define internal i64 @T_KEY() {
entry:
  ret i64 6
}

define internal i64 @POOL_HEADER() {
entry:
  ret i64 32
}

define internal i64 @NODE_SIZE() {
entry:
  ret i64 16
}

define internal i64 @make_tag(i64 %0, i64 %1) {
entry:
  %typ = alloca i64, align 8
  store i64 %0, ptr %typ, align 4
  %aux = alloca i64, align 8
  store i64 %1, ptr %aux, align 4
  %aux1 = load i64, ptr %aux, align 4
  %mul = mul i64 %aux1, 256
  %typ2 = load i64, ptr %typ, align 4
  %add = add i64 %mul, %typ2
  ret i64 %add
}

define internal i64 @tag_type(i64 %0) {
entry:
  %tag = alloca i64, align 8
  store i64 %0, ptr %tag, align 4
  %tag1 = load i64, ptr %tag, align 4
  %rem = srem i64 %tag1, 256
  ret i64 %rem
}

define internal i64 @tag_aux(i64 %0) {
entry:
  %tag = alloca i64, align 8
  store i64 %0, ptr %tag, align 4
  %tag1 = load i64, ptr %tag, align 4
  %div = sdiv i64 %tag1, 256
  ret i64 %div
}

define internal i64 @pool_alloc(i64 %0) {
entry:
  %capacity = alloca i64, align 8
  store i64 %0, ptr %capacity, align 4
  %call = call i64 @POOL_HEADER()
  %capacity1 = load i64, ptr %capacity, align 4
  %call2 = call i64 @NODE_SIZE()
  %mul = mul i64 %capacity1, %call2
  %add = add i64 %call, %mul
  %call3 = call i64 @__vela_page_alloc(i64 %add)
  %call4 = call i64 @__tui_buf_store(i64 %call3, i64 0, i64 0)
  %capacity5 = load i64, ptr %capacity, align 4
  %call6 = call i64 @__tui_buf_store(i64 %call3, i64 8, i64 %capacity5)
  %call7 = call i64 @__tui_buf_store(i64 %call3, i64 16, i64 0)
  %call8 = call i64 @__tui_buf_store(i64 %call3, i64 24, i64 0)
  ret i64 %call3
}

define internal i64 @pool_count(i64 %0) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %pool1 = load i64, ptr %pool, align 4
  %call = call i64 @__tui_buf_load(i64 %pool1, i64 0)
  ret i64 %call
}

define internal i64 @pool_push(i64 %0, i64 %1, i64 %2) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %tag = alloca i64, align 8
  store i64 %1, ptr %tag, align 4
  %payload = alloca i64, align 8
  store i64 %2, ptr %payload, align 4
  %pool1 = load i64, ptr %pool, align 4
  %call = call i64 @__tui_buf_load(i64 %pool1, i64 0)
  %call2 = call i64 @POOL_HEADER()
  %call3 = call i64 @NODE_SIZE()
  %mul = mul i64 %call, %call3
  %add = add i64 %call2, %mul
  %pool4 = load i64, ptr %pool, align 4
  %tag5 = load i64, ptr %tag, align 4
  %call6 = call i64 @__tui_buf_store(i64 %pool4, i64 %add, i64 %tag5)
  %pool7 = load i64, ptr %pool, align 4
  %add8 = add i64 %add, 8
  %payload9 = load i64, ptr %payload, align 4
  %call10 = call i64 @__tui_buf_store(i64 %pool7, i64 %add8, i64 %payload9)
  %pool11 = load i64, ptr %pool, align 4
  %add12 = add i64 %call, 1
  %call13 = call i64 @__tui_buf_store(i64 %pool11, i64 0, i64 %add12)
  ret i64 %call
}

define internal i64 @pool_tag(i64 %0, i64 %1) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %call = call i64 @POOL_HEADER()
  %idx1 = load i64, ptr %idx, align 4
  %call2 = call i64 @NODE_SIZE()
  %mul = mul i64 %idx1, %call2
  %add = add i64 %call, %mul
  %pool3 = load i64, ptr %pool, align 4
  %call4 = call i64 @__tui_buf_load(i64 %pool3, i64 %add)
  ret i64 %call4
}

define internal i64 @pool_payload(i64 %0, i64 %1) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %call = call i64 @POOL_HEADER()
  %idx1 = load i64, ptr %idx, align 4
  %call2 = call i64 @NODE_SIZE()
  %mul = mul i64 %idx1, %call2
  %add = add i64 %call, %mul
  %pool3 = load i64, ptr %pool, align 4
  %add4 = add i64 %add, 8
  %call5 = call i64 @__tui_buf_load(i64 %pool3, i64 %add4)
  ret i64 %call5
}

define internal i64 @pool_set_tag(i64 %0, i64 %1, i64 %2) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %tag = alloca i64, align 8
  store i64 %2, ptr %tag, align 4
  %call = call i64 @POOL_HEADER()
  %idx1 = load i64, ptr %idx, align 4
  %call2 = call i64 @NODE_SIZE()
  %mul = mul i64 %idx1, %call2
  %add = add i64 %call, %mul
  %pool3 = load i64, ptr %pool, align 4
  %tag4 = load i64, ptr %tag, align 4
  %call5 = call i64 @__tui_buf_store(i64 %pool3, i64 %add, i64 %tag4)
  ret i64 0
}

define internal i64 @pool_set_payload(i64 %0, i64 %1, i64 %2) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %payload = alloca i64, align 8
  store i64 %2, ptr %payload, align 4
  %call = call i64 @POOL_HEADER()
  %idx1 = load i64, ptr %idx, align 4
  %call2 = call i64 @NODE_SIZE()
  %mul = mul i64 %idx1, %call2
  %add = add i64 %call, %mul
  %pool3 = load i64, ptr %pool, align 4
  %add4 = add i64 %add, 8
  %payload5 = load i64, ptr %payload, align 4
  %call6 = call i64 @__tui_buf_store(i64 %pool3, i64 %add4, i64 %payload5)
  ret i64 0
}

define internal i64 @parse_value(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 4
  %pool = alloca i64, align 8
  store i64 %2, ptr %pool, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %p = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %pos3 = load i64, ptr %pos, align 4
  %call4 = call i64 @json_skip_whitespace(i64 %input2, i64 %pos3)
  store i64 %call4, ptr %p, align 4
  %p5 = load i64, ptr %p, align 4
  %ge = icmp sge i64 %p5, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %pool6 = load i64, ptr %pool, align 4
  %call7 = call i64 @T_NULL()
  %call8 = call i64 @make_tag(i64 %call7, i64 0)
  %call9 = call i64 @pool_push(i64 %pool6, i64 %call8, i64 0)
  %p10 = load i64, ptr %p, align 4
  ret i64 %p10

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input11 = load i64, ptr %input, align 4
  %p12 = load i64, ptr %p, align 4
  %call13 = call i64 @__tui_str_byte(i64 %input11, i64 %p12)
  %eq = icmp eq i64 %call13, 34
  %eq.i64 = zext i1 %eq to i64
  %cond14 = trunc i64 %eq.i64 to i1
  br i1 %cond14, label %then15, label %else16

then15:                                           ; preds = %merge
  %p18 = load i64, ptr %p, align 4
  %add = add i64 %p18, 1
  %input19 = load i64, ptr %input, align 4
  %p20 = load i64, ptr %p, align 4
  %call21 = call i64 @json_skip_string(i64 %input19, i64 %p20)
  %sub = sub i64 %call21, %add
  %sub22 = sub i64 %sub, 1
  %pool23 = load i64, ptr %pool, align 4
  %call24 = call i64 @T_STRING()
  %call25 = call i64 @make_tag(i64 %call24, i64 %sub22)
  %call26 = call i64 @pool_push(i64 %pool23, i64 %call25, i64 %add)
  ret i64 %call21

else16:                                           ; preds = %merge
  br label %merge17

merge17:                                          ; preds = %else16
  %eq27 = icmp eq i64 %call13, 123
  %eq.i6428 = zext i1 %eq27 to i64
  %cond29 = trunc i64 %eq.i6428 to i1
  br i1 %cond29, label %then30, label %else31

then30:                                           ; preds = %merge17
  %input33 = load i64, ptr %input, align 4
  %p34 = load i64, ptr %p, align 4
  %pool35 = load i64, ptr %pool, align 4
  %call36 = call i64 @parse_object(i64 %input33, i64 %p34, i64 %pool35)
  ret i64 %call36

else31:                                           ; preds = %merge17
  br label %merge32

merge32:                                          ; preds = %else31
  %eq37 = icmp eq i64 %call13, 91
  %eq.i6438 = zext i1 %eq37 to i64
  %cond39 = trunc i64 %eq.i6438 to i1
  br i1 %cond39, label %then40, label %else41

then40:                                           ; preds = %merge32
  %input43 = load i64, ptr %input, align 4
  %p44 = load i64, ptr %p, align 4
  %pool45 = load i64, ptr %pool, align 4
  %call46 = call i64 @parse_array(i64 %input43, i64 %p44, i64 %pool45)
  ret i64 %call46

else41:                                           ; preds = %merge32
  br label %merge42

merge42:                                          ; preds = %else41
  %eq47 = icmp eq i64 %call13, 116
  %eq.i6448 = zext i1 %eq47 to i64
  %and.l = trunc i64 %eq.i6448 to i1
  br i1 %and.l, label %and.rhs, label %and.merge

and.rhs:                                          ; preds = %merge42
  %p49 = load i64, ptr %p, align 4
  %add50 = add i64 %p49, 4
  %le = icmp sle i64 %add50, %call
  %le.i64 = zext i1 %le to i64
  %and.r = trunc i64 %le.i64 to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %merge42
  %and = phi i64 [ 0, %merge42 ], [ %le.i64, %and.rhs ]
  %cond51 = trunc i64 %and to i1
  br i1 %cond51, label %then52, label %else53

then52:                                           ; preds = %and.merge
  %input55 = load i64, ptr %input, align 4
  %p56 = load i64, ptr %p, align 4
  %add57 = add i64 %p56, 1
  %call58 = call i64 @__tui_str_byte(i64 %input55, i64 %add57)
  %eq59 = icmp eq i64 %call58, 114
  %eq.i6460 = zext i1 %eq59 to i64
  %and.l61 = trunc i64 %eq.i6460 to i1
  br i1 %and.l61, label %and.rhs62, label %and.merge63

else53:                                           ; preds = %and.merge
  br label %merge54

merge54:                                          ; preds = %else53, %merge86
  %ifval = phi i64 [ 0, %merge86 ], [ 0, %else53 ]
  %eq93 = icmp eq i64 %call13, 102
  %eq.i6494 = zext i1 %eq93 to i64
  %and.l95 = trunc i64 %eq.i6494 to i1
  br i1 %and.l95, label %and.rhs96, label %and.merge97

and.rhs62:                                        ; preds = %then52
  %input64 = load i64, ptr %input, align 4
  %p65 = load i64, ptr %p, align 4
  %add66 = add i64 %p65, 2
  %call67 = call i64 @__tui_str_byte(i64 %input64, i64 %add66)
  %eq68 = icmp eq i64 %call67, 117
  %eq.i6469 = zext i1 %eq68 to i64
  %and.r70 = trunc i64 %eq.i6469 to i1
  br label %and.merge63

and.merge63:                                      ; preds = %and.rhs62, %then52
  %and71 = phi i64 [ 0, %then52 ], [ %eq.i6469, %and.rhs62 ]
  %and.l72 = trunc i64 %and71 to i1
  br i1 %and.l72, label %and.rhs73, label %and.merge74

and.rhs73:                                        ; preds = %and.merge63
  %input75 = load i64, ptr %input, align 4
  %p76 = load i64, ptr %p, align 4
  %add77 = add i64 %p76, 3
  %call78 = call i64 @__tui_str_byte(i64 %input75, i64 %add77)
  %eq79 = icmp eq i64 %call78, 101
  %eq.i6480 = zext i1 %eq79 to i64
  %and.r81 = trunc i64 %eq.i6480 to i1
  br label %and.merge74

and.merge74:                                      ; preds = %and.rhs73, %and.merge63
  %and82 = phi i64 [ 0, %and.merge63 ], [ %eq.i6480, %and.rhs73 ]
  %cond83 = trunc i64 %and82 to i1
  br i1 %cond83, label %then84, label %else85

then84:                                           ; preds = %and.merge74
  %pool87 = load i64, ptr %pool, align 4
  %call88 = call i64 @T_BOOL()
  %call89 = call i64 @make_tag(i64 %call88, i64 0)
  %call90 = call i64 @pool_push(i64 %pool87, i64 %call89, i64 1)
  %p91 = load i64, ptr %p, align 4
  %add92 = add i64 %p91, 4
  ret i64 %add92

else85:                                           ; preds = %and.merge74
  br label %merge86

merge86:                                          ; preds = %else85
  br label %merge54

and.rhs96:                                        ; preds = %merge54
  %p98 = load i64, ptr %p, align 4
  %add99 = add i64 %p98, 5
  %le100 = icmp sle i64 %add99, %call
  %le.i64101 = zext i1 %le100 to i64
  %and.r102 = trunc i64 %le.i64101 to i1
  br label %and.merge97

and.merge97:                                      ; preds = %and.rhs96, %merge54
  %and103 = phi i64 [ 0, %merge54 ], [ %le.i64101, %and.rhs96 ]
  %cond104 = trunc i64 %and103 to i1
  br i1 %cond104, label %then105, label %else106

then105:                                          ; preds = %and.merge97
  %input108 = load i64, ptr %input, align 4
  %p109 = load i64, ptr %p, align 4
  %add110 = add i64 %p109, 1
  %call111 = call i64 @__tui_str_byte(i64 %input108, i64 %add110)
  %eq112 = icmp eq i64 %call111, 97
  %eq.i64113 = zext i1 %eq112 to i64
  %and.l114 = trunc i64 %eq.i64113 to i1
  br i1 %and.l114, label %and.rhs115, label %and.merge116

else106:                                          ; preds = %and.merge97
  br label %merge107

merge107:                                         ; preds = %else106, %merge150
  %ifval157 = phi i64 [ 0, %merge150 ], [ 0, %else106 ]
  %eq158 = icmp eq i64 %call13, 110
  %eq.i64159 = zext i1 %eq158 to i64
  %and.l160 = trunc i64 %eq.i64159 to i1
  br i1 %and.l160, label %and.rhs161, label %and.merge162

and.rhs115:                                       ; preds = %then105
  %input117 = load i64, ptr %input, align 4
  %p118 = load i64, ptr %p, align 4
  %add119 = add i64 %p118, 2
  %call120 = call i64 @__tui_str_byte(i64 %input117, i64 %add119)
  %eq121 = icmp eq i64 %call120, 108
  %eq.i64122 = zext i1 %eq121 to i64
  %and.r123 = trunc i64 %eq.i64122 to i1
  br label %and.merge116

and.merge116:                                     ; preds = %and.rhs115, %then105
  %and124 = phi i64 [ 0, %then105 ], [ %eq.i64122, %and.rhs115 ]
  %and.l125 = trunc i64 %and124 to i1
  br i1 %and.l125, label %and.rhs126, label %and.merge127

and.rhs126:                                       ; preds = %and.merge116
  %input128 = load i64, ptr %input, align 4
  %p129 = load i64, ptr %p, align 4
  %add130 = add i64 %p129, 3
  %call131 = call i64 @__tui_str_byte(i64 %input128, i64 %add130)
  %eq132 = icmp eq i64 %call131, 115
  %eq.i64133 = zext i1 %eq132 to i64
  %and.r134 = trunc i64 %eq.i64133 to i1
  br label %and.merge127

and.merge127:                                     ; preds = %and.rhs126, %and.merge116
  %and135 = phi i64 [ 0, %and.merge116 ], [ %eq.i64133, %and.rhs126 ]
  %and.l136 = trunc i64 %and135 to i1
  br i1 %and.l136, label %and.rhs137, label %and.merge138

and.rhs137:                                       ; preds = %and.merge127
  %input139 = load i64, ptr %input, align 4
  %p140 = load i64, ptr %p, align 4
  %add141 = add i64 %p140, 4
  %call142 = call i64 @__tui_str_byte(i64 %input139, i64 %add141)
  %eq143 = icmp eq i64 %call142, 101
  %eq.i64144 = zext i1 %eq143 to i64
  %and.r145 = trunc i64 %eq.i64144 to i1
  br label %and.merge138

and.merge138:                                     ; preds = %and.rhs137, %and.merge127
  %and146 = phi i64 [ 0, %and.merge127 ], [ %eq.i64144, %and.rhs137 ]
  %cond147 = trunc i64 %and146 to i1
  br i1 %cond147, label %then148, label %else149

then148:                                          ; preds = %and.merge138
  %pool151 = load i64, ptr %pool, align 4
  %call152 = call i64 @T_BOOL()
  %call153 = call i64 @make_tag(i64 %call152, i64 0)
  %call154 = call i64 @pool_push(i64 %pool151, i64 %call153, i64 0)
  %p155 = load i64, ptr %p, align 4
  %add156 = add i64 %p155, 5
  ret i64 %add156

else149:                                          ; preds = %and.merge138
  br label %merge150

merge150:                                         ; preds = %else149
  br label %merge107

and.rhs161:                                       ; preds = %merge107
  %p163 = load i64, ptr %p, align 4
  %add164 = add i64 %p163, 4
  %le165 = icmp sle i64 %add164, %call
  %le.i64166 = zext i1 %le165 to i64
  %and.r167 = trunc i64 %le.i64166 to i1
  br label %and.merge162

and.merge162:                                     ; preds = %and.rhs161, %merge107
  %and168 = phi i64 [ 0, %merge107 ], [ %le.i64166, %and.rhs161 ]
  %cond169 = trunc i64 %and168 to i1
  br i1 %cond169, label %then170, label %else171

then170:                                          ; preds = %and.merge162
  %input173 = load i64, ptr %input, align 4
  %p174 = load i64, ptr %p, align 4
  %add175 = add i64 %p174, 1
  %call176 = call i64 @__tui_str_byte(i64 %input173, i64 %add175)
  %eq177 = icmp eq i64 %call176, 117
  %eq.i64178 = zext i1 %eq177 to i64
  %and.l179 = trunc i64 %eq.i64178 to i1
  br i1 %and.l179, label %and.rhs180, label %and.merge181

else171:                                          ; preds = %and.merge162
  br label %merge172

merge172:                                         ; preds = %else171, %merge204
  %ifval211 = phi i64 [ 0, %merge204 ], [ 0, %else171 ]
  %eq212 = icmp eq i64 %call13, 45
  %eq.i64213 = zext i1 %eq212 to i64
  %or.l = trunc i64 %eq.i64213 to i1
  br i1 %or.l, label %or.merge, label %or.rhs

and.rhs180:                                       ; preds = %then170
  %input182 = load i64, ptr %input, align 4
  %p183 = load i64, ptr %p, align 4
  %add184 = add i64 %p183, 2
  %call185 = call i64 @__tui_str_byte(i64 %input182, i64 %add184)
  %eq186 = icmp eq i64 %call185, 108
  %eq.i64187 = zext i1 %eq186 to i64
  %and.r188 = trunc i64 %eq.i64187 to i1
  br label %and.merge181

and.merge181:                                     ; preds = %and.rhs180, %then170
  %and189 = phi i64 [ 0, %then170 ], [ %eq.i64187, %and.rhs180 ]
  %and.l190 = trunc i64 %and189 to i1
  br i1 %and.l190, label %and.rhs191, label %and.merge192

and.rhs191:                                       ; preds = %and.merge181
  %input193 = load i64, ptr %input, align 4
  %p194 = load i64, ptr %p, align 4
  %add195 = add i64 %p194, 3
  %call196 = call i64 @__tui_str_byte(i64 %input193, i64 %add195)
  %eq197 = icmp eq i64 %call196, 108
  %eq.i64198 = zext i1 %eq197 to i64
  %and.r199 = trunc i64 %eq.i64198 to i1
  br label %and.merge192

and.merge192:                                     ; preds = %and.rhs191, %and.merge181
  %and200 = phi i64 [ 0, %and.merge181 ], [ %eq.i64198, %and.rhs191 ]
  %cond201 = trunc i64 %and200 to i1
  br i1 %cond201, label %then202, label %else203

then202:                                          ; preds = %and.merge192
  %pool205 = load i64, ptr %pool, align 4
  %call206 = call i64 @T_NULL()
  %call207 = call i64 @make_tag(i64 %call206, i64 0)
  %call208 = call i64 @pool_push(i64 %pool205, i64 %call207, i64 0)
  %p209 = load i64, ptr %p, align 4
  %add210 = add i64 %p209, 4
  ret i64 %add210

else203:                                          ; preds = %and.merge192
  br label %merge204

merge204:                                         ; preds = %else203
  br label %merge172

or.rhs:                                           ; preds = %merge172
  %ge214 = icmp sge i64 %call13, 48
  %ge.i64215 = zext i1 %ge214 to i64
  %and.l216 = trunc i64 %ge.i64215 to i1
  br i1 %and.l216, label %and.rhs217, label %and.merge218

or.merge:                                         ; preds = %and.merge218, %merge172
  %or = phi i64 [ 1, %merge172 ], [ %and222, %and.merge218 ]
  %cond223 = trunc i64 %or to i1
  br i1 %cond223, label %then224, label %else225

and.rhs217:                                       ; preds = %or.rhs
  %le219 = icmp sle i64 %call13, 57
  %le.i64220 = zext i1 %le219 to i64
  %and.r221 = trunc i64 %le.i64220 to i1
  br label %and.merge218

and.merge218:                                     ; preds = %and.rhs217, %or.rhs
  %and222 = phi i64 [ 0, %or.rhs ], [ %le.i64220, %and.rhs217 ]
  br label %or.merge

then224:                                          ; preds = %or.merge
  %input227 = load i64, ptr %input, align 4
  %p228 = load i64, ptr %p, align 4
  %pool229 = load i64, ptr %pool, align 4
  %call230 = call i64 @parse_number(i64 %input227, i64 %p228, i64 %pool229)
  ret i64 %call230

else225:                                          ; preds = %or.merge
  br label %merge226

merge226:                                         ; preds = %else225
  %pool231 = load i64, ptr %pool, align 4
  %call232 = call i64 @T_NULL()
  %call233 = call i64 @make_tag(i64 %call232, i64 0)
  %call234 = call i64 @pool_push(i64 %pool231, i64 %call233, i64 0)
  %p235 = load i64, ptr %p, align 4
  %add236 = add i64 %p235, 1
  ret i64 %add236
}

define internal i64 @parse_object(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 4
  %pool = alloca i64, align 8
  store i64 %2, ptr %pool, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %p = alloca i64, align 8
  %pos2 = load i64, ptr %pos, align 4
  %add = add i64 %pos2, 1
  store i64 %add, ptr %p, align 4
  %pool3 = load i64, ptr %pool, align 4
  %call4 = call i64 @T_OBJECT()
  %call5 = call i64 @make_tag(i64 %call4, i64 0)
  %call6 = call i64 @pool_push(i64 %pool3, i64 %call5, i64 0)
  %pool7 = load i64, ptr %pool, align 4
  %call8 = call i64 @pool_count(i64 %pool7)
  %input9 = load i64, ptr %input, align 4
  %p10 = load i64, ptr %p, align 4
  %call11 = call i64 @json_skip_whitespace(i64 %input9, i64 %p10)
  store i64 %call11, ptr %p, align 4
  %p12 = load i64, ptr %p, align 4
  %lt = icmp slt i64 %p12, %call
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %input13 = load i64, ptr %input, align 4
  %p14 = load i64, ptr %p, align 4
  %call15 = call i64 @__tui_str_byte(i64 %input13, i64 %p14)
  %eq = icmp eq i64 %call15, 125
  %eq.i64 = zext i1 %eq to i64
  %cond16 = trunc i64 %eq.i64 to i1
  br i1 %cond16, label %then17, label %else18

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %merge19
  %ifval = phi i64 [ 0, %merge19 ], [ 0, %else ]
  %count = alloca i64, align 8
  store i64 0, ptr %count, align 4
  br label %while.cond

then17:                                           ; preds = %then
  %pool20 = load i64, ptr %pool, align 4
  %call21 = call i64 @T_OBJECT()
  %call22 = call i64 @make_tag(i64 %call21, i64 0)
  %call23 = call i64 @pool_set_tag(i64 %pool20, i64 %call6, i64 %call22)
  %pool24 = load i64, ptr %pool, align 4
  %call25 = call i64 @pool_set_payload(i64 %pool24, i64 %call6, i64 %call8)
  %p26 = load i64, ptr %p, align 4
  %add27 = add i64 %p26, 1
  ret i64 %add27

else18:                                           ; preds = %then
  br label %merge19

merge19:                                          ; preds = %else18
  br label %merge

while.cond:                                       ; preds = %merge120, %merge
  %p28 = load i64, ptr %p, align 4
  %lt29 = icmp slt i64 %p28, %call
  %lt.i6430 = zext i1 %lt29 to i64
  %cond31 = trunc i64 %lt.i6430 to i1
  br i1 %cond31, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input32 = load i64, ptr %input, align 4
  %p33 = load i64, ptr %p, align 4
  %call34 = call i64 @json_skip_whitespace(i64 %input32, i64 %p33)
  store i64 %call34, ptr %p, align 4
  %p35 = load i64, ptr %p, align 4
  %ge = icmp sge i64 %p35, %call
  %ge.i64 = zext i1 %ge to i64
  %cond36 = trunc i64 %ge.i64 to i1
  br i1 %cond36, label %then37, label %else38

while.end:                                        ; preds = %while.cond
  %pool124 = load i64, ptr %pool, align 4
  %call125 = call i64 @T_OBJECT()
  %count126 = load i64, ptr %count, align 4
  %call127 = call i64 @make_tag(i64 %call125, i64 %count126)
  %call128 = call i64 @pool_set_tag(i64 %pool124, i64 %call6, i64 %call127)
  %pool129 = load i64, ptr %pool, align 4
  %call130 = call i64 @pool_set_payload(i64 %pool129, i64 %call6, i64 %call8)
  %p131 = load i64, ptr %p, align 4
  ret i64 %p131

then37:                                           ; preds = %while.body
  %p40 = load i64, ptr %p, align 4
  ret i64 %p40

else38:                                           ; preds = %while.body
  br label %merge39

merge39:                                          ; preds = %else38
  %input41 = load i64, ptr %input, align 4
  %p42 = load i64, ptr %p, align 4
  %call43 = call i64 @__tui_str_byte(i64 %input41, i64 %p42)
  %ne = icmp ne i64 %call43, 34
  %ne.i64 = zext i1 %ne to i64
  %cond44 = trunc i64 %ne.i64 to i1
  br i1 %cond44, label %then45, label %else46

then45:                                           ; preds = %merge39
  %p48 = load i64, ptr %p, align 4
  ret i64 %p48

else46:                                           ; preds = %merge39
  br label %merge47

merge47:                                          ; preds = %else46
  %p49 = load i64, ptr %p, align 4
  %add50 = add i64 %p49, 1
  %input51 = load i64, ptr %input, align 4
  %p52 = load i64, ptr %p, align 4
  %call53 = call i64 @json_skip_string(i64 %input51, i64 %p52)
  %sub = sub i64 %call53, %add50
  %sub54 = sub i64 %sub, 1
  %pool55 = load i64, ptr %pool, align 4
  %call56 = call i64 @T_KEY()
  %call57 = call i64 @make_tag(i64 %call56, i64 %sub54)
  %call58 = call i64 @pool_push(i64 %pool55, i64 %call57, i64 %add50)
  store i64 %call53, ptr %p, align 4
  %input59 = load i64, ptr %input, align 4
  %p60 = load i64, ptr %p, align 4
  %call61 = call i64 @json_skip_whitespace(i64 %input59, i64 %p60)
  store i64 %call61, ptr %p, align 4
  %p62 = load i64, ptr %p, align 4
  %ge63 = icmp sge i64 %p62, %call
  %ge.i6464 = zext i1 %ge63 to i64
  %or.l = trunc i64 %ge.i6464 to i1
  br i1 %or.l, label %or.merge, label %or.rhs

or.rhs:                                           ; preds = %merge47
  %input65 = load i64, ptr %input, align 4
  %p66 = load i64, ptr %p, align 4
  %call67 = call i64 @__tui_str_byte(i64 %input65, i64 %p66)
  %ne68 = icmp ne i64 %call67, 58
  %ne.i6469 = zext i1 %ne68 to i64
  br label %or.merge

or.merge:                                         ; preds = %or.rhs, %merge47
  %or = phi i64 [ 1, %merge47 ], [ %ne.i6469, %or.rhs ]
  %cond70 = trunc i64 %or to i1
  br i1 %cond70, label %then71, label %else72

then71:                                           ; preds = %or.merge
  %p74 = load i64, ptr %p, align 4
  ret i64 %p74

else72:                                           ; preds = %or.merge
  br label %merge73

merge73:                                          ; preds = %else72
  %p75 = load i64, ptr %p, align 4
  %add76 = add i64 %p75, 1
  store i64 %add76, ptr %p, align 4
  %input77 = load i64, ptr %input, align 4
  %p78 = load i64, ptr %p, align 4
  %pool79 = load i64, ptr %pool, align 4
  %call80 = call i64 @parse_value(i64 %input77, i64 %p78, i64 %pool79)
  store i64 %call80, ptr %p, align 4
  %count81 = load i64, ptr %count, align 4
  %add82 = add i64 %count81, 1
  store i64 %add82, ptr %count, align 4
  %input83 = load i64, ptr %input, align 4
  %p84 = load i64, ptr %p, align 4
  %call85 = call i64 @json_skip_whitespace(i64 %input83, i64 %p84)
  store i64 %call85, ptr %p, align 4
  %p86 = load i64, ptr %p, align 4
  %ge87 = icmp sge i64 %p86, %call
  %ge.i6488 = zext i1 %ge87 to i64
  %cond89 = trunc i64 %ge.i6488 to i1
  br i1 %cond89, label %then90, label %else91

then90:                                           ; preds = %merge73
  %p93 = load i64, ptr %p, align 4
  ret i64 %p93

else91:                                           ; preds = %merge73
  br label %merge92

merge92:                                          ; preds = %else91
  %input94 = load i64, ptr %input, align 4
  %p95 = load i64, ptr %p, align 4
  %call96 = call i64 @__tui_str_byte(i64 %input94, i64 %p95)
  %eq97 = icmp eq i64 %call96, 125
  %eq.i6498 = zext i1 %eq97 to i64
  %cond99 = trunc i64 %eq.i6498 to i1
  br i1 %cond99, label %then100, label %else101

then100:                                          ; preds = %merge92
  %pool103 = load i64, ptr %pool, align 4
  %call104 = call i64 @T_OBJECT()
  %count105 = load i64, ptr %count, align 4
  %call106 = call i64 @make_tag(i64 %call104, i64 %count105)
  %call107 = call i64 @pool_set_tag(i64 %pool103, i64 %call6, i64 %call106)
  %pool108 = load i64, ptr %pool, align 4
  %call109 = call i64 @pool_set_payload(i64 %pool108, i64 %call6, i64 %call8)
  %p110 = load i64, ptr %p, align 4
  %add111 = add i64 %p110, 1
  ret i64 %add111

else101:                                          ; preds = %merge92
  br label %merge102

merge102:                                         ; preds = %else101
  %input112 = load i64, ptr %input, align 4
  %p113 = load i64, ptr %p, align 4
  %call114 = call i64 @__tui_str_byte(i64 %input112, i64 %p113)
  %ne115 = icmp ne i64 %call114, 44
  %ne.i64116 = zext i1 %ne115 to i64
  %cond117 = trunc i64 %ne.i64116 to i1
  br i1 %cond117, label %then118, label %else119

then118:                                          ; preds = %merge102
  %p121 = load i64, ptr %p, align 4
  ret i64 %p121

else119:                                          ; preds = %merge102
  br label %merge120

merge120:                                         ; preds = %else119
  %p122 = load i64, ptr %p, align 4
  %add123 = add i64 %p122, 1
  store i64 %add123, ptr %p, align 4
  br label %while.cond
}

define internal i64 @parse_array(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 4
  %pool = alloca i64, align 8
  store i64 %2, ptr %pool, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %p = alloca i64, align 8
  %pos2 = load i64, ptr %pos, align 4
  %add = add i64 %pos2, 1
  store i64 %add, ptr %p, align 4
  %pool3 = load i64, ptr %pool, align 4
  %call4 = call i64 @T_ARRAY()
  %call5 = call i64 @make_tag(i64 %call4, i64 0)
  %call6 = call i64 @pool_push(i64 %pool3, i64 %call5, i64 0)
  %pool7 = load i64, ptr %pool, align 4
  %call8 = call i64 @pool_count(i64 %pool7)
  %input9 = load i64, ptr %input, align 4
  %p10 = load i64, ptr %p, align 4
  %call11 = call i64 @json_skip_whitespace(i64 %input9, i64 %p10)
  store i64 %call11, ptr %p, align 4
  %p12 = load i64, ptr %p, align 4
  %lt = icmp slt i64 %p12, %call
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %input13 = load i64, ptr %input, align 4
  %p14 = load i64, ptr %p, align 4
  %call15 = call i64 @__tui_str_byte(i64 %input13, i64 %p14)
  %eq = icmp eq i64 %call15, 93
  %eq.i64 = zext i1 %eq to i64
  %cond16 = trunc i64 %eq.i64 to i1
  br i1 %cond16, label %then17, label %else18

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %merge19
  %ifval = phi i64 [ 0, %merge19 ], [ 0, %else ]
  %count = alloca i64, align 8
  store i64 0, ptr %count, align 4
  br label %while.cond

then17:                                           ; preds = %then
  %pool20 = load i64, ptr %pool, align 4
  %call21 = call i64 @T_ARRAY()
  %call22 = call i64 @make_tag(i64 %call21, i64 0)
  %call23 = call i64 @pool_set_tag(i64 %pool20, i64 %call6, i64 %call22)
  %pool24 = load i64, ptr %pool, align 4
  %call25 = call i64 @pool_set_payload(i64 %pool24, i64 %call6, i64 %call8)
  %p26 = load i64, ptr %p, align 4
  %add27 = add i64 %p26, 1
  ret i64 %add27

else18:                                           ; preds = %then
  br label %merge19

merge19:                                          ; preds = %else18
  br label %merge

while.cond:                                       ; preds = %merge94, %merge
  %p28 = load i64, ptr %p, align 4
  %lt29 = icmp slt i64 %p28, %call
  %lt.i6430 = zext i1 %lt29 to i64
  %cond31 = trunc i64 %lt.i6430 to i1
  br i1 %cond31, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input32 = load i64, ptr %input, align 4
  %p33 = load i64, ptr %p, align 4
  %pool34 = load i64, ptr %pool, align 4
  %call35 = call i64 @parse_value(i64 %input32, i64 %p33, i64 %pool34)
  store i64 %call35, ptr %p, align 4
  %count36 = load i64, ptr %count, align 4
  %add37 = add i64 %count36, 1
  store i64 %add37, ptr %count, align 4
  %input38 = load i64, ptr %input, align 4
  %p39 = load i64, ptr %p, align 4
  %call40 = call i64 @json_skip_whitespace(i64 %input38, i64 %p39)
  store i64 %call40, ptr %p, align 4
  %p41 = load i64, ptr %p, align 4
  %ge = icmp sge i64 %p41, %call
  %ge.i64 = zext i1 %ge to i64
  %cond42 = trunc i64 %ge.i64 to i1
  br i1 %cond42, label %then43, label %else44

while.end:                                        ; preds = %while.cond
  %pool96 = load i64, ptr %pool, align 4
  %call97 = call i64 @T_ARRAY()
  %count98 = load i64, ptr %count, align 4
  %call99 = call i64 @make_tag(i64 %call97, i64 %count98)
  %call100 = call i64 @pool_set_tag(i64 %pool96, i64 %call6, i64 %call99)
  %pool101 = load i64, ptr %pool, align 4
  %call102 = call i64 @pool_set_payload(i64 %pool101, i64 %call6, i64 %call8)
  %p103 = load i64, ptr %p, align 4
  ret i64 %p103

then43:                                           ; preds = %while.body
  %p46 = load i64, ptr %p, align 4
  ret i64 %p46

else44:                                           ; preds = %while.body
  br label %merge45

merge45:                                          ; preds = %else44
  %input47 = load i64, ptr %input, align 4
  %p48 = load i64, ptr %p, align 4
  %call49 = call i64 @__tui_str_byte(i64 %input47, i64 %p48)
  %eq50 = icmp eq i64 %call49, 93
  %eq.i6451 = zext i1 %eq50 to i64
  %cond52 = trunc i64 %eq.i6451 to i1
  br i1 %cond52, label %then53, label %else54

then53:                                           ; preds = %merge45
  %pool56 = load i64, ptr %pool, align 4
  %call57 = call i64 @T_ARRAY()
  %count58 = load i64, ptr %count, align 4
  %call59 = call i64 @make_tag(i64 %call57, i64 %count58)
  %call60 = call i64 @pool_set_tag(i64 %pool56, i64 %call6, i64 %call59)
  %pool61 = load i64, ptr %pool, align 4
  %call62 = call i64 @pool_set_payload(i64 %pool61, i64 %call6, i64 %call8)
  %p63 = load i64, ptr %p, align 4
  %add64 = add i64 %p63, 1
  ret i64 %add64

else54:                                           ; preds = %merge45
  br label %merge55

merge55:                                          ; preds = %else54
  %input65 = load i64, ptr %input, align 4
  %p66 = load i64, ptr %p, align 4
  %call67 = call i64 @__tui_str_byte(i64 %input65, i64 %p66)
  %ne = icmp ne i64 %call67, 44
  %ne.i64 = zext i1 %ne to i64
  %cond68 = trunc i64 %ne.i64 to i1
  br i1 %cond68, label %then69, label %else70

then69:                                           ; preds = %merge55
  %p72 = load i64, ptr %p, align 4
  ret i64 %p72

else70:                                           ; preds = %merge55
  br label %merge71

merge71:                                          ; preds = %else70
  %p73 = load i64, ptr %p, align 4
  %add74 = add i64 %p73, 1
  store i64 %add74, ptr %p, align 4
  %input75 = load i64, ptr %input, align 4
  %p76 = load i64, ptr %p, align 4
  %call77 = call i64 @json_skip_whitespace(i64 %input75, i64 %p76)
  store i64 %call77, ptr %p, align 4
  %p78 = load i64, ptr %p, align 4
  %ge79 = icmp sge i64 %p78, %call
  %ge.i6480 = zext i1 %ge79 to i64
  %cond81 = trunc i64 %ge.i6480 to i1
  br i1 %cond81, label %then82, label %else83

then82:                                           ; preds = %merge71
  %p85 = load i64, ptr %p, align 4
  ret i64 %p85

else83:                                           ; preds = %merge71
  br label %merge84

merge84:                                          ; preds = %else83
  %input86 = load i64, ptr %input, align 4
  %p87 = load i64, ptr %p, align 4
  %call88 = call i64 @__tui_str_byte(i64 %input86, i64 %p87)
  %eq89 = icmp eq i64 %call88, 93
  %eq.i6490 = zext i1 %eq89 to i64
  %cond91 = trunc i64 %eq.i6490 to i1
  br i1 %cond91, label %then92, label %else93

then92:                                           ; preds = %merge84
  %p95 = load i64, ptr %p, align 4
  ret i64 %p95

else93:                                           ; preds = %merge84
  br label %merge94

merge94:                                          ; preds = %else93
  br label %while.cond
}

define internal i64 @parse_number(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 4
  %pool = alloca i64, align 8
  store i64 %2, ptr %pool, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %p = alloca i64, align 8
  %pos2 = load i64, ptr %pos, align 4
  store i64 %pos2, ptr %p, align 4
  %neg = alloca i64, align 8
  store i64 0, ptr %neg, align 4
  %p3 = load i64, ptr %p, align 4
  %lt = icmp slt i64 %p3, %call
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %input4 = load i64, ptr %input, align 4
  %p5 = load i64, ptr %p, align 4
  %call6 = call i64 @__tui_str_byte(i64 %input4, i64 %p5)
  %eq = icmp eq i64 %call6, 45
  %eq.i64 = zext i1 %eq to i64
  %cond7 = trunc i64 %eq.i64 to i1
  br i1 %cond7, label %then8, label %else9

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %merge10
  %ifval12 = phi i64 [ %ifval, %merge10 ], [ 0, %else ]
  %result = alloca i64, align 8
  store i64 0, ptr %result, align 4
  br label %while.cond

then8:                                            ; preds = %then
  store i64 1, ptr %neg, align 4
  %p11 = load i64, ptr %p, align 4
  %add = add i64 %p11, 1
  store i64 %add, ptr %p, align 4
  br label %merge10

else9:                                            ; preds = %then
  br label %merge10

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ %add, %then8 ], [ 0, %else9 ]
  br label %merge

while.cond:                                       ; preds = %merge23, %merge
  %p13 = load i64, ptr %p, align 4
  %lt14 = icmp slt i64 %p13, %call
  %lt.i6415 = zext i1 %lt14 to i64
  %cond16 = trunc i64 %lt.i6415 to i1
  br i1 %cond16, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input17 = load i64, ptr %input, align 4
  %p18 = load i64, ptr %p, align 4
  %call19 = call i64 @__tui_str_byte(i64 %input17, i64 %p18)
  %ge = icmp sge i64 %call19, 48
  %ge.i64 = zext i1 %ge to i64
  %and.l = trunc i64 %ge.i64 to i1
  br i1 %and.l, label %and.rhs, label %and.merge

while.end:                                        ; preds = %while.cond
  %neg71 = load i64, ptr %neg, align 4
  %cond72 = trunc i64 %neg71 to i1
  br i1 %cond72, label %then73, label %else74

and.rhs:                                          ; preds = %while.body
  %le = icmp sle i64 %call19, 57
  %le.i64 = zext i1 %le to i64
  %and.r = trunc i64 %le.i64 to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %le.i64, %and.rhs ]
  %cond20 = trunc i64 %and to i1
  br i1 %cond20, label %then21, label %else22

then21:                                           ; preds = %and.merge
  %result24 = load i64, ptr %result, align 4
  %mul = mul i64 %result24, 10
  %sub = sub i64 %call19, 48
  %add25 = add i64 %mul, %sub
  store i64 %add25, ptr %result, align 4
  %p26 = load i64, ptr %p, align 4
  %add27 = add i64 %p26, 1
  store i64 %add27, ptr %p, align 4
  br label %merge23

else22:                                           ; preds = %and.merge
  %eq28 = icmp eq i64 %call19, 46
  %eq.i6429 = zext i1 %eq28 to i64
  %or.l = trunc i64 %eq.i6429 to i1
  br i1 %or.l, label %or.merge, label %or.rhs

merge23:                                          ; preds = %merge53, %then21
  %ifval70 = phi i64 [ %add27, %then21 ], [ %add55, %merge53 ]
  br label %while.cond

or.rhs:                                           ; preds = %else22
  %eq30 = icmp eq i64 %call19, 101
  %eq.i6431 = zext i1 %eq30 to i64
  br label %or.merge

or.merge:                                         ; preds = %or.rhs, %else22
  %or = phi i64 [ 1, %else22 ], [ %eq.i6431, %or.rhs ]
  %or.l32 = trunc i64 %or to i1
  br i1 %or.l32, label %or.merge34, label %or.rhs33

or.rhs33:                                         ; preds = %or.merge
  %eq35 = icmp eq i64 %call19, 69
  %eq.i6436 = zext i1 %eq35 to i64
  br label %or.merge34

or.merge34:                                       ; preds = %or.rhs33, %or.merge
  %or37 = phi i64 [ 1, %or.merge ], [ %eq.i6436, %or.rhs33 ]
  %or.l38 = trunc i64 %or37 to i1
  br i1 %or.l38, label %or.merge40, label %or.rhs39

or.rhs39:                                         ; preds = %or.merge34
  %eq41 = icmp eq i64 %call19, 43
  %eq.i6442 = zext i1 %eq41 to i64
  br label %or.merge40

or.merge40:                                       ; preds = %or.rhs39, %or.merge34
  %or43 = phi i64 [ 1, %or.merge34 ], [ %eq.i6442, %or.rhs39 ]
  %or.l44 = trunc i64 %or43 to i1
  br i1 %or.l44, label %or.merge46, label %or.rhs45

or.rhs45:                                         ; preds = %or.merge40
  %eq47 = icmp eq i64 %call19, 45
  %eq.i6448 = zext i1 %eq47 to i64
  br label %or.merge46

or.merge46:                                       ; preds = %or.rhs45, %or.merge40
  %or49 = phi i64 [ 1, %or.merge40 ], [ %eq.i6448, %or.rhs45 ]
  %cond50 = trunc i64 %or49 to i1
  br i1 %cond50, label %then51, label %else52

then51:                                           ; preds = %or.merge46
  %p54 = load i64, ptr %p, align 4
  %add55 = add i64 %p54, 1
  store i64 %add55, ptr %p, align 4
  br label %merge53

else52:                                           ; preds = %or.merge46
  %neg56 = load i64, ptr %neg, align 4
  %cond57 = trunc i64 %neg56 to i1
  br i1 %cond57, label %then58, label %else59

merge53:                                          ; preds = %then51
  br label %merge23

then58:                                           ; preds = %else52
  %result61 = load i64, ptr %result, align 4
  %sub62 = sub i64 0, %result61
  store i64 %sub62, ptr %result, align 4
  br label %merge60

else59:                                           ; preds = %else52
  br label %merge60

merge60:                                          ; preds = %else59, %then58
  %ifval63 = phi i64 [ %sub62, %then58 ], [ 0, %else59 ]
  %pool64 = load i64, ptr %pool, align 4
  %call65 = call i64 @T_NUMBER()
  %call66 = call i64 @make_tag(i64 %call65, i64 0)
  %result67 = load i64, ptr %result, align 4
  %call68 = call i64 @pool_push(i64 %pool64, i64 %call66, i64 %result67)
  %p69 = load i64, ptr %p, align 4
  ret i64 %p69

then73:                                           ; preds = %while.end
  %result76 = load i64, ptr %result, align 4
  %sub77 = sub i64 0, %result76
  store i64 %sub77, ptr %result, align 4
  br label %merge75

else74:                                           ; preds = %while.end
  br label %merge75

merge75:                                          ; preds = %else74, %then73
  %ifval78 = phi i64 [ %sub77, %then73 ], [ 0, %else74 ]
  %pool79 = load i64, ptr %pool, align 4
  %call80 = call i64 @T_NUMBER()
  %call81 = call i64 @make_tag(i64 %call80, i64 0)
  %result82 = load i64, ptr %result, align 4
  %call83 = call i64 @pool_push(i64 %pool79, i64 %call81, i64 %result82)
  %p84 = load i64, ptr %p, align 4
  ret i64 %p84
}

define internal i64 @yy_parse(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %cap = alloca i64, align 8
  %add = add i64 %call, 1
  store i64 %add, ptr %cap, align 4
  %cap2 = load i64, ptr %cap, align 4
  %lt = icmp slt i64 %cap2, 64
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  store i64 64, ptr %cap, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 64, %then ], [ 0, %else ]
  %cap3 = load i64, ptr %cap, align 4
  %call4 = call i64 @pool_alloc(i64 %cap3)
  %call5 = call i64 @__tui_buf_store(i64 %call4, i64 16, i64 %call)
  %input6 = load i64, ptr %input, align 4
  %call7 = call i64 @parse_value(i64 %input6, i64 0, i64 %call4)
  %call8 = call i64 @__tui_buf_store(i64 %call4, i64 24, i64 0)
  ret i64 %call4
}

define i64 @json_detect_type(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %pos = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0)
  store i64 %call3, ptr %pos, align 4
  %pos4 = load i64, ptr %pos, align 4
  %ge = icmp sge i64 %pos4, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input5 = load i64, ptr %input, align 4
  %pos6 = load i64, ptr %pos, align 4
  %call7 = call i64 @__tui_str_byte(i64 %input5, i64 %pos6)
  %eq = icmp eq i64 %call7, 34
  %eq.i64 = zext i1 %eq to i64
  %cond8 = trunc i64 %eq.i64 to i1
  br i1 %cond8, label %then9, label %else10

then9:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)

else10:                                           ; preds = %merge
  br label %merge11

merge11:                                          ; preds = %else10
  %eq12 = icmp eq i64 %call7, 123
  %eq.i6413 = zext i1 %eq12 to i64
  %cond14 = trunc i64 %eq.i6413 to i1
  br i1 %cond14, label %then15, label %else16

then15:                                           ; preds = %merge11
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)

else16:                                           ; preds = %merge11
  br label %merge17

merge17:                                          ; preds = %else16
  %eq18 = icmp eq i64 %call7, 91
  %eq.i6419 = zext i1 %eq18 to i64
  %cond20 = trunc i64 %eq.i6419 to i1
  br i1 %cond20, label %then21, label %else22

then21:                                           ; preds = %merge17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)

else22:                                           ; preds = %merge17
  br label %merge23

merge23:                                          ; preds = %else22
  %eq24 = icmp eq i64 %call7, 116
  %eq.i6425 = zext i1 %eq24 to i64
  %cond26 = trunc i64 %eq.i6425 to i1
  br i1 %cond26, label %then27, label %else28

then27:                                           ; preds = %merge23
  %pos30 = load i64, ptr %pos, align 4
  %add = add i64 %pos30, 4
  %le = icmp sle i64 %add, %call
  %le.i64 = zext i1 %le to i64
  %cond31 = trunc i64 %le.i64 to i1
  br i1 %cond31, label %then32, label %else33

else28:                                           ; preds = %merge23
  br label %merge29

merge29:                                          ; preds = %else28, %merge34
  %ifval = phi i64 [ 0, %merge34 ], [ 0, %else28 ]
  %eq35 = icmp eq i64 %call7, 102
  %eq.i6436 = zext i1 %eq35 to i64
  %cond37 = trunc i64 %eq.i6436 to i1
  br i1 %cond37, label %then38, label %else39

then32:                                           ; preds = %then27
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)

else33:                                           ; preds = %then27
  br label %merge34

merge34:                                          ; preds = %else33
  br label %merge29

then38:                                           ; preds = %merge29
  %pos41 = load i64, ptr %pos, align 4
  %add42 = add i64 %pos41, 5
  %le43 = icmp sle i64 %add42, %call
  %le.i6444 = zext i1 %le43 to i64
  %cond45 = trunc i64 %le.i6444 to i1
  br i1 %cond45, label %then46, label %else47

else39:                                           ; preds = %merge29
  br label %merge40

merge40:                                          ; preds = %else39, %merge48
  %ifval49 = phi i64 [ 0, %merge48 ], [ 0, %else39 ]
  %eq50 = icmp eq i64 %call7, 110
  %eq.i6451 = zext i1 %eq50 to i64
  %cond52 = trunc i64 %eq.i6451 to i1
  br i1 %cond52, label %then53, label %else54

then46:                                           ; preds = %then38
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)

else47:                                           ; preds = %then38
  br label %merge48

merge48:                                          ; preds = %else47
  br label %merge40

then53:                                           ; preds = %merge40
  %pos56 = load i64, ptr %pos, align 4
  %add57 = add i64 %pos56, 4
  %le58 = icmp sle i64 %add57, %call
  %le.i6459 = zext i1 %le58 to i64
  %cond60 = trunc i64 %le.i6459 to i1
  br i1 %cond60, label %then61, label %else62

else54:                                           ; preds = %merge40
  br label %merge55

merge55:                                          ; preds = %else54, %merge63
  %ifval64 = phi i64 [ 0, %merge63 ], [ 0, %else54 ]
  %eq65 = icmp eq i64 %call7, 45
  %eq.i6466 = zext i1 %eq65 to i64
  %cond67 = trunc i64 %eq.i6466 to i1
  br i1 %cond67, label %then68, label %else69

then61:                                           ; preds = %then53
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)

else62:                                           ; preds = %then53
  br label %merge63

merge63:                                          ; preds = %else62
  br label %merge55

then68:                                           ; preds = %merge55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)

else69:                                           ; preds = %merge55
  br label %merge70

merge70:                                          ; preds = %else69
  %ge71 = icmp sge i64 %call7, 48
  %ge.i6472 = zext i1 %ge71 to i64
  %and.l = trunc i64 %ge.i6472 to i1
  br i1 %and.l, label %and.rhs, label %and.merge

and.rhs:                                          ; preds = %merge70
  %le73 = icmp sle i64 %call7, 57
  %le.i6474 = zext i1 %le73 to i64
  %and.r = trunc i64 %le.i6474 to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %merge70
  %and = phi i64 [ 0, %merge70 ], [ %le.i6474, %and.rhs ]
  %cond75 = trunc i64 %and to i1
  br i1 %cond75, label %then76, label %else77

then76:                                           ; preds = %and.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)

else77:                                           ; preds = %and.merge
  br label %merge78

merge78:                                          ; preds = %else77
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)
}

define i64 @json_parse_string(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %pos = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0)
  store i64 %call3, ptr %pos, align 4
  %pos4 = load i64, ptr %pos, align 4
  %ge = icmp sge i64 %pos4, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input5 = load i64, ptr %input, align 4
  %pos6 = load i64, ptr %pos, align 4
  %call7 = call i64 @__tui_str_byte(i64 %input5, i64 %pos6)
  %ne = icmp ne i64 %call7, 34
  %ne.i64 = zext i1 %ne to i64
  %cond8 = trunc i64 %ne.i64 to i1
  br i1 %cond8, label %then9, label %else10

then9:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)

else10:                                           ; preds = %merge
  br label %merge11

merge11:                                          ; preds = %else10
  %input12 = load i64, ptr %input, align 4
  %pos13 = load i64, ptr %pos, align 4
  %call14 = call i64 @json_extract_string(i64 %input12, i64 %pos13)
  ret i64 %call14
}

define i64 @json_extract_string(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %p = alloca i64, align 8
  %pos2 = load i64, ptr %pos, align 4
  %add = add i64 %pos2, 1
  store i64 %add, ptr %p, align 4
  %call3 = call i64 @json_dq_char()
  %call4 = call i64 @json_bs_char()
  %result = alloca i64, align 8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %result, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge16, %entry
  %p5 = load i64, ptr %p, align 4
  %lt = icmp slt i64 %p5, %call
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input6 = load i64, ptr %input, align 4
  %p7 = load i64, ptr %p, align 4
  %call8 = call i64 @__tui_str_byte(i64 %input6, i64 %p7)
  %eq = icmp eq i64 %call8, 34
  %eq.i64 = zext i1 %eq to i64
  %cond9 = trunc i64 %eq.i64 to i1
  br i1 %cond9, label %then, label %else

while.end:                                        ; preds = %while.cond
  %result132 = load i64, ptr %result, align 4
  ret i64 %result132

then:                                             ; preds = %while.body
  %result10 = load i64, ptr %result, align 4
  ret i64 %result10

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else
  %eq11 = icmp eq i64 %call8, 92
  %eq.i6412 = zext i1 %eq11 to i64
  %cond13 = trunc i64 %eq.i6412 to i1
  br i1 %cond13, label %then14, label %else15

then14:                                           ; preds = %merge
  %p17 = load i64, ptr %p, align 4
  %add18 = add i64 %p17, 1
  store i64 %add18, ptr %p, align 4
  %p19 = load i64, ptr %p, align 4
  %ge = icmp sge i64 %p19, %call
  %ge.i64 = zext i1 %ge to i64
  %cond20 = trunc i64 %ge.i64 to i1
  br i1 %cond20, label %then21, label %else22

else15:                                           ; preds = %merge
  %input122 = load i64, ptr %input, align 4
  %p123 = load i64, ptr %p, align 4
  %p124 = load i64, ptr %p, align 4
  %add125 = add i64 %p124, 1
  %call126 = call i64 @slice(i64 %input122, i64 %p123, i64 %add125)
  %result127 = load i64, ptr %result, align 4
  %call128 = call i64 @json_cat(i64 %result127, i64 %call126)
  store i64 %call128, ptr %result, align 4
  br label %merge16

merge16:                                          ; preds = %else15, %merge33
  %ifval129 = phi i64 [ %ifval121, %merge33 ], [ %call128, %else15 ]
  %p130 = load i64, ptr %p, align 4
  %add131 = add i64 %p130, 1
  store i64 %add131, ptr %p, align 4
  br label %while.cond

then21:                                           ; preds = %then14
  %result24 = load i64, ptr %result, align 4
  ret i64 %result24

else22:                                           ; preds = %then14
  br label %merge23

merge23:                                          ; preds = %else22
  %input25 = load i64, ptr %input, align 4
  %p26 = load i64, ptr %p, align 4
  %call27 = call i64 @__tui_str_byte(i64 %input25, i64 %p26)
  %eq28 = icmp eq i64 %call27, 34
  %eq.i6429 = zext i1 %eq28 to i64
  %cond30 = trunc i64 %eq.i6429 to i1
  br i1 %cond30, label %then31, label %else32

then31:                                           ; preds = %merge23
  %result34 = load i64, ptr %result, align 4
  %call35 = call i64 @json_cat(i64 %result34, i64 %call3)
  store i64 %call35, ptr %result, align 4
  br label %merge33

else32:                                           ; preds = %merge23
  %eq36 = icmp eq i64 %call27, 92
  %eq.i6437 = zext i1 %eq36 to i64
  %cond38 = trunc i64 %eq.i6437 to i1
  br i1 %cond38, label %then39, label %else40

merge33:                                          ; preds = %merge41, %then31
  %ifval121 = phi i64 [ %call35, %then31 ], [ %ifval120, %merge41 ]
  br label %merge16

then39:                                           ; preds = %else32
  %call42 = call i64 @fmt_backslash_str()
  %result43 = load i64, ptr %result, align 4
  %call44 = call i64 @json_cat(i64 %result43, i64 %call42)
  store i64 %call44, ptr %result, align 4
  br label %merge41

else40:                                           ; preds = %else32
  %eq45 = icmp eq i64 %call27, 47
  %eq.i6446 = zext i1 %eq45 to i64
  %cond47 = trunc i64 %eq.i6446 to i1
  br i1 %cond47, label %then48, label %else49

merge41:                                          ; preds = %merge50, %then39
  %ifval120 = phi i64 [ %call44, %then39 ], [ %ifval119, %merge50 ]
  br label %merge33

then48:                                           ; preds = %else40
  %call51 = call i64 @fmt_fslash_str()
  %result52 = load i64, ptr %result, align 4
  %call53 = call i64 @json_cat(i64 %result52, i64 %call51)
  store i64 %call53, ptr %result, align 4
  br label %merge50

else49:                                           ; preds = %else40
  %eq54 = icmp eq i64 %call27, 110
  %eq.i6455 = zext i1 %eq54 to i64
  %cond56 = trunc i64 %eq.i6455 to i1
  br i1 %cond56, label %then57, label %else58

merge50:                                          ; preds = %merge59, %then48
  %ifval119 = phi i64 [ %call53, %then48 ], [ %ifval118, %merge59 ]
  br label %merge41

then57:                                           ; preds = %else49
  %call60 = call i64 @fmt_newline_str()
  %result61 = load i64, ptr %result, align 4
  %call62 = call i64 @json_cat(i64 %result61, i64 %call60)
  store i64 %call62, ptr %result, align 4
  br label %merge59

else58:                                           ; preds = %else49
  %eq63 = icmp eq i64 %call27, 114
  %eq.i6464 = zext i1 %eq63 to i64
  %cond65 = trunc i64 %eq.i6464 to i1
  br i1 %cond65, label %then66, label %else67

merge59:                                          ; preds = %merge68, %then57
  %ifval118 = phi i64 [ %call62, %then57 ], [ %ifval117, %merge68 ]
  br label %merge50

then66:                                           ; preds = %else58
  %call69 = call i64 @fmt_cr_str()
  %result70 = load i64, ptr %result, align 4
  %call71 = call i64 @json_cat(i64 %result70, i64 %call69)
  store i64 %call71, ptr %result, align 4
  br label %merge68

else67:                                           ; preds = %else58
  %eq72 = icmp eq i64 %call27, 116
  %eq.i6473 = zext i1 %eq72 to i64
  %cond74 = trunc i64 %eq.i6473 to i1
  br i1 %cond74, label %then75, label %else76

merge68:                                          ; preds = %merge77, %then66
  %ifval117 = phi i64 [ %call71, %then66 ], [ %ifval116, %merge77 ]
  br label %merge59

then75:                                           ; preds = %else67
  %call78 = call i64 @fmt_tab_str()
  %result79 = load i64, ptr %result, align 4
  %call80 = call i64 @json_cat(i64 %result79, i64 %call78)
  store i64 %call80, ptr %result, align 4
  br label %merge77

else76:                                           ; preds = %else67
  %eq81 = icmp eq i64 %call27, 98
  %eq.i6482 = zext i1 %eq81 to i64
  %cond83 = trunc i64 %eq.i6482 to i1
  br i1 %cond83, label %then84, label %else85

merge77:                                          ; preds = %merge86, %then75
  %ifval116 = phi i64 [ %call80, %then75 ], [ %ifval115, %merge86 ]
  br label %merge68

then84:                                           ; preds = %else76
  %result87 = load i64, ptr %result, align 4
  %call88 = call i64 @json_cat(i64 %result87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64))
  store i64 %call88, ptr %result, align 4
  br label %merge86

else85:                                           ; preds = %else76
  %eq89 = icmp eq i64 %call27, 102
  %eq.i6490 = zext i1 %eq89 to i64
  %cond91 = trunc i64 %eq.i6490 to i1
  br i1 %cond91, label %then92, label %else93

merge86:                                          ; preds = %merge94, %then84
  %ifval115 = phi i64 [ %call88, %then84 ], [ %ifval114, %merge94 ]
  br label %merge77

then92:                                           ; preds = %else85
  %result95 = load i64, ptr %result, align 4
  %call96 = call i64 @json_cat(i64 %result95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64))
  store i64 %call96, ptr %result, align 4
  br label %merge94

else93:                                           ; preds = %else85
  %eq97 = icmp eq i64 %call27, 117
  %eq.i6498 = zext i1 %eq97 to i64
  %cond99 = trunc i64 %eq.i6498 to i1
  br i1 %cond99, label %then100, label %else101

merge94:                                          ; preds = %merge102, %then92
  %ifval114 = phi i64 [ %call96, %then92 ], [ %ifval113, %merge102 ]
  br label %merge86

then100:                                          ; preds = %else93
  %p103 = load i64, ptr %p, align 4
  %add104 = add i64 %p103, 4
  %le = icmp sle i64 %add104, %call
  %le.i64 = zext i1 %le to i64
  %cond105 = trunc i64 %le.i64 to i1
  br i1 %cond105, label %then106, label %else107

else101:                                          ; preds = %else93
  br label %merge102

merge102:                                         ; preds = %else101, %merge108
  %ifval113 = phi i64 [ %call112, %merge108 ], [ 0, %else101 ]
  br label %merge94

then106:                                          ; preds = %then100
  %p109 = load i64, ptr %p, align 4
  %add110 = add i64 %p109, 4
  store i64 %add110, ptr %p, align 4
  br label %merge108

else107:                                          ; preds = %then100
  br label %merge108

merge108:                                         ; preds = %else107, %then106
  %ifval = phi i64 [ %add110, %then106 ], [ 0, %else107 ]
  %result111 = load i64, ptr %result, align 4
  %call112 = call i64 @json_cat(i64 %result111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64))
  store i64 %call112, ptr %result, align 4
  br label %merge102
}

declare i64 @slice(i64, i64, i64)

define i64 @json_parse_number(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %pos = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0)
  store i64 %call3, ptr %pos, align 4
  %pos4 = load i64, ptr %pos, align 4
  %ge = icmp sge i64 %pos4, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %neg = alloca i64, align 8
  store i64 0, ptr %neg, align 4
  %input5 = load i64, ptr %input, align 4
  %pos6 = load i64, ptr %pos, align 4
  %call7 = call i64 @__tui_str_byte(i64 %input5, i64 %pos6)
  %eq = icmp eq i64 %call7, 45
  %eq.i64 = zext i1 %eq to i64
  %cond8 = trunc i64 %eq.i64 to i1
  br i1 %cond8, label %then9, label %else10

then9:                                            ; preds = %merge
  store i64 1, ptr %neg, align 4
  %pos12 = load i64, ptr %pos, align 4
  %add = add i64 %pos12, 1
  store i64 %add, ptr %pos, align 4
  br label %merge11

else10:                                           ; preds = %merge
  br label %merge11

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %add, %then9 ], [ 0, %else10 ]
  %result = alloca i64, align 8
  store i64 0, ptr %result, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge23, %merge11
  %pos13 = load i64, ptr %pos, align 4
  %lt = icmp slt i64 %pos13, %call
  %lt.i64 = zext i1 %lt to i64
  %cond14 = trunc i64 %lt.i64 to i1
  br i1 %cond14, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input15 = load i64, ptr %input, align 4
  %pos16 = load i64, ptr %pos, align 4
  %call17 = call i64 @__tui_str_byte(i64 %input15, i64 %pos16)
  %ge18 = icmp sge i64 %call17, 48
  %ge.i6419 = zext i1 %ge18 to i64
  %and.l = trunc i64 %ge.i6419 to i1
  br i1 %and.l, label %and.rhs, label %and.merge

while.end:                                        ; preds = %while.cond
  %neg36 = load i64, ptr %neg, align 4
  %cond37 = trunc i64 %neg36 to i1
  br i1 %cond37, label %then38, label %else39

and.rhs:                                          ; preds = %while.body
  %le = icmp sle i64 %call17, 57
  %le.i64 = zext i1 %le to i64
  %and.r = trunc i64 %le.i64 to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %le.i64, %and.rhs ]
  %cond20 = trunc i64 %and to i1
  br i1 %cond20, label %then21, label %else22

then21:                                           ; preds = %and.merge
  %result24 = load i64, ptr %result, align 4
  %mul = mul i64 %result24, 10
  %sub = sub i64 %call17, 48
  %add25 = add i64 %mul, %sub
  store i64 %add25, ptr %result, align 4
  %pos26 = load i64, ptr %pos, align 4
  %add27 = add i64 %pos26, 1
  store i64 %add27, ptr %pos, align 4
  br label %merge23

else22:                                           ; preds = %and.merge
  %neg28 = load i64, ptr %neg, align 4
  %cond29 = trunc i64 %neg28 to i1
  br i1 %cond29, label %then30, label %else31

merge23:                                          ; preds = %then21
  br label %while.cond

then30:                                           ; preds = %else22
  %result33 = load i64, ptr %result, align 4
  %sub34 = sub i64 0, %result33
  ret i64 %sub34

else31:                                           ; preds = %else22
  br label %merge32

merge32:                                          ; preds = %else31
  %result35 = load i64, ptr %result, align 4
  ret i64 %result35

then38:                                           ; preds = %while.end
  %result41 = load i64, ptr %result, align 4
  %sub42 = sub i64 0, %result41
  ret i64 %sub42

else39:                                           ; preds = %while.end
  br label %merge40

merge40:                                          ; preds = %else39
  %result43 = load i64, ptr %result, align 4
  ret i64 %result43
}

define i64 @json_parse_bool(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %pos = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0)
  store i64 %call3, ptr %pos, align 4
  %pos4 = load i64, ptr %pos, align 4
  %add = add i64 %pos4, 4
  %le = icmp sle i64 %add, %call
  %le.i64 = zext i1 %le to i64
  %cond = trunc i64 %le.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %input5 = load i64, ptr %input, align 4
  %pos6 = load i64, ptr %pos, align 4
  %pos7 = load i64, ptr %pos, align 4
  %add8 = add i64 %pos7, 4
  %call9 = call i64 @slice(i64 %input5, i64 %pos6, i64 %add8)
  %streq = call i64 @str_eq(i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64))
  %cond10 = trunc i64 %streq to i1
  br i1 %cond10, label %then11, label %else12

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %merge13
  %ifval = phi i64 [ 0, %merge13 ], [ 0, %else ]
  ret i64 0

then11:                                           ; preds = %then
  ret i64 1

else12:                                           ; preds = %then
  br label %merge13

merge13:                                          ; preds = %else12
  br label %merge
}

define i64 @json_validate_string(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %pos = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0)
  store i64 %call3, ptr %pos, align 4
  %pos4 = load i64, ptr %pos, align 4
  %ge = icmp sge i64 %pos4, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input5 = load i64, ptr %input, align 4
  %pos6 = load i64, ptr %pos, align 4
  %call7 = call i64 @__tui_str_byte(i64 %input5, i64 %pos6)
  %ne = icmp ne i64 %call7, 34
  %ne.i64 = zext i1 %ne to i64
  %cond8 = trunc i64 %ne.i64 to i1
  br i1 %cond8, label %then9, label %else10

then9:                                            ; preds = %merge
  ret i64 0

else10:                                           ; preds = %merge
  br label %merge11

merge11:                                          ; preds = %else10
  %pos12 = load i64, ptr %pos, align 4
  %add = add i64 %pos12, 1
  store i64 %add, ptr %pos, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge27, %merge11
  %pos13 = load i64, ptr %pos, align 4
  %lt = icmp slt i64 %pos13, %call
  %lt.i64 = zext i1 %lt to i64
  %cond14 = trunc i64 %lt.i64 to i1
  br i1 %cond14, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input15 = load i64, ptr %input, align 4
  %pos16 = load i64, ptr %pos, align 4
  %call17 = call i64 @__tui_str_byte(i64 %input15, i64 %pos16)
  %eq = icmp eq i64 %call17, 34
  %eq.i64 = zext i1 %eq to i64
  %cond18 = trunc i64 %eq.i64 to i1
  br i1 %cond18, label %then19, label %else20

while.end:                                        ; preds = %while.cond
  ret i64 0

then19:                                           ; preds = %while.body
  ret i64 1

else20:                                           ; preds = %while.body
  br label %merge21

merge21:                                          ; preds = %else20
  %eq22 = icmp eq i64 %call17, 92
  %eq.i6423 = zext i1 %eq22 to i64
  %cond24 = trunc i64 %eq.i6423 to i1
  br i1 %cond24, label %then25, label %else26

then25:                                           ; preds = %merge21
  %pos28 = load i64, ptr %pos, align 4
  %add29 = add i64 %pos28, 1
  store i64 %add29, ptr %pos, align 4
  %pos30 = load i64, ptr %pos, align 4
  %ge31 = icmp sge i64 %pos30, %call
  %ge.i6432 = zext i1 %ge31 to i64
  %cond33 = trunc i64 %ge.i6432 to i1
  br i1 %cond33, label %then34, label %else35

else26:                                           ; preds = %merge21
  %lt61 = icmp slt i64 %call17, 32
  %lt.i6462 = zext i1 %lt61 to i64
  %cond63 = trunc i64 %lt.i6462 to i1
  br i1 %cond63, label %then64, label %else65

merge27:                                          ; preds = %merge66, %merge45
  %ifval67 = phi i64 [ %ifval, %merge45 ], [ 0, %merge66 ]
  %pos68 = load i64, ptr %pos, align 4
  %add69 = add i64 %pos68, 1
  store i64 %add69, ptr %pos, align 4
  br label %while.cond

then34:                                           ; preds = %then25
  ret i64 0

else35:                                           ; preds = %then25
  br label %merge36

merge36:                                          ; preds = %else35
  %input37 = load i64, ptr %input, align 4
  %pos38 = load i64, ptr %pos, align 4
  %call39 = call i64 @__tui_str_byte(i64 %input37, i64 %pos38)
  %eq40 = icmp eq i64 %call39, 117
  %eq.i6441 = zext i1 %eq40 to i64
  %cond42 = trunc i64 %eq.i6441 to i1
  br i1 %cond42, label %then43, label %else44

then43:                                           ; preds = %merge36
  %pos46 = load i64, ptr %pos, align 4
  %add47 = add i64 %pos46, 4
  %ge48 = icmp sge i64 %add47, %call
  %ge.i6449 = zext i1 %ge48 to i64
  %cond50 = trunc i64 %ge.i6449 to i1
  br i1 %cond50, label %then51, label %else52

else44:                                           ; preds = %merge36
  %call56 = call i64 @json_is_valid_escape(i64 %call39)
  %not.cmp = icmp eq i64 %call56, 0
  %not = zext i1 %not.cmp to i64
  %cond57 = trunc i64 %not to i1
  br i1 %cond57, label %then58, label %else59

merge45:                                          ; preds = %merge60, %merge53
  %ifval = phi i64 [ %add55, %merge53 ], [ 0, %merge60 ]
  br label %merge27

then51:                                           ; preds = %then43
  ret i64 0

else52:                                           ; preds = %then43
  br label %merge53

merge53:                                          ; preds = %else52
  %pos54 = load i64, ptr %pos, align 4
  %add55 = add i64 %pos54, 4
  store i64 %add55, ptr %pos, align 4
  br label %merge45

then58:                                           ; preds = %else44
  ret i64 0

else59:                                           ; preds = %else44
  br label %merge60

merge60:                                          ; preds = %else59
  br label %merge45

then64:                                           ; preds = %else26
  ret i64 0

else65:                                           ; preds = %else26
  br label %merge66

merge66:                                          ; preds = %else65
  br label %merge27
}

define i64 @json_skip_value(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %p = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %pos3 = load i64, ptr %pos, align 4
  %call4 = call i64 @json_skip_whitespace(i64 %input2, i64 %pos3)
  store i64 %call4, ptr %p, align 4
  %p5 = load i64, ptr %p, align 4
  %ge = icmp sge i64 %p5, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %p6 = load i64, ptr %p, align 4
  ret i64 %p6

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input7 = load i64, ptr %input, align 4
  %p8 = load i64, ptr %p, align 4
  %call9 = call i64 @__tui_str_byte(i64 %input7, i64 %p8)
  %eq = icmp eq i64 %call9, 34
  %eq.i64 = zext i1 %eq to i64
  %cond10 = trunc i64 %eq.i64 to i1
  br i1 %cond10, label %then11, label %else12

then11:                                           ; preds = %merge
  %input14 = load i64, ptr %input, align 4
  %p15 = load i64, ptr %p, align 4
  %call16 = call i64 @json_skip_string(i64 %input14, i64 %p15)
  ret i64 %call16

else12:                                           ; preds = %merge
  br label %merge13

merge13:                                          ; preds = %else12
  %eq17 = icmp eq i64 %call9, 123
  %eq.i6418 = zext i1 %eq17 to i64
  %cond19 = trunc i64 %eq.i6418 to i1
  br i1 %cond19, label %then20, label %else21

then20:                                           ; preds = %merge13
  %input23 = load i64, ptr %input, align 4
  %p24 = load i64, ptr %p, align 4
  %call25 = call i64 @json_skip_object(i64 %input23, i64 %p24)
  ret i64 %call25

else21:                                           ; preds = %merge13
  br label %merge22

merge22:                                          ; preds = %else21
  %eq26 = icmp eq i64 %call9, 91
  %eq.i6427 = zext i1 %eq26 to i64
  %cond28 = trunc i64 %eq.i6427 to i1
  br i1 %cond28, label %then29, label %else30

then29:                                           ; preds = %merge22
  %input32 = load i64, ptr %input, align 4
  %p33 = load i64, ptr %p, align 4
  %call34 = call i64 @json_skip_array(i64 %input32, i64 %p33)
  ret i64 %call34

else30:                                           ; preds = %merge22
  br label %merge31

merge31:                                          ; preds = %else30
  %eq35 = icmp eq i64 %call9, 116
  %eq.i6436 = zext i1 %eq35 to i64
  %and.l = trunc i64 %eq.i6436 to i1
  br i1 %and.l, label %and.rhs, label %and.merge

and.rhs:                                          ; preds = %merge31
  %p37 = load i64, ptr %p, align 4
  %add = add i64 %p37, 4
  %le = icmp sle i64 %add, %call
  %le.i64 = zext i1 %le to i64
  %and.r = trunc i64 %le.i64 to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %merge31
  %and = phi i64 [ 0, %merge31 ], [ %le.i64, %and.rhs ]
  %cond38 = trunc i64 %and to i1
  br i1 %cond38, label %then39, label %else40

then39:                                           ; preds = %and.merge
  %input42 = load i64, ptr %input, align 4
  %p43 = load i64, ptr %p, align 4
  %add44 = add i64 %p43, 1
  %call45 = call i64 @__tui_str_byte(i64 %input42, i64 %add44)
  %eq46 = icmp eq i64 %call45, 114
  %eq.i6447 = zext i1 %eq46 to i64
  %and.l48 = trunc i64 %eq.i6447 to i1
  br i1 %and.l48, label %and.rhs49, label %and.merge50

else40:                                           ; preds = %and.merge
  br label %merge41

merge41:                                          ; preds = %else40, %merge73
  %ifval = phi i64 [ 0, %merge73 ], [ 0, %else40 ]
  %eq76 = icmp eq i64 %call9, 102
  %eq.i6477 = zext i1 %eq76 to i64
  %and.l78 = trunc i64 %eq.i6477 to i1
  br i1 %and.l78, label %and.rhs79, label %and.merge80

and.rhs49:                                        ; preds = %then39
  %input51 = load i64, ptr %input, align 4
  %p52 = load i64, ptr %p, align 4
  %add53 = add i64 %p52, 2
  %call54 = call i64 @__tui_str_byte(i64 %input51, i64 %add53)
  %eq55 = icmp eq i64 %call54, 117
  %eq.i6456 = zext i1 %eq55 to i64
  %and.r57 = trunc i64 %eq.i6456 to i1
  br label %and.merge50

and.merge50:                                      ; preds = %and.rhs49, %then39
  %and58 = phi i64 [ 0, %then39 ], [ %eq.i6456, %and.rhs49 ]
  %and.l59 = trunc i64 %and58 to i1
  br i1 %and.l59, label %and.rhs60, label %and.merge61

and.rhs60:                                        ; preds = %and.merge50
  %input62 = load i64, ptr %input, align 4
  %p63 = load i64, ptr %p, align 4
  %add64 = add i64 %p63, 3
  %call65 = call i64 @__tui_str_byte(i64 %input62, i64 %add64)
  %eq66 = icmp eq i64 %call65, 101
  %eq.i6467 = zext i1 %eq66 to i64
  %and.r68 = trunc i64 %eq.i6467 to i1
  br label %and.merge61

and.merge61:                                      ; preds = %and.rhs60, %and.merge50
  %and69 = phi i64 [ 0, %and.merge50 ], [ %eq.i6467, %and.rhs60 ]
  %cond70 = trunc i64 %and69 to i1
  br i1 %cond70, label %then71, label %else72

then71:                                           ; preds = %and.merge61
  %p74 = load i64, ptr %p, align 4
  %add75 = add i64 %p74, 4
  ret i64 %add75

else72:                                           ; preds = %and.merge61
  br label %merge73

merge73:                                          ; preds = %else72
  br label %merge41

and.rhs79:                                        ; preds = %merge41
  %p81 = load i64, ptr %p, align 4
  %add82 = add i64 %p81, 5
  %le83 = icmp sle i64 %add82, %call
  %le.i6484 = zext i1 %le83 to i64
  %and.r85 = trunc i64 %le.i6484 to i1
  br label %and.merge80

and.merge80:                                      ; preds = %and.rhs79, %merge41
  %and86 = phi i64 [ 0, %merge41 ], [ %le.i6484, %and.rhs79 ]
  %cond87 = trunc i64 %and86 to i1
  br i1 %cond87, label %then88, label %else89

then88:                                           ; preds = %and.merge80
  %input91 = load i64, ptr %input, align 4
  %p92 = load i64, ptr %p, align 4
  %add93 = add i64 %p92, 1
  %call94 = call i64 @__tui_str_byte(i64 %input91, i64 %add93)
  %eq95 = icmp eq i64 %call94, 97
  %eq.i6496 = zext i1 %eq95 to i64
  %and.l97 = trunc i64 %eq.i6496 to i1
  br i1 %and.l97, label %and.rhs98, label %and.merge99

else89:                                           ; preds = %and.merge80
  br label %merge90

merge90:                                          ; preds = %else89, %merge133
  %ifval136 = phi i64 [ 0, %merge133 ], [ 0, %else89 ]
  %eq137 = icmp eq i64 %call9, 110
  %eq.i64138 = zext i1 %eq137 to i64
  %and.l139 = trunc i64 %eq.i64138 to i1
  br i1 %and.l139, label %and.rhs140, label %and.merge141

and.rhs98:                                        ; preds = %then88
  %input100 = load i64, ptr %input, align 4
  %p101 = load i64, ptr %p, align 4
  %add102 = add i64 %p101, 2
  %call103 = call i64 @__tui_str_byte(i64 %input100, i64 %add102)
  %eq104 = icmp eq i64 %call103, 108
  %eq.i64105 = zext i1 %eq104 to i64
  %and.r106 = trunc i64 %eq.i64105 to i1
  br label %and.merge99

and.merge99:                                      ; preds = %and.rhs98, %then88
  %and107 = phi i64 [ 0, %then88 ], [ %eq.i64105, %and.rhs98 ]
  %and.l108 = trunc i64 %and107 to i1
  br i1 %and.l108, label %and.rhs109, label %and.merge110

and.rhs109:                                       ; preds = %and.merge99
  %input111 = load i64, ptr %input, align 4
  %p112 = load i64, ptr %p, align 4
  %add113 = add i64 %p112, 3
  %call114 = call i64 @__tui_str_byte(i64 %input111, i64 %add113)
  %eq115 = icmp eq i64 %call114, 115
  %eq.i64116 = zext i1 %eq115 to i64
  %and.r117 = trunc i64 %eq.i64116 to i1
  br label %and.merge110

and.merge110:                                     ; preds = %and.rhs109, %and.merge99
  %and118 = phi i64 [ 0, %and.merge99 ], [ %eq.i64116, %and.rhs109 ]
  %and.l119 = trunc i64 %and118 to i1
  br i1 %and.l119, label %and.rhs120, label %and.merge121

and.rhs120:                                       ; preds = %and.merge110
  %input122 = load i64, ptr %input, align 4
  %p123 = load i64, ptr %p, align 4
  %add124 = add i64 %p123, 4
  %call125 = call i64 @__tui_str_byte(i64 %input122, i64 %add124)
  %eq126 = icmp eq i64 %call125, 101
  %eq.i64127 = zext i1 %eq126 to i64
  %and.r128 = trunc i64 %eq.i64127 to i1
  br label %and.merge121

and.merge121:                                     ; preds = %and.rhs120, %and.merge110
  %and129 = phi i64 [ 0, %and.merge110 ], [ %eq.i64127, %and.rhs120 ]
  %cond130 = trunc i64 %and129 to i1
  br i1 %cond130, label %then131, label %else132

then131:                                          ; preds = %and.merge121
  %p134 = load i64, ptr %p, align 4
  %add135 = add i64 %p134, 5
  ret i64 %add135

else132:                                          ; preds = %and.merge121
  br label %merge133

merge133:                                         ; preds = %else132
  br label %merge90

and.rhs140:                                       ; preds = %merge90
  %p142 = load i64, ptr %p, align 4
  %add143 = add i64 %p142, 4
  %le144 = icmp sle i64 %add143, %call
  %le.i64145 = zext i1 %le144 to i64
  %and.r146 = trunc i64 %le.i64145 to i1
  br label %and.merge141

and.merge141:                                     ; preds = %and.rhs140, %merge90
  %and147 = phi i64 [ 0, %merge90 ], [ %le.i64145, %and.rhs140 ]
  %cond148 = trunc i64 %and147 to i1
  br i1 %cond148, label %then149, label %else150

then149:                                          ; preds = %and.merge141
  %input152 = load i64, ptr %input, align 4
  %p153 = load i64, ptr %p, align 4
  %add154 = add i64 %p153, 1
  %call155 = call i64 @__tui_str_byte(i64 %input152, i64 %add154)
  %eq156 = icmp eq i64 %call155, 117
  %eq.i64157 = zext i1 %eq156 to i64
  %and.l158 = trunc i64 %eq.i64157 to i1
  br i1 %and.l158, label %and.rhs159, label %and.merge160

else150:                                          ; preds = %and.merge141
  br label %merge151

merge151:                                         ; preds = %else150, %merge183
  %ifval186 = phi i64 [ 0, %merge183 ], [ 0, %else150 ]
  %eq187 = icmp eq i64 %call9, 45
  %eq.i64188 = zext i1 %eq187 to i64
  %or.l = trunc i64 %eq.i64188 to i1
  br i1 %or.l, label %or.merge, label %or.rhs

and.rhs159:                                       ; preds = %then149
  %input161 = load i64, ptr %input, align 4
  %p162 = load i64, ptr %p, align 4
  %add163 = add i64 %p162, 2
  %call164 = call i64 @__tui_str_byte(i64 %input161, i64 %add163)
  %eq165 = icmp eq i64 %call164, 108
  %eq.i64166 = zext i1 %eq165 to i64
  %and.r167 = trunc i64 %eq.i64166 to i1
  br label %and.merge160

and.merge160:                                     ; preds = %and.rhs159, %then149
  %and168 = phi i64 [ 0, %then149 ], [ %eq.i64166, %and.rhs159 ]
  %and.l169 = trunc i64 %and168 to i1
  br i1 %and.l169, label %and.rhs170, label %and.merge171

and.rhs170:                                       ; preds = %and.merge160
  %input172 = load i64, ptr %input, align 4
  %p173 = load i64, ptr %p, align 4
  %add174 = add i64 %p173, 3
  %call175 = call i64 @__tui_str_byte(i64 %input172, i64 %add174)
  %eq176 = icmp eq i64 %call175, 108
  %eq.i64177 = zext i1 %eq176 to i64
  %and.r178 = trunc i64 %eq.i64177 to i1
  br label %and.merge171

and.merge171:                                     ; preds = %and.rhs170, %and.merge160
  %and179 = phi i64 [ 0, %and.merge160 ], [ %eq.i64177, %and.rhs170 ]
  %cond180 = trunc i64 %and179 to i1
  br i1 %cond180, label %then181, label %else182

then181:                                          ; preds = %and.merge171
  %p184 = load i64, ptr %p, align 4
  %add185 = add i64 %p184, 4
  ret i64 %add185

else182:                                          ; preds = %and.merge171
  br label %merge183

merge183:                                         ; preds = %else182
  br label %merge151

or.rhs:                                           ; preds = %merge151
  %ge189 = icmp sge i64 %call9, 48
  %ge.i64190 = zext i1 %ge189 to i64
  %and.l191 = trunc i64 %ge.i64190 to i1
  br i1 %and.l191, label %and.rhs192, label %and.merge193

or.merge:                                         ; preds = %and.merge193, %merge151
  %or = phi i64 [ 1, %merge151 ], [ %and197, %and.merge193 ]
  %cond198 = trunc i64 %or to i1
  br i1 %cond198, label %then199, label %else200

and.rhs192:                                       ; preds = %or.rhs
  %le194 = icmp sle i64 %call9, 57
  %le.i64195 = zext i1 %le194 to i64
  %and.r196 = trunc i64 %le.i64195 to i1
  br label %and.merge193

and.merge193:                                     ; preds = %and.rhs192, %or.rhs
  %and197 = phi i64 [ 0, %or.rhs ], [ %le.i64195, %and.rhs192 ]
  br label %or.merge

then199:                                          ; preds = %or.merge
  %input202 = load i64, ptr %input, align 4
  %p203 = load i64, ptr %p, align 4
  %call204 = call i64 @json_skip_number(i64 %input202, i64 %p203)
  ret i64 %call204

else200:                                          ; preds = %or.merge
  br label %merge201

merge201:                                         ; preds = %else200
  %add205 = add i64 %call, 1
  ret i64 %add205
}

define i64 @json_skip_object(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %p = alloca i64, align 8
  %pos2 = load i64, ptr %pos, align 4
  %add = add i64 %pos2, 1
  store i64 %add, ptr %p, align 4
  %input3 = load i64, ptr %input, align 4
  %p4 = load i64, ptr %p, align 4
  %call5 = call i64 @json_skip_whitespace(i64 %input3, i64 %p4)
  store i64 %call5, ptr %p, align 4
  %p6 = load i64, ptr %p, align 4
  %lt = icmp slt i64 %p6, %call
  %lt.i64 = zext i1 %lt to i64
  %and.l = trunc i64 %lt.i64 to i1
  br i1 %and.l, label %and.rhs, label %and.merge

and.rhs:                                          ; preds = %entry
  %input7 = load i64, ptr %input, align 4
  %p8 = load i64, ptr %p, align 4
  %call9 = call i64 @__tui_str_byte(i64 %input7, i64 %p8)
  %eq = icmp eq i64 %call9, 125
  %eq.i64 = zext i1 %eq to i64
  %and.r = trunc i64 %eq.i64 to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ]
  %cond = trunc i64 %and to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %and.merge
  %p10 = load i64, ptr %p, align 4
  %add11 = add i64 %p10, 1
  ret i64 %add11

else:                                             ; preds = %and.merge
  br label %merge

merge:                                            ; preds = %else
  br label %while.cond

while.cond:                                       ; preds = %merge87, %merge
  %p12 = load i64, ptr %p, align 4
  %lt13 = icmp slt i64 %p12, %call
  %lt.i6414 = zext i1 %lt13 to i64
  %cond15 = trunc i64 %lt.i6414 to i1
  br i1 %cond15, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input16 = load i64, ptr %input, align 4
  %p17 = load i64, ptr %p, align 4
  %call18 = call i64 @json_skip_whitespace(i64 %input16, i64 %p17)
  store i64 %call18, ptr %p, align 4
  %p19 = load i64, ptr %p, align 4
  %ge = icmp sge i64 %p19, %call
  %ge.i64 = zext i1 %ge to i64
  %cond20 = trunc i64 %ge.i64 to i1
  br i1 %cond20, label %then21, label %else22

while.end:                                        ; preds = %while.cond
  %add91 = add i64 %call, 1
  ret i64 %add91

then21:                                           ; preds = %while.body
  %add24 = add i64 %call, 1
  ret i64 %add24

else22:                                           ; preds = %while.body
  br label %merge23

merge23:                                          ; preds = %else22
  %input25 = load i64, ptr %input, align 4
  %p26 = load i64, ptr %p, align 4
  %call27 = call i64 @__tui_str_byte(i64 %input25, i64 %p26)
  %eq28 = icmp eq i64 %call27, 34
  %eq.i6429 = zext i1 %eq28 to i64
  %cond30 = trunc i64 %eq.i6429 to i1
  br i1 %cond30, label %then31, label %else32

then31:                                           ; preds = %merge23
  %input34 = load i64, ptr %input, align 4
  %p35 = load i64, ptr %p, align 4
  %call36 = call i64 @json_skip_string(i64 %input34, i64 %p35)
  store i64 %call36, ptr %p, align 4
  br label %merge33

else32:                                           ; preds = %merge23
  %add37 = add i64 %call, 1
  ret i64 %add37

merge33:                                          ; preds = %then31
  %input38 = load i64, ptr %input, align 4
  %p39 = load i64, ptr %p, align 4
  %call40 = call i64 @json_skip_whitespace(i64 %input38, i64 %p39)
  store i64 %call40, ptr %p, align 4
  %p41 = load i64, ptr %p, align 4
  %ge42 = icmp sge i64 %p41, %call
  %ge.i6443 = zext i1 %ge42 to i64
  %or.l = trunc i64 %ge.i6443 to i1
  br i1 %or.l, label %or.merge, label %or.rhs

or.rhs:                                           ; preds = %merge33
  %input44 = load i64, ptr %input, align 4
  %p45 = load i64, ptr %p, align 4
  %call46 = call i64 @__tui_str_byte(i64 %input44, i64 %p45)
  %ne = icmp ne i64 %call46, 58
  %ne.i64 = zext i1 %ne to i64
  br label %or.merge

or.merge:                                         ; preds = %or.rhs, %merge33
  %or = phi i64 [ 1, %merge33 ], [ %ne.i64, %or.rhs ]
  %cond47 = trunc i64 %or to i1
  br i1 %cond47, label %then48, label %else49

then48:                                           ; preds = %or.merge
  %add51 = add i64 %call, 1
  ret i64 %add51

else49:                                           ; preds = %or.merge
  br label %merge50

merge50:                                          ; preds = %else49
  %p52 = load i64, ptr %p, align 4
  %add53 = add i64 %p52, 1
  store i64 %add53, ptr %p, align 4
  %input54 = load i64, ptr %input, align 4
  %p55 = load i64, ptr %p, align 4
  %call56 = call i64 @json_skip_value(i64 %input54, i64 %p55)
  store i64 %call56, ptr %p, align 4
  %input57 = load i64, ptr %input, align 4
  %p58 = load i64, ptr %p, align 4
  %call59 = call i64 @json_skip_whitespace(i64 %input57, i64 %p58)
  store i64 %call59, ptr %p, align 4
  %p60 = load i64, ptr %p, align 4
  %ge61 = icmp sge i64 %p60, %call
  %ge.i6462 = zext i1 %ge61 to i64
  %cond63 = trunc i64 %ge.i6462 to i1
  br i1 %cond63, label %then64, label %else65

then64:                                           ; preds = %merge50
  %add67 = add i64 %call, 1
  ret i64 %add67

else65:                                           ; preds = %merge50
  br label %merge66

merge66:                                          ; preds = %else65
  %input68 = load i64, ptr %input, align 4
  %p69 = load i64, ptr %p, align 4
  %call70 = call i64 @__tui_str_byte(i64 %input68, i64 %p69)
  %eq71 = icmp eq i64 %call70, 125
  %eq.i6472 = zext i1 %eq71 to i64
  %cond73 = trunc i64 %eq.i6472 to i1
  br i1 %cond73, label %then74, label %else75

then74:                                           ; preds = %merge66
  %p77 = load i64, ptr %p, align 4
  %add78 = add i64 %p77, 1
  ret i64 %add78

else75:                                           ; preds = %merge66
  br label %merge76

merge76:                                          ; preds = %else75
  %input79 = load i64, ptr %input, align 4
  %p80 = load i64, ptr %p, align 4
  %call81 = call i64 @__tui_str_byte(i64 %input79, i64 %p80)
  %ne82 = icmp ne i64 %call81, 44
  %ne.i6483 = zext i1 %ne82 to i64
  %cond84 = trunc i64 %ne.i6483 to i1
  br i1 %cond84, label %then85, label %else86

then85:                                           ; preds = %merge76
  %add88 = add i64 %call, 1
  ret i64 %add88

else86:                                           ; preds = %merge76
  br label %merge87

merge87:                                          ; preds = %else86
  %p89 = load i64, ptr %p, align 4
  %add90 = add i64 %p89, 1
  store i64 %add90, ptr %p, align 4
  br label %while.cond
}

define i64 @json_skip_array(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %p = alloca i64, align 8
  %pos2 = load i64, ptr %pos, align 4
  %add = add i64 %pos2, 1
  store i64 %add, ptr %p, align 4
  %input3 = load i64, ptr %input, align 4
  %p4 = load i64, ptr %p, align 4
  %call5 = call i64 @json_skip_whitespace(i64 %input3, i64 %p4)
  store i64 %call5, ptr %p, align 4
  %p6 = load i64, ptr %p, align 4
  %lt = icmp slt i64 %p6, %call
  %lt.i64 = zext i1 %lt to i64
  %and.l = trunc i64 %lt.i64 to i1
  br i1 %and.l, label %and.rhs, label %and.merge

and.rhs:                                          ; preds = %entry
  %input7 = load i64, ptr %input, align 4
  %p8 = load i64, ptr %p, align 4
  %call9 = call i64 @__tui_str_byte(i64 %input7, i64 %p8)
  %eq = icmp eq i64 %call9, 93
  %eq.i64 = zext i1 %eq to i64
  %and.r = trunc i64 %eq.i64 to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ]
  %cond = trunc i64 %and to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %and.merge
  %p10 = load i64, ptr %p, align 4
  %add11 = add i64 %p10, 1
  ret i64 %add11

else:                                             ; preds = %and.merge
  br label %merge

merge:                                            ; preds = %else
  br label %while.cond

while.cond:                                       ; preds = %merge68, %merge
  %p12 = load i64, ptr %p, align 4
  %lt13 = icmp slt i64 %p12, %call
  %lt.i6414 = zext i1 %lt13 to i64
  %cond15 = trunc i64 %lt.i6414 to i1
  br i1 %cond15, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input16 = load i64, ptr %input, align 4
  %p17 = load i64, ptr %p, align 4
  %call18 = call i64 @json_skip_value(i64 %input16, i64 %p17)
  store i64 %call18, ptr %p, align 4
  %input19 = load i64, ptr %input, align 4
  %p20 = load i64, ptr %p, align 4
  %call21 = call i64 @json_skip_whitespace(i64 %input19, i64 %p20)
  store i64 %call21, ptr %p, align 4
  %p22 = load i64, ptr %p, align 4
  %ge = icmp sge i64 %p22, %call
  %ge.i64 = zext i1 %ge to i64
  %cond23 = trunc i64 %ge.i64 to i1
  br i1 %cond23, label %then24, label %else25

while.end:                                        ; preds = %while.cond
  %add70 = add i64 %call, 1
  ret i64 %add70

then24:                                           ; preds = %while.body
  %add27 = add i64 %call, 1
  ret i64 %add27

else25:                                           ; preds = %while.body
  br label %merge26

merge26:                                          ; preds = %else25
  %input28 = load i64, ptr %input, align 4
  %p29 = load i64, ptr %p, align 4
  %call30 = call i64 @__tui_str_byte(i64 %input28, i64 %p29)
  %eq31 = icmp eq i64 %call30, 93
  %eq.i6432 = zext i1 %eq31 to i64
  %cond33 = trunc i64 %eq.i6432 to i1
  br i1 %cond33, label %then34, label %else35

then34:                                           ; preds = %merge26
  %p37 = load i64, ptr %p, align 4
  %add38 = add i64 %p37, 1
  ret i64 %add38

else35:                                           ; preds = %merge26
  br label %merge36

merge36:                                          ; preds = %else35
  %input39 = load i64, ptr %input, align 4
  %p40 = load i64, ptr %p, align 4
  %call41 = call i64 @__tui_str_byte(i64 %input39, i64 %p40)
  %ne = icmp ne i64 %call41, 44
  %ne.i64 = zext i1 %ne to i64
  %cond42 = trunc i64 %ne.i64 to i1
  br i1 %cond42, label %then43, label %else44

then43:                                           ; preds = %merge36
  %add46 = add i64 %call, 1
  ret i64 %add46

else44:                                           ; preds = %merge36
  br label %merge45

merge45:                                          ; preds = %else44
  %p47 = load i64, ptr %p, align 4
  %add48 = add i64 %p47, 1
  store i64 %add48, ptr %p, align 4
  %input49 = load i64, ptr %input, align 4
  %p50 = load i64, ptr %p, align 4
  %call51 = call i64 @json_skip_whitespace(i64 %input49, i64 %p50)
  store i64 %call51, ptr %p, align 4
  %p52 = load i64, ptr %p, align 4
  %ge53 = icmp sge i64 %p52, %call
  %ge.i6454 = zext i1 %ge53 to i64
  %cond55 = trunc i64 %ge.i6454 to i1
  br i1 %cond55, label %then56, label %else57

then56:                                           ; preds = %merge45
  %add59 = add i64 %call, 1
  ret i64 %add59

else57:                                           ; preds = %merge45
  br label %merge58

merge58:                                          ; preds = %else57
  %input60 = load i64, ptr %input, align 4
  %p61 = load i64, ptr %p, align 4
  %call62 = call i64 @__tui_str_byte(i64 %input60, i64 %p61)
  %eq63 = icmp eq i64 %call62, 93
  %eq.i6464 = zext i1 %eq63 to i64
  %cond65 = trunc i64 %eq.i6464 to i1
  br i1 %cond65, label %then66, label %else67

then66:                                           ; preds = %merge58
  %add69 = add i64 %call, 1
  ret i64 %add69

else67:                                           ; preds = %merge58
  br label %merge68

merge68:                                          ; preds = %else67
  br label %while.cond
}

define i64 @json_pool_parse(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @yy_parse(i64 %input1)
  ret i64 %call
}

define internal i64 @pool_root_tag(i64 %0) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %pool1 = load i64, ptr %pool, align 4
  %call = call i64 @pool_count(i64 %pool1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %call2 = call i64 @T_NULL()
  %call3 = call i64 @make_tag(i64 %call2, i64 0)
  ret i64 %call3

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %pool4 = load i64, ptr %pool, align 4
  %pool5 = load i64, ptr %pool, align 4
  %call6 = call i64 @__tui_buf_load(i64 %pool5, i64 24)
  %call7 = call i64 @pool_tag(i64 %pool4, i64 %call6)
  ret i64 %call7
}

define i64 @json_pool_type(i64 %0) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %pool1 = load i64, ptr %pool, align 4
  %call = call i64 @pool_root_tag(i64 %pool1)
  %call2 = call i64 @tag_type(i64 %call)
  %call3 = call i64 @T_OBJECT()
  %eq = icmp eq i64 %call2, %call3
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call4 = call i64 @T_ARRAY()
  %eq5 = icmp eq i64 %call2, %call4
  %eq.i646 = zext i1 %eq5 to i64
  %cond7 = trunc i64 %eq.i646 to i1
  br i1 %cond7, label %then8, label %else9

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)

else9:                                            ; preds = %merge
  br label %merge10

merge10:                                          ; preds = %else9
  %call11 = call i64 @T_STRING()
  %eq12 = icmp eq i64 %call2, %call11
  %eq.i6413 = zext i1 %eq12 to i64
  %cond14 = trunc i64 %eq.i6413 to i1
  br i1 %cond14, label %then15, label %else16

then15:                                           ; preds = %merge10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)

else16:                                           ; preds = %merge10
  br label %merge17

merge17:                                          ; preds = %else16
  %call18 = call i64 @T_NUMBER()
  %eq19 = icmp eq i64 %call2, %call18
  %eq.i6420 = zext i1 %eq19 to i64
  %cond21 = trunc i64 %eq.i6420 to i1
  br i1 %cond21, label %then22, label %else23

then22:                                           ; preds = %merge17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)

else23:                                           ; preds = %merge17
  br label %merge24

merge24:                                          ; preds = %else23
  %call25 = call i64 @T_BOOL()
  %eq26 = icmp eq i64 %call2, %call25
  %eq.i6427 = zext i1 %eq26 to i64
  %cond28 = trunc i64 %eq.i6427 to i1
  br i1 %cond28, label %then29, label %else30

then29:                                           ; preds = %merge24
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)

else30:                                           ; preds = %merge24
  br label %merge31

merge31:                                          ; preds = %else30
  %call32 = call i64 @T_NULL()
  %eq33 = icmp eq i64 %call2, %call32
  %eq.i6434 = zext i1 %eq33 to i64
  %cond35 = trunc i64 %eq.i6434 to i1
  br i1 %cond35, label %then36, label %else37

then36:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)

else37:                                           ; preds = %merge31
  br label %merge38

merge38:                                          ; preds = %else37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)
}

define i64 @json_pool_object_get(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pool = alloca i64, align 8
  store i64 %1, ptr %pool, align 4
  %key = alloca i64, align 8
  store i64 %2, ptr %key, align 4
  %pool1 = load i64, ptr %pool, align 4
  %call = call i64 @pool_root_tag(i64 %pool1)
  %call2 = call i64 @tag_type(i64 %call)
  %call3 = call i64 @T_OBJECT()
  %ne = icmp ne i64 %call2, %call3
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call4 = call i64 @tag_aux(i64 %call)
  %pool5 = load i64, ptr %pool, align 4
  %pool6 = load i64, ptr %pool, align 4
  %call7 = call i64 @__tui_buf_load(i64 %pool6, i64 24)
  %call8 = call i64 @pool_payload(i64 %pool5, i64 %call7)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  %ci = alloca i64, align 8
  store i64 %call8, ptr %ci, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge25, %merge
  %i9 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i9, %call4
  %lt.i64 = zext i1 %lt to i64
  %cond10 = trunc i64 %lt.i64 to i1
  br i1 %cond10, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %pool11 = load i64, ptr %pool, align 4
  %ci12 = load i64, ptr %ci, align 4
  %call13 = call i64 @pool_tag(i64 %pool11, i64 %ci12)
  %call14 = call i64 @tag_aux(i64 %call13)
  %pool15 = load i64, ptr %pool, align 4
  %ci16 = load i64, ptr %ci, align 4
  %call17 = call i64 @pool_payload(i64 %pool15, i64 %ci16)
  %input18 = load i64, ptr %input, align 4
  %add = add i64 %call17, %call14
  %call19 = call i64 @slice(i64 %input18, i64 %call17, i64 %add)
  %key20 = load i64, ptr %key, align 4
  %call21 = call i64 @str_eq(i64 %call19, i64 %key20)
  %eq = icmp eq i64 %call21, 1
  %eq.i64 = zext i1 %eq to i64
  %cond22 = trunc i64 %eq.i64 to i1
  br i1 %cond22, label %then23, label %else24

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)

then23:                                           ; preds = %while.body
  %input26 = load i64, ptr %input, align 4
  %pool27 = load i64, ptr %pool, align 4
  %ci28 = load i64, ptr %ci, align 4
  %add29 = add i64 %ci28, 1
  %call30 = call i64 @pool_val_to_json(i64 %input26, i64 %pool27, i64 %add29)
  ret i64 %call30

else24:                                           ; preds = %while.body
  br label %merge25

merge25:                                          ; preds = %else24
  %pool31 = load i64, ptr %pool, align 4
  %ci32 = load i64, ptr %ci, align 4
  %add33 = add i64 %ci32, 1
  %call34 = call i64 @pool_skip_subtree(i64 %pool31, i64 %add33)
  store i64 %call34, ptr %ci, align 4
  %i35 = load i64, ptr %i, align 4
  %add36 = add i64 %i35, 1
  store i64 %add36, ptr %i, align 4
  br label %while.cond
}

define internal i64 @pool_val_to_json(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pool = alloca i64, align 8
  store i64 %1, ptr %pool, align 4
  %idx = alloca i64, align 8
  store i64 %2, ptr %idx, align 4
  %pool1 = load i64, ptr %pool, align 4
  %idx2 = load i64, ptr %idx, align 4
  %call = call i64 @pool_tag(i64 %pool1, i64 %idx2)
  %call3 = call i64 @tag_type(i64 %call)
  %pool4 = load i64, ptr %pool, align 4
  %idx5 = load i64, ptr %idx, align 4
  %call6 = call i64 @pool_payload(i64 %pool4, i64 %idx5)
  %call7 = call i64 @T_NULL()
  %eq = icmp eq i64 %call3, %call7
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call8 = call i64 @T_BOOL()
  %eq9 = icmp eq i64 %call3, %call8
  %eq.i6410 = zext i1 %eq9 to i64
  %cond11 = trunc i64 %eq.i6410 to i1
  br i1 %cond11, label %then12, label %else13

then12:                                           ; preds = %merge
  %eq15 = icmp eq i64 %call6, 1
  %eq.i6416 = zext i1 %eq15 to i64
  %cond17 = trunc i64 %eq.i6416 to i1
  br i1 %cond17, label %then18, label %else19

else13:                                           ; preds = %merge
  br label %merge14

merge14:                                          ; preds = %else13
  %call21 = call i64 @T_NUMBER()
  %eq22 = icmp eq i64 %call3, %call21
  %eq.i6423 = zext i1 %eq22 to i64
  %cond24 = trunc i64 %eq.i6423 to i1
  br i1 %cond24, label %then25, label %else26

then18:                                           ; preds = %then12
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)

else19:                                           ; preds = %then12
  br label %merge20

merge20:                                          ; preds = %else19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)

then25:                                           ; preds = %merge14
  %call28 = call i64 @json_format_i64(i64 %call6)
  ret i64 %call28

else26:                                           ; preds = %merge14
  br label %merge27

merge27:                                          ; preds = %else26
  %call29 = call i64 @T_STRING()
  %eq30 = icmp eq i64 %call3, %call29
  %eq.i6431 = zext i1 %eq30 to i64
  %cond32 = trunc i64 %eq.i6431 to i1
  br i1 %cond32, label %then33, label %else34

then33:                                           ; preds = %merge27
  %call36 = call i64 @tag_aux(i64 %call)
  %call37 = call i64 @json_dq_char()
  %input38 = load i64, ptr %input, align 4
  %add = add i64 %call6, %call36
  %call39 = call i64 @slice(i64 %input38, i64 %call6, i64 %add)
  %call40 = call i64 @json_cat(i64 %call37, i64 %call39)
  %call41 = call i64 @json_cat(i64 %call40, i64 %call37)
  ret i64 %call41

else34:                                           ; preds = %merge27
  br label %merge35

merge35:                                          ; preds = %else34
  %call42 = call i64 @T_OBJECT()
  %eq43 = icmp eq i64 %call3, %call42
  %eq.i6444 = zext i1 %eq43 to i64
  %or.l = trunc i64 %eq.i6444 to i1
  br i1 %or.l, label %or.merge, label %or.rhs

or.rhs:                                           ; preds = %merge35
  %call45 = call i64 @T_ARRAY()
  %eq46 = icmp eq i64 %call3, %call45
  %eq.i6447 = zext i1 %eq46 to i64
  br label %or.merge

or.merge:                                         ; preds = %or.rhs, %merge35
  %or = phi i64 [ 1, %merge35 ], [ %eq.i6447, %or.rhs ]
  %cond48 = trunc i64 %or to i1
  br i1 %cond48, label %then49, label %else50

then49:                                           ; preds = %or.merge
  %input52 = load i64, ptr %input, align 4
  %pool53 = load i64, ptr %pool, align 4
  %idx54 = load i64, ptr %idx, align 4
  %call55 = call i64 @pool_container_to_json(i64 %input52, i64 %pool53, i64 %idx54)
  ret i64 %call55

else50:                                           ; preds = %or.merge
  br label %merge51

merge51:                                          ; preds = %else50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)
}

define internal i64 @pool_skip_subtree(i64 %0, i64 %1) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %pool1 = load i64, ptr %pool, align 4
  %idx2 = load i64, ptr %idx, align 4
  %call = call i64 @pool_tag(i64 %pool1, i64 %idx2)
  %call3 = call i64 @tag_type(i64 %call)
  %call4 = call i64 @T_NULL()
  %eq = icmp eq i64 %call3, %call4
  %eq.i64 = zext i1 %eq to i64
  %or.l = trunc i64 %eq.i64 to i1
  br i1 %or.l, label %or.merge, label %or.rhs

or.rhs:                                           ; preds = %entry
  %call5 = call i64 @T_BOOL()
  %eq6 = icmp eq i64 %call3, %call5
  %eq.i647 = zext i1 %eq6 to i64
  br label %or.merge

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i647, %or.rhs ]
  %or.l8 = trunc i64 %or to i1
  br i1 %or.l8, label %or.merge10, label %or.rhs9

or.rhs9:                                          ; preds = %or.merge
  %call11 = call i64 @T_NUMBER()
  %eq12 = icmp eq i64 %call3, %call11
  %eq.i6413 = zext i1 %eq12 to i64
  br label %or.merge10

or.merge10:                                       ; preds = %or.rhs9, %or.merge
  %or14 = phi i64 [ 1, %or.merge ], [ %eq.i6413, %or.rhs9 ]
  %or.l15 = trunc i64 %or14 to i1
  br i1 %or.l15, label %or.merge17, label %or.rhs16

or.rhs16:                                         ; preds = %or.merge10
  %call18 = call i64 @T_STRING()
  %eq19 = icmp eq i64 %call3, %call18
  %eq.i6420 = zext i1 %eq19 to i64
  br label %or.merge17

or.merge17:                                       ; preds = %or.rhs16, %or.merge10
  %or21 = phi i64 [ 1, %or.merge10 ], [ %eq.i6420, %or.rhs16 ]
  %or.l22 = trunc i64 %or21 to i1
  br i1 %or.l22, label %or.merge24, label %or.rhs23

or.rhs23:                                         ; preds = %or.merge17
  %call25 = call i64 @T_KEY()
  %eq26 = icmp eq i64 %call3, %call25
  %eq.i6427 = zext i1 %eq26 to i64
  br label %or.merge24

or.merge24:                                       ; preds = %or.rhs23, %or.merge17
  %or28 = phi i64 [ 1, %or.merge17 ], [ %eq.i6427, %or.rhs23 ]
  %cond = trunc i64 %or28 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %or.merge24
  %idx29 = load i64, ptr %idx, align 4
  %add = add i64 %idx29, 1
  ret i64 %add

else:                                             ; preds = %or.merge24
  br label %merge

merge:                                            ; preds = %else
  %call30 = call i64 @T_OBJECT()
  %eq31 = icmp eq i64 %call3, %call30
  %eq.i6432 = zext i1 %eq31 to i64
  %cond33 = trunc i64 %eq.i6432 to i1
  br i1 %cond33, label %then34, label %else35

then34:                                           ; preds = %merge
  %call37 = call i64 @tag_aux(i64 %call)
  %ci = alloca i64, align 8
  %idx38 = load i64, ptr %idx, align 4
  %add39 = add i64 %idx38, 1
  store i64 %add39, ptr %ci, align 4
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

else35:                                           ; preds = %merge
  br label %merge36

merge36:                                          ; preds = %else35
  %call50 = call i64 @T_ARRAY()
  %eq51 = icmp eq i64 %call3, %call50
  %eq.i6452 = zext i1 %eq51 to i64
  %cond53 = trunc i64 %eq.i6452 to i1
  br i1 %cond53, label %then54, label %else55

while.cond:                                       ; preds = %while.body, %then34
  %i40 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i40, %call37
  %lt.i64 = zext i1 %lt to i64
  %cond41 = trunc i64 %lt.i64 to i1
  br i1 %cond41, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %ci42 = load i64, ptr %ci, align 4
  %add43 = add i64 %ci42, 1
  store i64 %add43, ptr %ci, align 4
  %pool44 = load i64, ptr %pool, align 4
  %ci45 = load i64, ptr %ci, align 4
  %call46 = call i64 @pool_skip_subtree(i64 %pool44, i64 %ci45)
  store i64 %call46, ptr %ci, align 4
  %i47 = load i64, ptr %i, align 4
  %add48 = add i64 %i47, 1
  store i64 %add48, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %ci49 = load i64, ptr %ci, align 4
  ret i64 %ci49

then54:                                           ; preds = %merge36
  %call57 = call i64 @tag_aux(i64 %call)
  %ci58 = alloca i64, align 8
  %idx59 = load i64, ptr %idx, align 4
  %add60 = add i64 %idx59, 1
  store i64 %add60, ptr %ci58, align 4
  %i61 = alloca i64, align 8
  store i64 0, ptr %i61, align 4
  br label %while.cond62

else55:                                           ; preds = %merge36
  br label %merge56

merge56:                                          ; preds = %else55
  %idx75 = load i64, ptr %idx, align 4
  %add76 = add i64 %idx75, 1
  ret i64 %add76

while.cond62:                                     ; preds = %while.body63, %then54
  %i65 = load i64, ptr %i61, align 4
  %lt66 = icmp slt i64 %i65, %call57
  %lt.i6467 = zext i1 %lt66 to i64
  %cond68 = trunc i64 %lt.i6467 to i1
  br i1 %cond68, label %while.body63, label %while.end64

while.body63:                                     ; preds = %while.cond62
  %pool69 = load i64, ptr %pool, align 4
  %ci70 = load i64, ptr %ci58, align 4
  %call71 = call i64 @pool_skip_subtree(i64 %pool69, i64 %ci70)
  store i64 %call71, ptr %ci58, align 4
  %i72 = load i64, ptr %i61, align 4
  %add73 = add i64 %i72, 1
  store i64 %add73, ptr %i61, align 4
  br label %while.cond62

while.end64:                                      ; preds = %while.cond62
  %ci74 = load i64, ptr %ci58, align 4
  ret i64 %ci74
}

define i64 @json_pool_object_count(i64 %0) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %pool1 = load i64, ptr %pool, align 4
  %call = call i64 @pool_root_tag(i64 %pool1)
  %call2 = call i64 @tag_type(i64 %call)
  %call3 = call i64 @T_OBJECT()
  %ne = icmp ne i64 %call2, %call3
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call4 = call i64 @tag_aux(i64 %call)
  ret i64 %call4
}

define i64 @json_pool_object_keys(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pool = alloca i64, align 8
  store i64 %1, ptr %pool, align 4
  %pool1 = load i64, ptr %pool, align 4
  %call = call i64 @pool_root_tag(i64 %pool1)
  %call2 = call i64 @tag_type(i64 %call)
  %call3 = call i64 @T_OBJECT()
  %ne = icmp ne i64 %call2, %call3
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call4 = call i64 @tag_aux(i64 %call)
  %pool5 = load i64, ptr %pool, align 4
  %pool6 = load i64, ptr %pool, align 4
  %call7 = call i64 @__tui_buf_load(i64 %pool6, i64 24)
  %call8 = call i64 @pool_payload(i64 %pool5, i64 %call7)
  %result = alloca i64, align 8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %result, align 4
  %is_first = alloca i64, align 8
  store i64 1, ptr %is_first, align 4
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  %ci = alloca i64, align 8
  store i64 %call8, ptr %ci, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge24, %merge
  %i9 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i9, %call4
  %lt.i64 = zext i1 %lt to i64
  %cond10 = trunc i64 %lt.i64 to i1
  br i1 %cond10, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %pool11 = load i64, ptr %pool, align 4
  %ci12 = load i64, ptr %ci, align 4
  %call13 = call i64 @pool_tag(i64 %pool11, i64 %ci12)
  %call14 = call i64 @tag_aux(i64 %call13)
  %pool15 = load i64, ptr %pool, align 4
  %ci16 = load i64, ptr %ci, align 4
  %call17 = call i64 @pool_payload(i64 %pool15, i64 %ci16)
  %input18 = load i64, ptr %input, align 4
  %add = add i64 %call17, %call14
  %call19 = call i64 @slice(i64 %input18, i64 %call17, i64 %add)
  %is_first20 = load i64, ptr %is_first, align 4
  %cond21 = trunc i64 %is_first20 to i1
  br i1 %cond21, label %then22, label %else23

while.end:                                        ; preds = %while.cond
  %result34 = load i64, ptr %result, align 4
  ret i64 %result34

then22:                                           ; preds = %while.body
  store i64 %call19, ptr %result, align 4
  store i64 0, ptr %is_first, align 4
  br label %merge24

else23:                                           ; preds = %while.body
  %result25 = load i64, ptr %result, align 4
  %call26 = call i64 @json_cat(i64 %result25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64))
  %call27 = call i64 @json_cat(i64 %call26, i64 %call19)
  store i64 %call27, ptr %result, align 4
  br label %merge24

merge24:                                          ; preds = %else23, %then22
  %ifval = phi i64 [ 0, %then22 ], [ %call27, %else23 ]
  %pool28 = load i64, ptr %pool, align 4
  %ci29 = load i64, ptr %ci, align 4
  %add30 = add i64 %ci29, 1
  %call31 = call i64 @pool_skip_subtree(i64 %pool28, i64 %add30)
  store i64 %call31, ptr %ci, align 4
  %i32 = load i64, ptr %i, align 4
  %add33 = add i64 %i32, 1
  store i64 %add33, ptr %i, align 4
  br label %while.cond
}

define i64 @json_pool_array_get(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pool = alloca i64, align 8
  store i64 %1, ptr %pool, align 4
  %idx = alloca i64, align 8
  store i64 %2, ptr %idx, align 4
  %pool1 = load i64, ptr %pool, align 4
  %call = call i64 @pool_root_tag(i64 %pool1)
  %call2 = call i64 @tag_type(i64 %call)
  %call3 = call i64 @T_ARRAY()
  %ne = icmp ne i64 %call2, %call3
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call4 = call i64 @tag_aux(i64 %call)
  %idx5 = load i64, ptr %idx, align 4
  %ge = icmp sge i64 %idx5, %call4
  %ge.i64 = zext i1 %ge to i64
  %or.l = trunc i64 %ge.i64 to i1
  br i1 %or.l, label %or.merge, label %or.rhs

or.rhs:                                           ; preds = %merge
  %idx6 = load i64, ptr %idx, align 4
  %lt = icmp slt i64 %idx6, 0
  %lt.i64 = zext i1 %lt to i64
  br label %or.merge

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %lt.i64, %or.rhs ]
  %cond7 = trunc i64 %or to i1
  br i1 %cond7, label %then8, label %else9

then8:                                            ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)

else9:                                            ; preds = %or.merge
  br label %merge10

merge10:                                          ; preds = %else9
  %pool11 = load i64, ptr %pool, align 4
  %pool12 = load i64, ptr %pool, align 4
  %call13 = call i64 @__tui_buf_load(i64 %pool12, i64 24)
  %call14 = call i64 @pool_payload(i64 %pool11, i64 %call13)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  %ci = alloca i64, align 8
  store i64 %call14, ptr %ci, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %merge10
  %i15 = load i64, ptr %i, align 4
  %idx16 = load i64, ptr %idx, align 4
  %lt17 = icmp slt i64 %i15, %idx16
  %lt.i6418 = zext i1 %lt17 to i64
  %cond19 = trunc i64 %lt.i6418 to i1
  br i1 %cond19, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %pool20 = load i64, ptr %pool, align 4
  %ci21 = load i64, ptr %ci, align 4
  %call22 = call i64 @pool_skip_subtree(i64 %pool20, i64 %ci21)
  store i64 %call22, ptr %ci, align 4
  %i23 = load i64, ptr %i, align 4
  %add = add i64 %i23, 1
  store i64 %add, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %input24 = load i64, ptr %input, align 4
  %pool25 = load i64, ptr %pool, align 4
  %ci26 = load i64, ptr %ci, align 4
  %call27 = call i64 @pool_val_to_json(i64 %input24, i64 %pool25, i64 %ci26)
  ret i64 %call27
}

define i64 @json_pool_array_count(i64 %0) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %pool1 = load i64, ptr %pool, align 4
  %call = call i64 @pool_root_tag(i64 %pool1)
  %call2 = call i64 @tag_type(i64 %call)
  %call3 = call i64 @T_ARRAY()
  %ne = icmp ne i64 %call2, %call3
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call4 = call i64 @tag_aux(i64 %call)
  ret i64 %call4
}

define i64 @json_object_get(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %key = alloca i64, align 8
  store i64 %1, ptr %key, align 4
  %input1 = load i64, ptr %input, align 4
  %input2 = load i64, ptr %input, align 4
  %call = call i64 @yy_parse(i64 %input2)
  %key3 = load i64, ptr %key, align 4
  %call4 = call i64 @json_pool_object_get(i64 %input1, i64 %call, i64 %key3)
  ret i64 %call4
}

define i64 @json_object_count(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @yy_parse(i64 %input1)
  %call2 = call i64 @json_pool_object_count(i64 %call)
  ret i64 %call2
}

define i64 @json_object_keys(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %input2 = load i64, ptr %input, align 4
  %call = call i64 @yy_parse(i64 %input2)
  %call3 = call i64 @json_pool_object_keys(i64 %input1, i64 %call)
  ret i64 %call3
}

define i64 @json_array_get(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %input1 = load i64, ptr %input, align 4
  %input2 = load i64, ptr %input, align 4
  %call = call i64 @yy_parse(i64 %input2)
  %idx3 = load i64, ptr %idx, align 4
  %call4 = call i64 @json_pool_array_get(i64 %input1, i64 %call, i64 %idx3)
  ret i64 %call4
}

define i64 @json_array_count(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @yy_parse(i64 %input1)
  %call2 = call i64 @json_pool_array_count(i64 %call)
  ret i64 %call2
}

define i64 @json_validate(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %p = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0)
  store i64 %call3, ptr %p, align 4
  %p4 = load i64, ptr %p, align 4
  %ge = icmp sge i64 %p4, %call
  %ge.i64 = zext i1 %ge to i64
  %cond5 = trunc i64 %ge.i64 to i1
  br i1 %cond5, label %then6, label %else7

then6:                                            ; preds = %merge
  ret i64 0

else7:                                            ; preds = %merge
  br label %merge8

merge8:                                           ; preds = %else7
  %input9 = load i64, ptr %input, align 4
  %p10 = load i64, ptr %p, align 4
  %call11 = call i64 @json_skip_value(i64 %input9, i64 %p10)
  %input12 = load i64, ptr %input, align 4
  %call13 = call i64 @json_skip_whitespace(i64 %input12, i64 %call11)
  %eq14 = icmp eq i64 %call13, %call
  %eq.i6415 = zext i1 %eq14 to i64
  ret i64 %eq.i6415
}

define i64 @json_parse_value_at(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %p = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %pos3 = load i64, ptr %pos, align 4
  %call4 = call i64 @json_skip_whitespace(i64 %input2, i64 %pos3)
  store i64 %call4, ptr %p, align 4
  %p5 = load i64, ptr %p, align 4
  %ge = icmp sge i64 %p5, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input6 = load i64, ptr %input, align 4
  %p7 = load i64, ptr %p, align 4
  %call8 = call i64 @json_skip_value(i64 %input6, i64 %p7)
  %p9 = load i64, ptr %p, align 4
  %eq = icmp eq i64 %call8, %p9
  %eq.i64 = zext i1 %eq to i64
  %cond10 = trunc i64 %eq.i64 to i1
  br i1 %cond10, label %then11, label %else12

then11:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)

else12:                                           ; preds = %merge
  br label %merge13

merge13:                                          ; preds = %else12
  %input14 = load i64, ptr %input, align 4
  %p15 = load i64, ptr %p, align 4
  %call16 = call i64 @slice(i64 %input14, i64 %p15, i64 %call8)
  ret i64 %call16
}

define internal i64 @json_format_i64(i64 %0) {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 4
  %val1 = load i64, ptr %val, align 4
  %eq = icmp eq i64 %val1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %v = alloca i64, align 8
  %val2 = load i64, ptr %val, align 4
  store i64 %val2, ptr %v, align 4
  %neg = alloca i64, align 8
  store i64 0, ptr %neg, align 4
  %v3 = load i64, ptr %v, align 4
  %lt = icmp slt i64 %v3, 0
  %lt.i64 = zext i1 %lt to i64
  %cond4 = trunc i64 %lt.i64 to i1
  br i1 %cond4, label %then5, label %else6

then5:                                            ; preds = %merge
  store i64 1, ptr %neg, align 4
  %v8 = load i64, ptr %v, align 4
  %sub = sub i64 0, %v8
  store i64 %sub, ptr %v, align 4
  br label %merge7

else6:                                            ; preds = %merge
  br label %merge7

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ]
  %result = alloca i64, align 8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), ptr %result, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %merge7
  %v9 = load i64, ptr %v, align 4
  %gt = icmp sgt i64 %v9, 0
  %gt.i64 = zext i1 %gt to i64
  %cond10 = trunc i64 %gt.i64 to i1
  br i1 %cond10, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %v11 = load i64, ptr %v, align 4
  %rem = srem i64 %v11, 10
  %add = add i64 %rem, 1
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %rem, i64 %add)
  %result12 = load i64, ptr %result, align 4
  %call13 = call i64 @json_cat(i64 %call, i64 %result12)
  store i64 %call13, ptr %result, align 4
  %v14 = load i64, ptr %v, align 4
  %div = sdiv i64 %v14, 10
  store i64 %div, ptr %v, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %neg15 = load i64, ptr %neg, align 4
  %cond16 = trunc i64 %neg15 to i1
  br i1 %cond16, label %then17, label %else18

then17:                                           ; preds = %while.end
  %result20 = load i64, ptr %result, align 4
  %call21 = call i64 @json_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 %result20)
  ret i64 %call21

else18:                                           ; preds = %while.end
  br label %merge19

merge19:                                          ; preds = %else18
  %result22 = load i64, ptr %result, align 4
  ret i64 %result22
}

define internal i64 @pool_container_to_json(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pool = alloca i64, align 8
  store i64 %1, ptr %pool, align 4
  %idx = alloca i64, align 8
  store i64 %2, ptr %idx, align 4
  %pool1 = load i64, ptr %pool, align 4
  %idx2 = load i64, ptr %idx, align 4
  %call = call i64 @pool_tag(i64 %pool1, i64 %idx2)
  %call3 = call i64 @tag_type(i64 %call)
  %call4 = call i64 @tag_aux(i64 %call)
  %call5 = call i64 @T_OBJECT()
  %eq = icmp eq i64 %call3, %call5
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %eq6 = icmp eq i64 %call4, 0
  %eq.i647 = zext i1 %eq6 to i64
  %cond8 = trunc i64 %eq.i647 to i1
  br i1 %cond8, label %then9, label %else10

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call56 = call i64 @T_ARRAY()
  %eq57 = icmp eq i64 %call3, %call56
  %eq.i6458 = zext i1 %eq57 to i64
  %cond59 = trunc i64 %eq.i6458 to i1
  br i1 %cond59, label %then60, label %else61

then9:                                            ; preds = %then
  %call12 = call i64 @json_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64))
  ret i64 %call12

else10:                                           ; preds = %then
  br label %merge11

merge11:                                          ; preds = %else10
  %result = alloca i64, align 8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %result, align 4
  %pool13 = load i64, ptr %pool, align 4
  %idx14 = load i64, ptr %idx, align 4
  %call15 = call i64 @pool_payload(i64 %pool13, i64 %idx14)
  %ci = alloca i64, align 8
  store i64 %call15, ptr %ci, align 4
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge22, %merge11
  %i16 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i16, %call4
  %lt.i64 = zext i1 %lt to i64
  %cond17 = trunc i64 %lt.i64 to i1
  br i1 %cond17, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i18 = load i64, ptr %i, align 4
  %gt = icmp sgt i64 %i18, 0
  %gt.i64 = zext i1 %gt to i64
  %cond19 = trunc i64 %gt.i64 to i1
  br i1 %cond19, label %then20, label %else21

while.end:                                        ; preds = %while.cond
  %result54 = load i64, ptr %result, align 4
  %call55 = call i64 @json_cat(i64 %result54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64))
  ret i64 %call55

then20:                                           ; preds = %while.body
  %result23 = load i64, ptr %result, align 4
  %call24 = call i64 @json_cat(i64 %result23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64))
  store i64 %call24, ptr %result, align 4
  br label %merge22

else21:                                           ; preds = %while.body
  br label %merge22

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %call24, %then20 ], [ 0, %else21 ]
  %pool25 = load i64, ptr %pool, align 4
  %ci26 = load i64, ptr %ci, align 4
  %call27 = call i64 @pool_tag(i64 %pool25, i64 %ci26)
  %pool28 = load i64, ptr %pool, align 4
  %ci29 = load i64, ptr %ci, align 4
  %call30 = call i64 @pool_payload(i64 %pool28, i64 %ci29)
  %call31 = call i64 @tag_aux(i64 %call27)
  %call32 = call i64 @json_dq_char()
  %input33 = load i64, ptr %input, align 4
  %add = add i64 %call30, %call31
  %call34 = call i64 @slice(i64 %input33, i64 %call30, i64 %add)
  %result35 = load i64, ptr %result, align 4
  %call36 = call i64 @json_cat(i64 %call32, i64 %call34)
  %call37 = call i64 @json_cat(i64 %call36, i64 %call32)
  %call38 = call i64 @json_cat(i64 %result35, i64 %call37)
  store i64 %call38, ptr %result, align 4
  %result39 = load i64, ptr %result, align 4
  %call40 = call i64 @json_cat(i64 %result39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64))
  store i64 %call40, ptr %result, align 4
  %ci41 = load i64, ptr %ci, align 4
  %add42 = add i64 %ci41, 1
  store i64 %add42, ptr %ci, align 4
  %result43 = load i64, ptr %result, align 4
  %input44 = load i64, ptr %input, align 4
  %pool45 = load i64, ptr %pool, align 4
  %ci46 = load i64, ptr %ci, align 4
  %call47 = call i64 @pool_val_to_json(i64 %input44, i64 %pool45, i64 %ci46)
  %call48 = call i64 @json_cat(i64 %result43, i64 %call47)
  store i64 %call48, ptr %result, align 4
  %pool49 = load i64, ptr %pool, align 4
  %ci50 = load i64, ptr %ci, align 4
  %call51 = call i64 @pool_skip_subtree(i64 %pool49, i64 %ci50)
  store i64 %call51, ptr %ci, align 4
  %i52 = load i64, ptr %i, align 4
  %add53 = add i64 %i52, 1
  store i64 %add53, ptr %i, align 4
  br label %while.cond

then60:                                           ; preds = %merge
  %eq63 = icmp eq i64 %call4, 0
  %eq.i6464 = zext i1 %eq63 to i64
  %cond65 = trunc i64 %eq.i6464 to i1
  br i1 %cond65, label %then66, label %else67

else61:                                           ; preds = %merge
  br label %merge62

merge62:                                          ; preds = %else61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)

then66:                                           ; preds = %then60
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)

else67:                                           ; preds = %then60
  br label %merge68

merge68:                                          ; preds = %else67
  %result69 = alloca i64, align 8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %result69, align 4
  %ci70 = alloca i64, align 8
  %idx71 = load i64, ptr %idx, align 4
  %add72 = add i64 %idx71, 1
  store i64 %add72, ptr %ci70, align 4
  %i73 = alloca i64, align 8
  store i64 0, ptr %i73, align 4
  br label %while.cond74

while.cond74:                                     ; preds = %merge87, %merge68
  %i77 = load i64, ptr %i73, align 4
  %lt78 = icmp slt i64 %i77, %call4
  %lt.i6479 = zext i1 %lt78 to i64
  %cond80 = trunc i64 %lt.i6479 to i1
  br i1 %cond80, label %while.body75, label %while.end76

while.body75:                                     ; preds = %while.cond74
  %i81 = load i64, ptr %i73, align 4
  %gt82 = icmp sgt i64 %i81, 0
  %gt.i6483 = zext i1 %gt82 to i64
  %cond84 = trunc i64 %gt.i6483 to i1
  br i1 %cond84, label %then85, label %else86

while.end76:                                      ; preds = %while.cond74
  %result102 = load i64, ptr %result69, align 4
  %call103 = call i64 @json_cat(i64 %result102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64))
  ret i64 %call103

then85:                                           ; preds = %while.body75
  %result88 = load i64, ptr %result69, align 4
  %call89 = call i64 @json_cat(i64 %result88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64))
  store i64 %call89, ptr %result69, align 4
  br label %merge87

else86:                                           ; preds = %while.body75
  br label %merge87

merge87:                                          ; preds = %else86, %then85
  %ifval90 = phi i64 [ %call89, %then85 ], [ 0, %else86 ]
  %result91 = load i64, ptr %result69, align 4
  %input92 = load i64, ptr %input, align 4
  %pool93 = load i64, ptr %pool, align 4
  %ci94 = load i64, ptr %ci70, align 4
  %call95 = call i64 @pool_val_to_json(i64 %input92, i64 %pool93, i64 %ci94)
  %call96 = call i64 @json_cat(i64 %result91, i64 %call95)
  store i64 %call96, ptr %result69, align 4
  %pool97 = load i64, ptr %pool, align 4
  %ci98 = load i64, ptr %ci70, align 4
  %call99 = call i64 @pool_skip_subtree(i64 %pool97, i64 %ci98)
  store i64 %call99, ptr %ci70, align 4
  %i100 = load i64, ptr %i73, align 4
  %add101 = add i64 %i100, 1
  store i64 %add101, ptr %i73, align 4
  br label %while.cond74
}
