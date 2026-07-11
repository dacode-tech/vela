; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/tier2/parse.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/tier2/parse.vl"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\t\00" }>
@.vstr.9 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\r\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"object\00" }>
@.vstr.18 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"array\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"number\00" }>
@.vstr.21 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer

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

declare i64 @json_cat(i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @json_structural_scan_gated(i64)

declare i64 @json_structural_count(i64)

declare i64 @json_structural_get(i64, i64)

declare i64 @json_structural_char_at(i64, i64, i64)

declare i64 @json_structural_valid(i64, i64)

declare i64 @json_tape_build(i64)

declare i64 @json_tape_count(i64)

declare i64 @json_tape_tag(i64, i64)

declare i64 @json_tape_payload(i64, i64)

declare i64 @TAPE_OBJ_OPEN()

declare i64 @TAPE_OBJ_CLOSE()

declare i64 @TAPE_ARR_OPEN()

declare i64 @TAPE_ARR_CLOSE()

declare i64 @TAPE_STRING()

declare i64 @TAPE_NUMBER()

declare i64 @TAPE_TRUE()

declare i64 @TAPE_FALSE()

declare i64 @TAPE_NULL()

declare i64 @TAPE_KEY()

declare i64 @TAPE_ROOT()

define internal i64 @parse_integer(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 4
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

while.cond:                                       ; preds = %then25, %merge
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
  %cond20 = trunc i64 %ge.i64 to i1
  br i1 %cond20, label %then21, label %else22

while.end:                                        ; preds = %while.cond
  %neg42 = load i64, ptr %neg, align 4
  %cond43 = trunc i64 %neg42 to i1
  br i1 %cond43, label %then44, label %else45

then21:                                           ; preds = %while.body
  %le = icmp sle i64 %call19, 57
  %le.i64 = zext i1 %le to i64
  %cond24 = trunc i64 %le.i64 to i1
  br i1 %cond24, label %then25, label %else26

else22:                                           ; preds = %while.body
  br label %merge23

merge23:                                          ; preds = %else22, %merge27
  %ifval33 = phi i64 [ %ifval32, %merge27 ], [ 0, %else22 ]
  %neg34 = load i64, ptr %neg, align 4
  %cond35 = trunc i64 %neg34 to i1
  br i1 %cond35, label %then36, label %else37

then25:                                           ; preds = %then21
  %result28 = load i64, ptr %result, align 4
  %mul = mul i64 %result28, 10
  %sub = sub i64 %call19, 48
  %add29 = add i64 %mul, %sub
  store i64 %add29, ptr %result, align 4
  %p30 = load i64, ptr %p, align 4
  %add31 = add i64 %p30, 1
  store i64 %add31, ptr %p, align 4
  br label %while.cond

else26:                                           ; preds = %then21
  br label %merge27

merge27:                                          ; preds = %else26, %post.cont
  %ifval32 = phi i64 [ 0, %post.cont ], [ 0, %else26 ]
  br label %merge23

post.cont:                                        ; No predecessors!
  br label %merge27

then36:                                           ; preds = %merge23
  %result39 = load i64, ptr %result, align 4
  %sub40 = sub i64 0, %result39
  ret i64 %sub40

else37:                                           ; preds = %merge23
  br label %merge38

merge38:                                          ; preds = %else37
  %result41 = load i64, ptr %result, align 4
  ret i64 %result41

then44:                                           ; preds = %while.end
  %result47 = load i64, ptr %result, align 4
  %sub48 = sub i64 0, %result47
  ret i64 %sub48

else45:                                           ; preds = %while.end
  br label %merge46

merge46:                                          ; preds = %else45
  %result49 = load i64, ptr %result, align 4
  ret i64 %result49
}

define internal i64 @tape_key_matches(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %tape = alloca i64, align 8
  store i64 %1, ptr %tape, align 4
  %idx = alloca i64, align 8
  store i64 %2, ptr %idx, align 4
  %key = alloca i64, align 8
  store i64 %3, ptr %key, align 4
  %tape1 = load i64, ptr %tape, align 4
  %idx2 = load i64, ptr %idx, align 4
  %call = call i64 @json_tape_tag(i64 %tape1, i64 %idx2)
  %ne = icmp ne i64 %call, 10
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %tape3 = load i64, ptr %tape, align 4
  %idx4 = load i64, ptr %idx, align 4
  %call5 = call i64 @json_tape_payload(i64 %tape3, i64 %idx4)
  %key6 = load i64, ptr %key, align 4
  %call7 = call i64 @strlen(i64 %key6)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge21, %merge
  %i8 = load i64, ptr %i, align 4
  %lt = icmp slt i64 %i8, %call7
  %lt.i64 = zext i1 %lt to i64
  %cond9 = trunc i64 %lt.i64 to i1
  br i1 %cond9, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input10 = load i64, ptr %input, align 4
  %i11 = load i64, ptr %i, align 4
  %add = add i64 %call5, %i11
  %call12 = call i64 @__tui_str_byte(i64 %input10, i64 %add)
  %key13 = load i64, ptr %key, align 4
  %i14 = load i64, ptr %i, align 4
  %call15 = call i64 @__tui_str_byte(i64 %key13, i64 %i14)
  %ne16 = icmp ne i64 %call12, %call15
  %ne.i6417 = zext i1 %ne16 to i64
  %cond18 = trunc i64 %ne.i6417 to i1
  br i1 %cond18, label %then19, label %else20

while.end:                                        ; preds = %while.cond
  %input24 = load i64, ptr %input, align 4
  %add25 = add i64 %call5, %call7
  %call26 = call i64 @__tui_str_byte(i64 %input24, i64 %add25)
  %ne27 = icmp ne i64 %call26, 34
  %ne.i6428 = zext i1 %ne27 to i64
  %cond29 = trunc i64 %ne.i6428 to i1
  br i1 %cond29, label %then30, label %else31

then19:                                           ; preds = %while.body
  ret i64 0

else20:                                           ; preds = %while.body
  br label %merge21

merge21:                                          ; preds = %else20
  %i22 = load i64, ptr %i, align 4
  %add23 = add i64 %i22, 1
  store i64 %add23, ptr %i, align 4
  br label %while.cond

then30:                                           ; preds = %while.end
  ret i64 0

else31:                                           ; preds = %while.end
  br label %merge32

merge32:                                          ; preds = %else31
  ret i64 1
}

define internal i64 @tape_extract_key(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %tape = alloca i64, align 8
  store i64 %1, ptr %tape, align 4
  %idx = alloca i64, align 8
  store i64 %2, ptr %idx, align 4
  %tape1 = load i64, ptr %tape, align 4
  %idx2 = load i64, ptr %idx, align 4
  %call = call i64 @json_tape_payload(i64 %tape1, i64 %idx2)
  %input3 = load i64, ptr %input, align 4
  %sub = sub i64 %call, 1
  %call4 = call i64 @json_skip_string(i64 %input3, i64 %sub)
  %input5 = load i64, ptr %input, align 4
  %sub6 = sub i64 %call4, 1
  %call7 = call i64 @slice(i64 %input5, i64 %call, i64 %sub6)
  ret i64 %call7
}

declare i64 @slice(i64, i64, i64)

define internal i64 @tape_value_start_after_key(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %tape = alloca i64, align 8
  store i64 %1, ptr %tape, align 4
  %key_idx = alloca i64, align 8
  store i64 %2, ptr %key_idx, align 4
  %tape1 = load i64, ptr %tape, align 4
  %key_idx2 = load i64, ptr %key_idx, align 4
  %call = call i64 @json_tape_payload(i64 %tape1, i64 %key_idx2)
  %p = alloca i64, align 8
  %input3 = load i64, ptr %input, align 4
  %sub = sub i64 %call, 1
  %call4 = call i64 @json_skip_string(i64 %input3, i64 %sub)
  store i64 %call4, ptr %p, align 4
  %input5 = load i64, ptr %input, align 4
  %p6 = load i64, ptr %p, align 4
  %call7 = call i64 @json_skip_whitespace(i64 %input5, i64 %p6)
  store i64 %call7, ptr %p, align 4
  %input8 = load i64, ptr %input, align 4
  %p9 = load i64, ptr %p, align 4
  %call10 = call i64 @__tui_str_byte(i64 %input8, i64 %p9)
  %eq = icmp eq i64 %call10, 58
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %p11 = load i64, ptr %p, align 4
  %add = add i64 %p11, 1
  store i64 %add, ptr %p, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ]
  %input12 = load i64, ptr %input, align 4
  %p13 = load i64, ptr %p, align 4
  %call14 = call i64 @json_skip_whitespace(i64 %input12, i64 %p13)
  store i64 %call14, ptr %p, align 4
  %p15 = load i64, ptr %p, align 4
  ret i64 %p15
}

define internal i64 @tape_extract_value_str(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %tape = alloca i64, align 8
  store i64 %1, ptr %tape, align 4
  %idx = alloca i64, align 8
  store i64 %2, ptr %idx, align 4
  %tape1 = load i64, ptr %tape, align 4
  %idx2 = load i64, ptr %idx, align 4
  %call = call i64 @json_tape_tag(i64 %tape1, i64 %idx2)
  %tape3 = load i64, ptr %tape, align 4
  %idx4 = load i64, ptr %idx, align 4
  %call5 = call i64 @json_tape_payload(i64 %tape3, i64 %idx4)
  %eq = icmp eq i64 %call, 5
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %sub = sub i64 %call5, 1
  %input6 = load i64, ptr %input, align 4
  %call7 = call i64 @json_skip_string(i64 %input6, i64 %sub)
  %input8 = load i64, ptr %input, align 4
  %call9 = call i64 @slice(i64 %input8, i64 %sub, i64 %call7)
  ret i64 %call9

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %eq10 = icmp eq i64 %call, 6
  %eq.i6411 = zext i1 %eq10 to i64
  %cond12 = trunc i64 %eq.i6411 to i1
  br i1 %cond12, label %then13, label %else14

then13:                                           ; preds = %merge
  %input16 = load i64, ptr %input, align 4
  %call17 = call i64 @json_skip_number(i64 %input16, i64 %call5)
  %input18 = load i64, ptr %input, align 4
  %call19 = call i64 @slice(i64 %input18, i64 %call5, i64 %call17)
  ret i64 %call19

else14:                                           ; preds = %merge
  br label %merge15

merge15:                                          ; preds = %else14
  %eq20 = icmp eq i64 %call, 7
  %eq.i6421 = zext i1 %eq20 to i64
  %cond22 = trunc i64 %eq.i6421 to i1
  br i1 %cond22, label %then23, label %else24

then23:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)

else24:                                           ; preds = %merge15
  br label %merge25

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %call, 8
  %eq.i6427 = zext i1 %eq26 to i64
  %cond28 = trunc i64 %eq.i6427 to i1
  br i1 %cond28, label %then29, label %else30

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)

else30:                                           ; preds = %merge25
  br label %merge31

merge31:                                          ; preds = %else30
  %eq32 = icmp eq i64 %call, 9
  %eq.i6433 = zext i1 %eq32 to i64
  %cond34 = trunc i64 %eq.i6433 to i1
  br i1 %cond34, label %then35, label %else36

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)

else36:                                           ; preds = %merge31
  br label %merge37

merge37:                                          ; preds = %else36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)
}

define internal i64 @tape_skip_value(i64 %0, i64 %1) {
entry:
  %tape = alloca i64, align 8
  store i64 %0, ptr %tape, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %tape1 = load i64, ptr %tape, align 4
  %idx2 = load i64, ptr %idx, align 4
  %call = call i64 @json_tape_tag(i64 %tape1, i64 %idx2)
  %eq = icmp eq i64 %call, 1
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %tape3 = load i64, ptr %tape, align 4
  %idx4 = load i64, ptr %idx, align 4
  %call5 = call i64 @json_tape_payload(i64 %tape3, i64 %idx4)
  %add = add i64 %call5, 1
  ret i64 %add

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %eq6 = icmp eq i64 %call, 3
  %eq.i647 = zext i1 %eq6 to i64
  %cond8 = trunc i64 %eq.i647 to i1
  br i1 %cond8, label %then9, label %else10

then9:                                            ; preds = %merge
  %tape12 = load i64, ptr %tape, align 4
  %idx13 = load i64, ptr %idx, align 4
  %call14 = call i64 @json_tape_payload(i64 %tape12, i64 %idx13)
  %add15 = add i64 %call14, 1
  ret i64 %add15

else10:                                           ; preds = %merge
  br label %merge11

merge11:                                          ; preds = %else10
  %idx16 = load i64, ptr %idx, align 4
  %add17 = add i64 %idx16, 1
  ret i64 %add17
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
  %cond37 = trunc i64 %eq.i6436 to i1
  br i1 %cond37, label %then38, label %else39

then38:                                           ; preds = %merge31
  %p41 = load i64, ptr %p, align 4
  %add = add i64 %p41, 4
  %le = icmp sle i64 %add, %call
  %le.i64 = zext i1 %le to i64
  %cond42 = trunc i64 %le.i64 to i1
  br i1 %cond42, label %then43, label %else44

else39:                                           ; preds = %merge31
  br label %merge40

merge40:                                          ; preds = %else39, %merge45
  %ifval = phi i64 [ 0, %merge45 ], [ 0, %else39 ]
  %eq48 = icmp eq i64 %call9, 102
  %eq.i6449 = zext i1 %eq48 to i64
  %cond50 = trunc i64 %eq.i6449 to i1
  br i1 %cond50, label %then51, label %else52

then43:                                           ; preds = %then38
  %p46 = load i64, ptr %p, align 4
  %add47 = add i64 %p46, 4
  ret i64 %add47

else44:                                           ; preds = %then38
  br label %merge45

merge45:                                          ; preds = %else44
  br label %merge40

then51:                                           ; preds = %merge40
  %p54 = load i64, ptr %p, align 4
  %add55 = add i64 %p54, 5
  %le56 = icmp sle i64 %add55, %call
  %le.i6457 = zext i1 %le56 to i64
  %cond58 = trunc i64 %le.i6457 to i1
  br i1 %cond58, label %then59, label %else60

else52:                                           ; preds = %merge40
  br label %merge53

merge53:                                          ; preds = %else52, %merge61
  %ifval64 = phi i64 [ 0, %merge61 ], [ 0, %else52 ]
  %eq65 = icmp eq i64 %call9, 110
  %eq.i6466 = zext i1 %eq65 to i64
  %cond67 = trunc i64 %eq.i6466 to i1
  br i1 %cond67, label %then68, label %else69

then59:                                           ; preds = %then51
  %p62 = load i64, ptr %p, align 4
  %add63 = add i64 %p62, 5
  ret i64 %add63

else60:                                           ; preds = %then51
  br label %merge61

merge61:                                          ; preds = %else60
  br label %merge53

then68:                                           ; preds = %merge53
  %p71 = load i64, ptr %p, align 4
  %add72 = add i64 %p71, 4
  %le73 = icmp sle i64 %add72, %call
  %le.i6474 = zext i1 %le73 to i64
  %cond75 = trunc i64 %le.i6474 to i1
  br i1 %cond75, label %then76, label %else77

else69:                                           ; preds = %merge53
  br label %merge70

merge70:                                          ; preds = %else69, %merge78
  %ifval81 = phi i64 [ 0, %merge78 ], [ 0, %else69 ]
  %eq82 = icmp eq i64 %call9, 45
  %eq.i6483 = zext i1 %eq82 to i64
  %cond84 = trunc i64 %eq.i6483 to i1
  br i1 %cond84, label %then85, label %else86

then76:                                           ; preds = %then68
  %p79 = load i64, ptr %p, align 4
  %add80 = add i64 %p79, 4
  ret i64 %add80

else77:                                           ; preds = %then68
  br label %merge78

merge78:                                          ; preds = %else77
  br label %merge70

then85:                                           ; preds = %merge70
  %input88 = load i64, ptr %input, align 4
  %p89 = load i64, ptr %p, align 4
  %call90 = call i64 @json_skip_number(i64 %input88, i64 %p89)
  ret i64 %call90

else86:                                           ; preds = %merge70
  br label %merge87

merge87:                                          ; preds = %else86
  %ge91 = icmp sge i64 %call9, 48
  %ge.i6492 = zext i1 %ge91 to i64
  %cond93 = trunc i64 %ge.i6492 to i1
  br i1 %cond93, label %then94, label %else95

then94:                                           ; preds = %merge87
  %le97 = icmp sle i64 %call9, 57
  %le.i6498 = zext i1 %le97 to i64
  %cond99 = trunc i64 %le.i6498 to i1
  br i1 %cond99, label %then100, label %else101

else95:                                           ; preds = %merge87
  br label %merge96

merge96:                                          ; preds = %else95, %merge102
  %ifval106 = phi i64 [ 0, %merge102 ], [ 0, %else95 ]
  %p107 = load i64, ptr %p, align 4
  %add108 = add i64 %p107, 1
  ret i64 %add108

then100:                                          ; preds = %then94
  %input103 = load i64, ptr %input, align 4
  %p104 = load i64, ptr %p, align 4
  %call105 = call i64 @json_skip_number(i64 %input103, i64 %p104)
  ret i64 %call105

else101:                                          ; preds = %then94
  br label %merge102

merge102:                                         ; preds = %else101
  br label %merge96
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
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %input7 = load i64, ptr %input, align 4
  %p8 = load i64, ptr %p, align 4
  %call9 = call i64 @__tui_str_byte(i64 %input7, i64 %p8)
  %eq = icmp eq i64 %call9, 125
  %eq.i64 = zext i1 %eq to i64
  %cond10 = trunc i64 %eq.i64 to i1
  br i1 %cond10, label %then11, label %else12

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %merge13
  %ifval = phi i64 [ 0, %merge13 ], [ 0, %else ]
  br label %while.cond

then11:                                           ; preds = %then
  %p14 = load i64, ptr %p, align 4
  %add15 = add i64 %p14, 1
  ret i64 %add15

else12:                                           ; preds = %then
  br label %merge13

merge13:                                          ; preds = %else12
  br label %merge

while.cond:                                       ; preds = %merge96, %merge
  %p16 = load i64, ptr %p, align 4
  %lt17 = icmp slt i64 %p16, %call
  %lt.i6418 = zext i1 %lt17 to i64
  %cond19 = trunc i64 %lt.i6418 to i1
  br i1 %cond19, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input20 = load i64, ptr %input, align 4
  %p21 = load i64, ptr %p, align 4
  %call22 = call i64 @json_skip_whitespace(i64 %input20, i64 %p21)
  store i64 %call22, ptr %p, align 4
  %p23 = load i64, ptr %p, align 4
  %ge = icmp sge i64 %p23, %call
  %ge.i64 = zext i1 %ge to i64
  %cond24 = trunc i64 %ge.i64 to i1
  br i1 %cond24, label %then25, label %else26

while.end:                                        ; preds = %while.cond
  %p100 = load i64, ptr %p, align 4
  ret i64 %p100

then25:                                           ; preds = %while.body
  %p28 = load i64, ptr %p, align 4
  ret i64 %p28

else26:                                           ; preds = %while.body
  br label %merge27

merge27:                                          ; preds = %else26
  %input29 = load i64, ptr %input, align 4
  %p30 = load i64, ptr %p, align 4
  %call31 = call i64 @__tui_str_byte(i64 %input29, i64 %p30)
  %eq32 = icmp eq i64 %call31, 34
  %eq.i6433 = zext i1 %eq32 to i64
  %cond34 = trunc i64 %eq.i6433 to i1
  br i1 %cond34, label %then35, label %else36

then35:                                           ; preds = %merge27
  %input38 = load i64, ptr %input, align 4
  %p39 = load i64, ptr %p, align 4
  %call40 = call i64 @json_skip_string(i64 %input38, i64 %p39)
  store i64 %call40, ptr %p, align 4
  br label %merge37

else36:                                           ; preds = %merge27
  %p41 = load i64, ptr %p, align 4
  ret i64 %p41

merge37:                                          ; preds = %then35
  %input42 = load i64, ptr %input, align 4
  %p43 = load i64, ptr %p, align 4
  %call44 = call i64 @json_skip_whitespace(i64 %input42, i64 %p43)
  store i64 %call44, ptr %p, align 4
  %p45 = load i64, ptr %p, align 4
  %ge46 = icmp sge i64 %p45, %call
  %ge.i6447 = zext i1 %ge46 to i64
  %cond48 = trunc i64 %ge.i6447 to i1
  br i1 %cond48, label %then49, label %else50

then49:                                           ; preds = %merge37
  %p52 = load i64, ptr %p, align 4
  ret i64 %p52

else50:                                           ; preds = %merge37
  br label %merge51

merge51:                                          ; preds = %else50
  %input53 = load i64, ptr %input, align 4
  %p54 = load i64, ptr %p, align 4
  %call55 = call i64 @__tui_str_byte(i64 %input53, i64 %p54)
  %ne = icmp ne i64 %call55, 58
  %ne.i64 = zext i1 %ne to i64
  %cond56 = trunc i64 %ne.i64 to i1
  br i1 %cond56, label %then57, label %else58

then57:                                           ; preds = %merge51
  %p60 = load i64, ptr %p, align 4
  ret i64 %p60

else58:                                           ; preds = %merge51
  br label %merge59

merge59:                                          ; preds = %else58
  %p61 = load i64, ptr %p, align 4
  %add62 = add i64 %p61, 1
  store i64 %add62, ptr %p, align 4
  %input63 = load i64, ptr %input, align 4
  %p64 = load i64, ptr %p, align 4
  %call65 = call i64 @json_skip_value(i64 %input63, i64 %p64)
  store i64 %call65, ptr %p, align 4
  %input66 = load i64, ptr %input, align 4
  %p67 = load i64, ptr %p, align 4
  %call68 = call i64 @json_skip_whitespace(i64 %input66, i64 %p67)
  store i64 %call68, ptr %p, align 4
  %p69 = load i64, ptr %p, align 4
  %ge70 = icmp sge i64 %p69, %call
  %ge.i6471 = zext i1 %ge70 to i64
  %cond72 = trunc i64 %ge.i6471 to i1
  br i1 %cond72, label %then73, label %else74

then73:                                           ; preds = %merge59
  %p76 = load i64, ptr %p, align 4
  ret i64 %p76

else74:                                           ; preds = %merge59
  br label %merge75

merge75:                                          ; preds = %else74
  %input77 = load i64, ptr %input, align 4
  %p78 = load i64, ptr %p, align 4
  %call79 = call i64 @__tui_str_byte(i64 %input77, i64 %p78)
  %eq80 = icmp eq i64 %call79, 125
  %eq.i6481 = zext i1 %eq80 to i64
  %cond82 = trunc i64 %eq.i6481 to i1
  br i1 %cond82, label %then83, label %else84

then83:                                           ; preds = %merge75
  %p86 = load i64, ptr %p, align 4
  %add87 = add i64 %p86, 1
  ret i64 %add87

else84:                                           ; preds = %merge75
  br label %merge85

merge85:                                          ; preds = %else84
  %input88 = load i64, ptr %input, align 4
  %p89 = load i64, ptr %p, align 4
  %call90 = call i64 @__tui_str_byte(i64 %input88, i64 %p89)
  %eq91 = icmp eq i64 %call90, 44
  %eq.i6492 = zext i1 %eq91 to i64
  %cond93 = trunc i64 %eq.i6492 to i1
  br i1 %cond93, label %then94, label %else95

then94:                                           ; preds = %merge85
  %p97 = load i64, ptr %p, align 4
  %add98 = add i64 %p97, 1
  store i64 %add98, ptr %p, align 4
  br label %merge96

else95:                                           ; preds = %merge85
  br label %merge96

merge96:                                          ; preds = %else95, %then94
  %ifval99 = phi i64 [ %add98, %then94 ], [ 0, %else95 ]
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
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %input7 = load i64, ptr %input, align 4
  %p8 = load i64, ptr %p, align 4
  %call9 = call i64 @__tui_str_byte(i64 %input7, i64 %p8)
  %eq = icmp eq i64 %call9, 93
  %eq.i64 = zext i1 %eq to i64
  %cond10 = trunc i64 %eq.i64 to i1
  br i1 %cond10, label %then11, label %else12

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %merge13
  %ifval = phi i64 [ 0, %merge13 ], [ 0, %else ]
  br label %while.cond

then11:                                           ; preds = %then
  %p14 = load i64, ptr %p, align 4
  %add15 = add i64 %p14, 1
  ret i64 %add15

else12:                                           ; preds = %then
  br label %merge13

merge13:                                          ; preds = %else12
  br label %merge

while.cond:                                       ; preds = %merge51, %merge
  %p16 = load i64, ptr %p, align 4
  %lt17 = icmp slt i64 %p16, %call
  %lt.i6418 = zext i1 %lt17 to i64
  %cond19 = trunc i64 %lt.i6418 to i1
  br i1 %cond19, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input20 = load i64, ptr %input, align 4
  %p21 = load i64, ptr %p, align 4
  %call22 = call i64 @json_skip_value(i64 %input20, i64 %p21)
  store i64 %call22, ptr %p, align 4
  %input23 = load i64, ptr %input, align 4
  %p24 = load i64, ptr %p, align 4
  %call25 = call i64 @json_skip_whitespace(i64 %input23, i64 %p24)
  store i64 %call25, ptr %p, align 4
  %p26 = load i64, ptr %p, align 4
  %ge = icmp sge i64 %p26, %call
  %ge.i64 = zext i1 %ge to i64
  %cond27 = trunc i64 %ge.i64 to i1
  br i1 %cond27, label %then28, label %else29

while.end:                                        ; preds = %while.cond
  %p55 = load i64, ptr %p, align 4
  ret i64 %p55

then28:                                           ; preds = %while.body
  %p31 = load i64, ptr %p, align 4
  ret i64 %p31

else29:                                           ; preds = %while.body
  br label %merge30

merge30:                                          ; preds = %else29
  %input32 = load i64, ptr %input, align 4
  %p33 = load i64, ptr %p, align 4
  %call34 = call i64 @__tui_str_byte(i64 %input32, i64 %p33)
  %eq35 = icmp eq i64 %call34, 93
  %eq.i6436 = zext i1 %eq35 to i64
  %cond37 = trunc i64 %eq.i6436 to i1
  br i1 %cond37, label %then38, label %else39

then38:                                           ; preds = %merge30
  %p41 = load i64, ptr %p, align 4
  %add42 = add i64 %p41, 1
  ret i64 %add42

else39:                                           ; preds = %merge30
  br label %merge40

merge40:                                          ; preds = %else39
  %input43 = load i64, ptr %input, align 4
  %p44 = load i64, ptr %p, align 4
  %call45 = call i64 @__tui_str_byte(i64 %input43, i64 %p44)
  %eq46 = icmp eq i64 %call45, 44
  %eq.i6447 = zext i1 %eq46 to i64
  %cond48 = trunc i64 %eq.i6447 to i1
  br i1 %cond48, label %then49, label %else50

then49:                                           ; preds = %merge40
  %p52 = load i64, ptr %p, align 4
  %add53 = add i64 %p52, 1
  store i64 %add53, ptr %p, align 4
  br label %merge51

else50:                                           ; preds = %merge40
  br label %merge51

merge51:                                          ; preds = %else50, %then49
  %ifval54 = phi i64 [ %add53, %then49 ], [ 0, %else50 ]
  br label %while.cond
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
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)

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
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)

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
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %result, align 4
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
  %result127 = load i64, ptr %result, align 4
  ret i64 %result127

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
  %input117 = load i64, ptr %input, align 4
  %p118 = load i64, ptr %p, align 4
  %p119 = load i64, ptr %p, align 4
  %add120 = add i64 %p119, 1
  %call121 = call i64 @slice(i64 %input117, i64 %p118, i64 %add120)
  %result122 = load i64, ptr %result, align 4
  %call123 = call i64 @json_cat(i64 %result122, i64 %call121)
  store i64 %call123, ptr %result, align 4
  br label %merge16

merge16:                                          ; preds = %else15, %merge33
  %ifval124 = phi i64 [ %ifval116, %merge33 ], [ %call123, %else15 ]
  %p125 = load i64, ptr %p, align 4
  %add126 = add i64 %p125, 1
  store i64 %add126, ptr %p, align 4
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
  %ifval116 = phi i64 [ %call35, %then31 ], [ %ifval115, %merge41 ]
  br label %merge16

then39:                                           ; preds = %else32
  %result42 = load i64, ptr %result, align 4
  %call43 = call i64 @json_cat(i64 %result42, i64 %call4)
  store i64 %call43, ptr %result, align 4
  br label %merge41

else40:                                           ; preds = %else32
  %eq44 = icmp eq i64 %call27, 110
  %eq.i6445 = zext i1 %eq44 to i64
  %cond46 = trunc i64 %eq.i6445 to i1
  br i1 %cond46, label %then47, label %else48

merge41:                                          ; preds = %merge49, %then39
  %ifval115 = phi i64 [ %call43, %then39 ], [ %ifval114, %merge49 ]
  br label %merge33

then47:                                           ; preds = %else40
  %result50 = load i64, ptr %result, align 4
  %call51 = call i64 @json_cat(i64 %result50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64))
  store i64 %call51, ptr %result, align 4
  br label %merge49

else48:                                           ; preds = %else40
  %eq52 = icmp eq i64 %call27, 116
  %eq.i6453 = zext i1 %eq52 to i64
  %cond54 = trunc i64 %eq.i6453 to i1
  br i1 %cond54, label %then55, label %else56

merge49:                                          ; preds = %merge57, %then47
  %ifval114 = phi i64 [ %call51, %then47 ], [ %ifval113, %merge57 ]
  br label %merge41

then55:                                           ; preds = %else48
  %result58 = load i64, ptr %result, align 4
  %call59 = call i64 @json_cat(i64 %result58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64))
  store i64 %call59, ptr %result, align 4
  br label %merge57

else56:                                           ; preds = %else48
  %eq60 = icmp eq i64 %call27, 114
  %eq.i6461 = zext i1 %eq60 to i64
  %cond62 = trunc i64 %eq.i6461 to i1
  br i1 %cond62, label %then63, label %else64

merge57:                                          ; preds = %merge65, %then55
  %ifval113 = phi i64 [ %call59, %then55 ], [ %ifval112, %merge65 ]
  br label %merge49

then63:                                           ; preds = %else56
  %result66 = load i64, ptr %result, align 4
  %call67 = call i64 @json_cat(i64 %result66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64))
  store i64 %call67, ptr %result, align 4
  br label %merge65

else64:                                           ; preds = %else56
  %eq68 = icmp eq i64 %call27, 47
  %eq.i6469 = zext i1 %eq68 to i64
  %cond70 = trunc i64 %eq.i6469 to i1
  br i1 %cond70, label %then71, label %else72

merge65:                                          ; preds = %merge73, %then63
  %ifval112 = phi i64 [ %call67, %then63 ], [ %ifval111, %merge73 ]
  br label %merge57

then71:                                           ; preds = %else64
  %result74 = load i64, ptr %result, align 4
  %call75 = call i64 @json_cat(i64 %result74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64))
  store i64 %call75, ptr %result, align 4
  br label %merge73

else72:                                           ; preds = %else64
  %eq76 = icmp eq i64 %call27, 98
  %eq.i6477 = zext i1 %eq76 to i64
  %cond78 = trunc i64 %eq.i6477 to i1
  br i1 %cond78, label %then79, label %else80

merge73:                                          ; preds = %merge81, %then71
  %ifval111 = phi i64 [ %call75, %then71 ], [ %ifval110, %merge81 ]
  br label %merge65

then79:                                           ; preds = %else72
  %result82 = load i64, ptr %result, align 4
  %call83 = call i64 @json_cat(i64 %result82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64))
  store i64 %call83, ptr %result, align 4
  br label %merge81

else80:                                           ; preds = %else72
  %eq84 = icmp eq i64 %call27, 102
  %eq.i6485 = zext i1 %eq84 to i64
  %cond86 = trunc i64 %eq.i6485 to i1
  br i1 %cond86, label %then87, label %else88

merge81:                                          ; preds = %merge89, %then79
  %ifval110 = phi i64 [ %call83, %then79 ], [ %ifval109, %merge89 ]
  br label %merge73

then87:                                           ; preds = %else80
  %result90 = load i64, ptr %result, align 4
  %call91 = call i64 @json_cat(i64 %result90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64))
  store i64 %call91, ptr %result, align 4
  br label %merge89

else88:                                           ; preds = %else80
  %eq92 = icmp eq i64 %call27, 117
  %eq.i6493 = zext i1 %eq92 to i64
  %cond94 = trunc i64 %eq.i6493 to i1
  br i1 %cond94, label %then95, label %else96

merge89:                                          ; preds = %merge97, %then87
  %ifval109 = phi i64 [ %call91, %then87 ], [ %ifval108, %merge97 ]
  br label %merge81

then95:                                           ; preds = %else88
  %p98 = load i64, ptr %p, align 4
  %add99 = add i64 %p98, 4
  %le = icmp sle i64 %add99, %call
  %le.i64 = zext i1 %le to i64
  %cond100 = trunc i64 %le.i64 to i1
  br i1 %cond100, label %then101, label %else102

else96:                                           ; preds = %else88
  br label %merge97

merge97:                                          ; preds = %else96, %merge103
  %ifval108 = phi i64 [ %call107, %merge103 ], [ 0, %else96 ]
  br label %merge89

then101:                                          ; preds = %then95
  %p104 = load i64, ptr %p, align 4
  %add105 = add i64 %p104, 4
  store i64 %add105, ptr %p, align 4
  br label %merge103

else102:                                          ; preds = %then95
  br label %merge103

merge103:                                         ; preds = %else102, %then101
  %ifval = phi i64 [ %add105, %then101 ], [ 0, %else102 ]
  %result106 = load i64, ptr %result, align 4
  %call107 = call i64 @json_cat(i64 %result106, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64))
  store i64 %call107, ptr %result, align 4
  br label %merge97
}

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
  %input5 = load i64, ptr %input, align 4
  %pos6 = load i64, ptr %pos, align 4
  %call7 = call i64 @parse_integer(i64 %input5, i64 %pos6)
  ret i64 %call7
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
  %eq = icmp eq i64 %call7, 116
  %eq.i64 = zext i1 %eq to i64
  %cond8 = trunc i64 %eq.i64 to i1
  br i1 %cond8, label %then9, label %else10

then9:                                            ; preds = %merge
  %pos12 = load i64, ptr %pos, align 4
  %add = add i64 %pos12, 4
  %le = icmp sle i64 %add, %call
  %le.i64 = zext i1 %le to i64
  %cond13 = trunc i64 %le.i64 to i1
  br i1 %cond13, label %then14, label %else15

else10:                                           ; preds = %merge
  br label %merge11

merge11:                                          ; preds = %else10, %merge16
  %ifval26 = phi i64 [ %ifval, %merge16 ], [ 0, %else10 ]
  ret i64 0

then14:                                           ; preds = %then9
  %input17 = load i64, ptr %input, align 4
  %pos18 = load i64, ptr %pos, align 4
  %pos19 = load i64, ptr %pos, align 4
  %add20 = add i64 %pos19, 4
  %call21 = call i64 @slice(i64 %input17, i64 %pos18, i64 %add20)
  %streq = call i64 @str_eq(i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64))
  %cond22 = trunc i64 %streq to i1
  br i1 %cond22, label %then23, label %else24

else15:                                           ; preds = %then9
  br label %merge16

merge16:                                          ; preds = %else15, %merge25
  %ifval = phi i64 [ 0, %merge25 ], [ 0, %else15 ]
  br label %merge11

then23:                                           ; preds = %then14
  ret i64 1

else24:                                           ; preds = %then14
  br label %merge25

merge25:                                          ; preds = %else24
  br label %merge16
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

define i64 @json_detect_type(i64 %0) {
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
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_tape_build(i64 %input2)
  %call4 = call i64 @json_tape_count(i64 %call3)
  %eq5 = icmp eq i64 %call4, 0
  %eq.i646 = zext i1 %eq5 to i64
  %cond7 = trunc i64 %eq.i646 to i1
  br i1 %cond7, label %then8, label %else9

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)

else9:                                            ; preds = %merge
  br label %merge10

merge10:                                          ; preds = %else9
  %call11 = call i64 @json_tape_tag(i64 %call3, i64 0)
  %eq12 = icmp eq i64 %call11, 1
  %eq.i6413 = zext i1 %eq12 to i64
  %cond14 = trunc i64 %eq.i6413 to i1
  br i1 %cond14, label %then15, label %else16

then15:                                           ; preds = %merge10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)

else16:                                           ; preds = %merge10
  br label %merge17

merge17:                                          ; preds = %else16
  %eq18 = icmp eq i64 %call11, 3
  %eq.i6419 = zext i1 %eq18 to i64
  %cond20 = trunc i64 %eq.i6419 to i1
  br i1 %cond20, label %then21, label %else22

then21:                                           ; preds = %merge17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)

else22:                                           ; preds = %merge17
  br label %merge23

merge23:                                          ; preds = %else22
  %eq24 = icmp eq i64 %call11, 5
  %eq.i6425 = zext i1 %eq24 to i64
  %cond26 = trunc i64 %eq.i6425 to i1
  br i1 %cond26, label %then27, label %else28

then27:                                           ; preds = %merge23
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)

else28:                                           ; preds = %merge23
  br label %merge29

merge29:                                          ; preds = %else28
  %eq30 = icmp eq i64 %call11, 6
  %eq.i6431 = zext i1 %eq30 to i64
  %cond32 = trunc i64 %eq.i6431 to i1
  br i1 %cond32, label %then33, label %else34

then33:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)

else34:                                           ; preds = %merge29
  br label %merge35

merge35:                                          ; preds = %else34
  %eq36 = icmp eq i64 %call11, 7
  %eq.i6437 = zext i1 %eq36 to i64
  %cond38 = trunc i64 %eq.i6437 to i1
  br i1 %cond38, label %then39, label %else40

then39:                                           ; preds = %merge35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)

else40:                                           ; preds = %merge35
  br label %merge41

merge41:                                          ; preds = %else40
  %eq42 = icmp eq i64 %call11, 8
  %eq.i6443 = zext i1 %eq42 to i64
  %cond44 = trunc i64 %eq.i6443 to i1
  br i1 %cond44, label %then45, label %else46

then45:                                           ; preds = %merge41
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)

else46:                                           ; preds = %merge41
  br label %merge47

merge47:                                          ; preds = %else46
  %eq48 = icmp eq i64 %call11, 9
  %eq.i6449 = zext i1 %eq48 to i64
  %cond50 = trunc i64 %eq.i6449 to i1
  br i1 %cond50, label %then51, label %else52

then51:                                           ; preds = %merge47
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)

else52:                                           ; preds = %merge47
  br label %merge53

merge53:                                          ; preds = %else52
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)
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
  %call10 = call i64 @json_structural_scan_gated(i64 %input9)
  %input11 = load i64, ptr %input, align 4
  %call12 = call i64 @json_structural_valid(i64 %input11, i64 %call10)
  %not.cmp = icmp eq i64 %call12, 0
  %not = zext i1 %not.cmp to i64
  %cond13 = trunc i64 %not to i1
  br i1 %cond13, label %then14, label %else15

then14:                                           ; preds = %merge8
  ret i64 0

else15:                                           ; preds = %merge8
  br label %merge16

merge16:                                          ; preds = %else15
  %input17 = load i64, ptr %input, align 4
  %p18 = load i64, ptr %p, align 4
  %call19 = call i64 @json_skip_value(i64 %input17, i64 %p18)
  %input20 = load i64, ptr %input, align 4
  %call21 = call i64 @json_skip_whitespace(i64 %input20, i64 %call19)
  %eq22 = icmp eq i64 %call21, %call
  %eq.i6423 = zext i1 %eq22 to i64
  %cond24 = trunc i64 %eq.i6423 to i1
  br i1 %cond24, label %then25, label %else26

then25:                                           ; preds = %merge16
  ret i64 1

else26:                                           ; preds = %merge16
  br label %merge27

merge27:                                          ; preds = %else26
  ret i64 0
}

define i64 @json_object_get(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %key = alloca i64, align 8
  store i64 %1, ptr %key, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @json_tape_build(i64 %input1)
  %call2 = call i64 @json_tape_count(i64 %call)
  %lt = icmp slt i64 %call2, 2
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call3 = call i64 @json_tape_tag(i64 %call, i64 0)
  %ne = icmp ne i64 %call3, 1
  %ne.i64 = zext i1 %ne to i64
  %cond4 = trunc i64 %ne.i64 to i1
  br i1 %cond4, label %then5, label %else6

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)

else6:                                            ; preds = %merge
  br label %merge7

merge7:                                           ; preds = %else6
  %call8 = call i64 @json_tape_payload(i64 %call, i64 0)
  %i = alloca i64, align 8
  store i64 1, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge18, %merge7
  %i9 = load i64, ptr %i, align 4
  %lt10 = icmp slt i64 %i9, %call8
  %lt.i6411 = zext i1 %lt10 to i64
  %cond12 = trunc i64 %lt.i6411 to i1
  br i1 %cond12, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i13 = load i64, ptr %i, align 4
  %call14 = call i64 @json_tape_tag(i64 %call, i64 %i13)
  %eq = icmp eq i64 %call14, 10
  %eq.i64 = zext i1 %eq to i64
  %cond15 = trunc i64 %eq.i64 to i1
  br i1 %cond15, label %then16, label %else17

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)

then16:                                           ; preds = %while.body
  %input19 = load i64, ptr %input, align 4
  %i20 = load i64, ptr %i, align 4
  %key21 = load i64, ptr %key, align 4
  %call22 = call i64 @tape_key_matches(i64 %input19, i64 %call, i64 %i20, i64 %key21)
  %cond23 = trunc i64 %call22 to i1
  br i1 %cond23, label %then24, label %else25

else17:                                           ; preds = %while.body
  %i37 = load i64, ptr %i, align 4
  %add38 = add i64 %i37, 1
  store i64 %add38, ptr %i, align 4
  br label %merge18

merge18:                                          ; preds = %else17, %merge26
  %ifval = phi i64 [ %call36, %merge26 ], [ %add38, %else17 ]
  br label %while.cond

then24:                                           ; preds = %then16
  %input27 = load i64, ptr %input, align 4
  %i28 = load i64, ptr %i, align 4
  %call29 = call i64 @tape_value_start_after_key(i64 %input27, i64 %call, i64 %i28)
  %input30 = load i64, ptr %input, align 4
  %call31 = call i64 @json_skip_value(i64 %input30, i64 %call29)
  %input32 = load i64, ptr %input, align 4
  %call33 = call i64 @slice(i64 %input32, i64 %call29, i64 %call31)
  ret i64 %call33

else25:                                           ; preds = %then16
  br label %merge26

merge26:                                          ; preds = %else25
  %i34 = load i64, ptr %i, align 4
  %add = add i64 %i34, 1
  store i64 %add, ptr %i, align 4
  %i35 = load i64, ptr %i, align 4
  %call36 = call i64 @tape_skip_value(i64 %call, i64 %i35)
  store i64 %call36, ptr %i, align 4
  br label %merge18
}

define i64 @json_object_count(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @json_tape_build(i64 %input1)
  %call2 = call i64 @json_tape_count(i64 %call)
  %lt = icmp slt i64 %call2, 1
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call3 = call i64 @json_tape_tag(i64 %call, i64 0)
  %ne = icmp ne i64 %call3, 1
  %ne.i64 = zext i1 %ne to i64
  %cond4 = trunc i64 %ne.i64 to i1
  br i1 %cond4, label %then5, label %else6

then5:                                            ; preds = %merge
  ret i64 0

else6:                                            ; preds = %merge
  br label %merge7

merge7:                                           ; preds = %else6
  %call8 = call i64 @json_tape_payload(i64 %call, i64 0)
  %result = alloca i64, align 8
  store i64 0, ptr %result, align 4
  %i = alloca i64, align 8
  store i64 1, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge18, %merge7
  %i9 = load i64, ptr %i, align 4
  %lt10 = icmp slt i64 %i9, %call8
  %lt.i6411 = zext i1 %lt10 to i64
  %cond12 = trunc i64 %lt.i6411 to i1
  br i1 %cond12, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i13 = load i64, ptr %i, align 4
  %call14 = call i64 @json_tape_tag(i64 %call, i64 %i13)
  %eq = icmp eq i64 %call14, 10
  %eq.i64 = zext i1 %eq to i64
  %cond15 = trunc i64 %eq.i64 to i1
  br i1 %cond15, label %then16, label %else17

while.end:                                        ; preds = %while.cond
  %result26 = load i64, ptr %result, align 4
  ret i64 %result26

then16:                                           ; preds = %while.body
  %result19 = load i64, ptr %result, align 4
  %add = add i64 %result19, 1
  store i64 %add, ptr %result, align 4
  %i20 = load i64, ptr %i, align 4
  %add21 = add i64 %i20, 1
  store i64 %add21, ptr %i, align 4
  %i22 = load i64, ptr %i, align 4
  %call23 = call i64 @tape_skip_value(i64 %call, i64 %i22)
  store i64 %call23, ptr %i, align 4
  br label %merge18

else17:                                           ; preds = %while.body
  %i24 = load i64, ptr %i, align 4
  %add25 = add i64 %i24, 1
  store i64 %add25, ptr %i, align 4
  br label %merge18

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ %call23, %then16 ], [ %add25, %else17 ]
  br label %while.cond
}

define i64 @json_object_keys(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @json_tape_build(i64 %input1)
  %call2 = call i64 @json_tape_count(i64 %call)
  %lt = icmp slt i64 %call2, 1
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call3 = call i64 @json_tape_tag(i64 %call, i64 0)
  %ne = icmp ne i64 %call3, 1
  %ne.i64 = zext i1 %ne to i64
  %cond4 = trunc i64 %ne.i64 to i1
  br i1 %cond4, label %then5, label %else6

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)

else6:                                            ; preds = %merge
  br label %merge7

merge7:                                           ; preds = %else6
  %call8 = call i64 @json_tape_payload(i64 %call, i64 0)
  %result = alloca i64, align 8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %result, align 4
  %first = alloca i64, align 8
  store i64 1, ptr %first, align 4
  %i = alloca i64, align 8
  store i64 1, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge18, %merge7
  %i9 = load i64, ptr %i, align 4
  %lt10 = icmp slt i64 %i9, %call8
  %lt.i6411 = zext i1 %lt10 to i64
  %cond12 = trunc i64 %lt.i6411 to i1
  br i1 %cond12, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %i13 = load i64, ptr %i, align 4
  %call14 = call i64 @json_tape_tag(i64 %call, i64 %i13)
  %eq = icmp eq i64 %call14, 10
  %eq.i64 = zext i1 %eq to i64
  %cond15 = trunc i64 %eq.i64 to i1
  br i1 %cond15, label %then16, label %else17

while.end:                                        ; preds = %while.cond
  %result36 = load i64, ptr %result, align 4
  ret i64 %result36

then16:                                           ; preds = %while.body
  %input19 = load i64, ptr %input, align 4
  %i20 = load i64, ptr %i, align 4
  %call21 = call i64 @tape_extract_key(i64 %input19, i64 %call, i64 %i20)
  %first22 = load i64, ptr %first, align 4
  %cond23 = trunc i64 %first22 to i1
  br i1 %cond23, label %then24, label %else25

else17:                                           ; preds = %while.body
  %i33 = load i64, ptr %i, align 4
  %add34 = add i64 %i33, 1
  store i64 %add34, ptr %i, align 4
  br label %merge18

merge18:                                          ; preds = %else17, %merge26
  %ifval35 = phi i64 [ %call32, %merge26 ], [ %add34, %else17 ]
  br label %while.cond

then24:                                           ; preds = %then16
  store i64 %call21, ptr %result, align 4
  store i64 0, ptr %first, align 4
  br label %merge26

else25:                                           ; preds = %then16
  %result27 = load i64, ptr %result, align 4
  %call28 = call i64 @json_cat(i64 %result27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64))
  %call29 = call i64 @json_cat(i64 %call28, i64 %call21)
  store i64 %call29, ptr %result, align 4
  br label %merge26

merge26:                                          ; preds = %else25, %then24
  %ifval = phi i64 [ 0, %then24 ], [ %call29, %else25 ]
  %i30 = load i64, ptr %i, align 4
  %add = add i64 %i30, 1
  store i64 %add, ptr %i, align 4
  %i31 = load i64, ptr %i, align 4
  %call32 = call i64 @tape_skip_value(i64 %call, i64 %i31)
  store i64 %call32, ptr %i, align 4
  br label %merge18
}

define i64 @json_array_get(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %p = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0)
  store i64 %call3, ptr %p, align 4
  %p4 = load i64, ptr %p, align 4
  %ge = icmp sge i64 %p4, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input5 = load i64, ptr %input, align 4
  %p6 = load i64, ptr %p, align 4
  %call7 = call i64 @__tui_str_byte(i64 %input5, i64 %p6)
  %ne = icmp ne i64 %call7, 91
  %ne.i64 = zext i1 %ne to i64
  %cond8 = trunc i64 %ne.i64 to i1
  br i1 %cond8, label %then9, label %else10

then9:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)

else10:                                           ; preds = %merge
  br label %merge11

merge11:                                          ; preds = %else10
  %p12 = load i64, ptr %p, align 4
  %add = add i64 %p12, 1
  store i64 %add, ptr %p, align 4
  %input13 = load i64, ptr %input, align 4
  %p14 = load i64, ptr %p, align 4
  %call15 = call i64 @json_skip_whitespace(i64 %input13, i64 %p14)
  store i64 %call15, ptr %p, align 4
  %p16 = load i64, ptr %p, align 4
  %lt = icmp slt i64 %p16, %call
  %lt.i64 = zext i1 %lt to i64
  %cond17 = trunc i64 %lt.i64 to i1
  br i1 %cond17, label %then18, label %else19

then18:                                           ; preds = %merge11
  %input21 = load i64, ptr %input, align 4
  %p22 = load i64, ptr %p, align 4
  %call23 = call i64 @__tui_str_byte(i64 %input21, i64 %p22)
  %eq = icmp eq i64 %call23, 93
  %eq.i64 = zext i1 %eq to i64
  %cond24 = trunc i64 %eq.i64 to i1
  br i1 %cond24, label %then25, label %else26

else19:                                           ; preds = %merge11
  br label %merge20

merge20:                                          ; preds = %else19, %merge27
  %ifval = phi i64 [ 0, %merge27 ], [ 0, %else19 ]
  %elem = alloca i64, align 8
  store i64 0, ptr %elem, align 4
  br label %while.cond

then25:                                           ; preds = %then18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)

else26:                                           ; preds = %then18
  br label %merge27

merge27:                                          ; preds = %else26
  br label %merge20

while.cond:                                       ; preds = %merge79, %merge20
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
  %ge36 = icmp sge i64 %p35, %call
  %ge.i6437 = zext i1 %ge36 to i64
  %cond38 = trunc i64 %ge.i6437 to i1
  br i1 %cond38, label %then39, label %else40

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)

then39:                                           ; preds = %while.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)

else40:                                           ; preds = %while.body
  br label %merge41

merge41:                                          ; preds = %else40
  %input42 = load i64, ptr %input, align 4
  %p43 = load i64, ptr %p, align 4
  %call44 = call i64 @__tui_str_byte(i64 %input42, i64 %p43)
  %eq45 = icmp eq i64 %call44, 93
  %eq.i6446 = zext i1 %eq45 to i64
  %cond47 = trunc i64 %eq.i6446 to i1
  br i1 %cond47, label %then48, label %else49

then48:                                           ; preds = %merge41
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)

else49:                                           ; preds = %merge41
  br label %merge50

merge50:                                          ; preds = %else49
  %elem51 = load i64, ptr %elem, align 4
  %idx52 = load i64, ptr %idx, align 4
  %eq53 = icmp eq i64 %elem51, %idx52
  %eq.i6454 = zext i1 %eq53 to i64
  %cond55 = trunc i64 %eq.i6454 to i1
  br i1 %cond55, label %then56, label %else57

then56:                                           ; preds = %merge50
  %p59 = load i64, ptr %p, align 4
  %input60 = load i64, ptr %input, align 4
  %p61 = load i64, ptr %p, align 4
  %call62 = call i64 @json_skip_value(i64 %input60, i64 %p61)
  %input63 = load i64, ptr %input, align 4
  %call64 = call i64 @slice(i64 %input63, i64 %p59, i64 %call62)
  ret i64 %call64

else57:                                           ; preds = %merge50
  br label %merge58

merge58:                                          ; preds = %else57
  %input65 = load i64, ptr %input, align 4
  %p66 = load i64, ptr %p, align 4
  %call67 = call i64 @json_skip_value(i64 %input65, i64 %p66)
  store i64 %call67, ptr %p, align 4
  %elem68 = load i64, ptr %elem, align 4
  %add69 = add i64 %elem68, 1
  store i64 %add69, ptr %elem, align 4
  %input70 = load i64, ptr %input, align 4
  %p71 = load i64, ptr %p, align 4
  %call72 = call i64 @json_skip_whitespace(i64 %input70, i64 %p71)
  store i64 %call72, ptr %p, align 4
  %p73 = load i64, ptr %p, align 4
  %lt74 = icmp slt i64 %p73, %call
  %lt.i6475 = zext i1 %lt74 to i64
  %cond76 = trunc i64 %lt.i6475 to i1
  br i1 %cond76, label %then77, label %else78

then77:                                           ; preds = %merge58
  %input80 = load i64, ptr %input, align 4
  %p81 = load i64, ptr %p, align 4
  %call82 = call i64 @__tui_str_byte(i64 %input80, i64 %p81)
  %eq83 = icmp eq i64 %call82, 44
  %eq.i6484 = zext i1 %eq83 to i64
  %cond85 = trunc i64 %eq.i6484 to i1
  br i1 %cond85, label %then86, label %else87

else78:                                           ; preds = %merge58
  br label %merge79

merge79:                                          ; preds = %else78, %merge88
  %ifval92 = phi i64 [ %ifval91, %merge88 ], [ 0, %else78 ]
  br label %while.cond

then86:                                           ; preds = %then77
  %p89 = load i64, ptr %p, align 4
  %add90 = add i64 %p89, 1
  store i64 %add90, ptr %p, align 4
  br label %merge88

else87:                                           ; preds = %then77
  br label %merge88

merge88:                                          ; preds = %else87, %then86
  %ifval91 = phi i64 [ %add90, %then86 ], [ 0, %else87 ]
  br label %merge79
}

define i64 @json_array_count(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @json_tape_build(i64 %input1)
  %call2 = call i64 @json_tape_count(i64 %call)
  %lt = icmp slt i64 %call2, 1
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %call3 = call i64 @json_tape_tag(i64 %call, i64 0)
  %ne = icmp ne i64 %call3, 3
  %ne.i64 = zext i1 %ne to i64
  %cond4 = trunc i64 %ne.i64 to i1
  br i1 %cond4, label %then5, label %else6

then5:                                            ; preds = %merge
  ret i64 0

else6:                                            ; preds = %merge
  br label %merge7

merge7:                                           ; preds = %else6
  %call8 = call i64 @json_tape_payload(i64 %call, i64 0)
  %result = alloca i64, align 8
  store i64 0, ptr %result, align 4
  %i = alloca i64, align 8
  store i64 1, ptr %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %merge7
  %i9 = load i64, ptr %i, align 4
  %lt10 = icmp slt i64 %i9, %call8
  %lt.i6411 = zext i1 %lt10 to i64
  %cond12 = trunc i64 %lt.i6411 to i1
  br i1 %cond12, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %result13 = load i64, ptr %result, align 4
  %add = add i64 %result13, 1
  store i64 %add, ptr %result, align 4
  %i14 = load i64, ptr %i, align 4
  %call15 = call i64 @tape_skip_value(i64 %call, i64 %i14)
  store i64 %call15, ptr %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %result16 = load i64, ptr %result, align 4
  ret i64 %result16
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
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)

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
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)

else12:                                           ; preds = %merge
  br label %merge13

merge13:                                          ; preds = %else12
  %input14 = load i64, ptr %input, align 4
  %p15 = load i64, ptr %p, align 4
  %call16 = call i64 @slice(i64 %input14, i64 %p15, i64 %call8)
  ret i64 %call16
}
