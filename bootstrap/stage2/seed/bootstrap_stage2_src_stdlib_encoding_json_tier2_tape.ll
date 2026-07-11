; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/tier2/tape.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/tier2/tape.vl"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @println(i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @__tui_buf_store(i64, i64, i64)

declare i64 @__tui_buf_load(i64, i64)

declare i64 @__tui_str_byte(i64, i64)

declare i64 @strlen(i64)

declare i64 @json_structural_scan_gated(i64)

declare i64 @json_structural_count(i64)

declare i64 @json_structural_get(i64, i64)

declare i64 @json_structural_char_at(i64, i64, i64)

declare i64 @json_skip_whitespace(i64, i64)

declare i64 @json_skip_number(i64, i64)

define i64 @TAPE_OBJ_OPEN() {
entry:
  ret i64 1
}

define i64 @TAPE_OBJ_CLOSE() {
entry:
  ret i64 2
}

define i64 @TAPE_ARR_OPEN() {
entry:
  ret i64 3
}

define i64 @TAPE_ARR_CLOSE() {
entry:
  ret i64 4
}

define i64 @TAPE_STRING() {
entry:
  ret i64 5
}

define i64 @TAPE_NUMBER() {
entry:
  ret i64 6
}

define i64 @TAPE_TRUE() {
entry:
  ret i64 7
}

define i64 @TAPE_FALSE() {
entry:
  ret i64 8
}

define i64 @TAPE_NULL() {
entry:
  ret i64 9
}

define i64 @TAPE_KEY() {
entry:
  ret i64 10
}

define i64 @TAPE_ROOT() {
entry:
  ret i64 11
}

define internal i64 @tape_new(i64 %0) {
entry:
  %capacity = alloca i64, align 8
  store i64 %0, ptr %capacity, align 4
  %capacity1 = load i64, ptr %capacity, align 4
  %mul = mul i64 %capacity1, 16
  %add = add i64 8, %mul
  %call = call i64 @__vela_page_alloc(i64 %add)
  %call2 = call i64 @__tui_buf_store(i64 %call, i64 0, i64 0)
  ret i64 %call
}

define internal i64 @tape_emit(i64 %0, i64 %1, i64 %2) {
entry:
  %tape = alloca i64, align 8
  store i64 %0, ptr %tape, align 4
  %tag = alloca i64, align 8
  store i64 %1, ptr %tag, align 4
  %payload = alloca i64, align 8
  store i64 %2, ptr %payload, align 4
  %tape1 = load i64, ptr %tape, align 4
  %call = call i64 @__tui_buf_load(i64 %tape1, i64 0)
  %mul = mul i64 %call, 16
  %add = add i64 8, %mul
  %tape2 = load i64, ptr %tape, align 4
  %tag3 = load i64, ptr %tag, align 4
  %call4 = call i64 @__tui_buf_store(i64 %tape2, i64 %add, i64 %tag3)
  %tape5 = load i64, ptr %tape, align 4
  %add6 = add i64 %add, 8
  %payload7 = load i64, ptr %payload, align 4
  %call8 = call i64 @__tui_buf_store(i64 %tape5, i64 %add6, i64 %payload7)
  %tape9 = load i64, ptr %tape, align 4
  %add10 = add i64 %call, 1
  %call11 = call i64 @__tui_buf_store(i64 %tape9, i64 0, i64 %add10)
  ret i64 0
}

define internal i64 @tape_patch_payload(i64 %0, i64 %1, i64 %2) {
entry:
  %tape = alloca i64, align 8
  store i64 %0, ptr %tape, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %payload = alloca i64, align 8
  store i64 %2, ptr %payload, align 4
  %idx1 = load i64, ptr %idx, align 4
  %mul = mul i64 %idx1, 16
  %add = add i64 8, %mul
  %add2 = add i64 %add, 8
  %tape3 = load i64, ptr %tape, align 4
  %payload4 = load i64, ptr %payload, align 4
  %call = call i64 @__tui_buf_store(i64 %tape3, i64 %add2, i64 %payload4)
  ret i64 0
}

define internal i64 @ctx_stack_new(i64 %0) {
entry:
  %capacity = alloca i64, align 8
  store i64 %0, ptr %capacity, align 4
  %capacity1 = load i64, ptr %capacity, align 4
  %add = add i64 %capacity1, 1
  %mul = mul i64 %add, 8
  %call = call i64 @__vela_page_alloc(i64 %mul)
  %call2 = call i64 @__tui_buf_store(i64 %call, i64 0, i64 0)
  ret i64 %call
}

define internal i64 @ctx_stack_push(i64 %0, i64 %1) {
entry:
  %stack = alloca i64, align 8
  store i64 %0, ptr %stack, align 4
  %value = alloca i64, align 8
  store i64 %1, ptr %value, align 4
  %stack1 = load i64, ptr %stack, align 4
  %call = call i64 @__tui_buf_load(i64 %stack1, i64 0)
  %stack2 = load i64, ptr %stack, align 4
  %add = add i64 %call, 1
  %mul = mul i64 %add, 8
  %value3 = load i64, ptr %value, align 4
  %call4 = call i64 @__tui_buf_store(i64 %stack2, i64 %mul, i64 %value3)
  %stack5 = load i64, ptr %stack, align 4
  %add6 = add i64 %call, 1
  %call7 = call i64 @__tui_buf_store(i64 %stack5, i64 0, i64 %add6)
  ret i64 0
}

define internal i64 @ctx_stack_pop(i64 %0) {
entry:
  %stack = alloca i64, align 8
  store i64 %0, ptr %stack, align 4
  %stack1 = load i64, ptr %stack, align 4
  %call = call i64 @__tui_buf_load(i64 %stack1, i64 0)
  %lt = icmp slt i64 %call, 1
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %stack2 = load i64, ptr %stack, align 4
  %mul = mul i64 %call, 8
  %call3 = call i64 @__tui_buf_load(i64 %stack2, i64 %mul)
  %stack4 = load i64, ptr %stack, align 4
  %sub = sub i64 %call, 1
  %call5 = call i64 @__tui_buf_store(i64 %stack4, i64 0, i64 %sub)
  ret i64 %call3
}

define internal i64 @ctx_stack_top(i64 %0) {
entry:
  %stack = alloca i64, align 8
  store i64 %0, ptr %stack, align 4
  %stack1 = load i64, ptr %stack, align 4
  %call = call i64 @__tui_buf_load(i64 %stack1, i64 0)
  %lt = icmp slt i64 %call, 1
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %stack2 = load i64, ptr %stack, align 4
  %mul = mul i64 %call, 8
  %call3 = call i64 @__tui_buf_load(i64 %stack2, i64 %mul)
  ret i64 %call3
}

define internal i64 @ctx_stack_depth(i64 %0) {
entry:
  %stack = alloca i64, align 8
  store i64 %0, ptr %stack, align 4
  %stack1 = load i64, ptr %stack, align 4
  %call = call i64 @__tui_buf_load(i64 %stack1, i64 0)
  ret i64 %call
}

define internal i64 @scope_stack_new(i64 %0) {
entry:
  %capacity = alloca i64, align 8
  store i64 %0, ptr %capacity, align 4
  %capacity1 = load i64, ptr %capacity, align 4
  %add = add i64 %capacity1, 1
  %mul = mul i64 %add, 8
  %call = call i64 @__vela_page_alloc(i64 %mul)
  %call2 = call i64 @__tui_buf_store(i64 %call, i64 0, i64 0)
  ret i64 %call
}

define internal i64 @scope_stack_push(i64 %0, i64 %1) {
entry:
  %stack = alloca i64, align 8
  store i64 %0, ptr %stack, align 4
  %value = alloca i64, align 8
  store i64 %1, ptr %value, align 4
  %stack1 = load i64, ptr %stack, align 4
  %call = call i64 @__tui_buf_load(i64 %stack1, i64 0)
  %stack2 = load i64, ptr %stack, align 4
  %add = add i64 %call, 1
  %mul = mul i64 %add, 8
  %value3 = load i64, ptr %value, align 4
  %call4 = call i64 @__tui_buf_store(i64 %stack2, i64 %mul, i64 %value3)
  %stack5 = load i64, ptr %stack, align 4
  %add6 = add i64 %call, 1
  %call7 = call i64 @__tui_buf_store(i64 %stack5, i64 0, i64 %add6)
  ret i64 0
}

define internal i64 @scope_stack_pop(i64 %0) {
entry:
  %stack = alloca i64, align 8
  store i64 %0, ptr %stack, align 4
  %stack1 = load i64, ptr %stack, align 4
  %call = call i64 @__tui_buf_load(i64 %stack1, i64 0)
  %lt = icmp slt i64 %call, 1
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %stack2 = load i64, ptr %stack, align 4
  %mul = mul i64 %call, 8
  %call3 = call i64 @__tui_buf_load(i64 %stack2, i64 %mul)
  %stack4 = load i64, ptr %stack, align 4
  %sub = sub i64 %call, 1
  %call5 = call i64 @__tui_buf_store(i64 %stack4, i64 0, i64 %sub)
  ret i64 %call3
}

define internal i64 @CTX_OBJECT() {
entry:
  ret i64 1
}

define internal i64 @CTX_ARRAY() {
entry:
  ret i64 2
}

define internal i64 @try_emit_scalar(i64 %0, i64 %1, i64 %2) {
entry:
  %tape = alloca i64, align 8
  store i64 %0, ptr %tape, align 4
  %input = alloca i64, align 8
  store i64 %1, ptr %input, align 4
  %from = alloca i64, align 8
  store i64 %2, ptr %from, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %from2 = load i64, ptr %from, align 4
  %ge = icmp sge i64 %from2, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input3 = load i64, ptr %input, align 4
  %from4 = load i64, ptr %from, align 4
  %call5 = call i64 @json_skip_whitespace(i64 %input3, i64 %from4)
  %ge6 = icmp sge i64 %call5, %call
  %ge.i647 = zext i1 %ge6 to i64
  %cond8 = trunc i64 %ge.i647 to i1
  br i1 %cond8, label %then9, label %else10

then9:                                            ; preds = %merge
  ret i64 0

else10:                                           ; preds = %merge
  br label %merge11

merge11:                                          ; preds = %else10
  %input12 = load i64, ptr %input, align 4
  %call13 = call i64 @__tui_str_byte(i64 %input12, i64 %call5)
  %eq = icmp eq i64 %call13, 34
  %eq.i64 = zext i1 %eq to i64
  %cond14 = trunc i64 %eq.i64 to i1
  br i1 %cond14, label %then15, label %else16

then15:                                           ; preds = %merge11
  ret i64 0

else16:                                           ; preds = %merge11
  br label %merge17

merge17:                                          ; preds = %else16
  %eq18 = icmp eq i64 %call13, 123
  %eq.i6419 = zext i1 %eq18 to i64
  %cond20 = trunc i64 %eq.i6419 to i1
  br i1 %cond20, label %then21, label %else22

then21:                                           ; preds = %merge17
  ret i64 0

else22:                                           ; preds = %merge17
  br label %merge23

merge23:                                          ; preds = %else22
  %eq24 = icmp eq i64 %call13, 91
  %eq.i6425 = zext i1 %eq24 to i64
  %cond26 = trunc i64 %eq.i6425 to i1
  br i1 %cond26, label %then27, label %else28

then27:                                           ; preds = %merge23
  ret i64 0

else28:                                           ; preds = %merge23
  br label %merge29

merge29:                                          ; preds = %else28
  %eq30 = icmp eq i64 %call13, 116
  %eq.i6431 = zext i1 %eq30 to i64
  %cond32 = trunc i64 %eq.i6431 to i1
  br i1 %cond32, label %then33, label %else34

then33:                                           ; preds = %merge29
  %tape36 = load i64, ptr %tape, align 4
  %call37 = call i64 @tape_emit(i64 %tape36, i64 7, i64 0)
  ret i64 0

else34:                                           ; preds = %merge29
  br label %merge35

merge35:                                          ; preds = %else34
  %eq38 = icmp eq i64 %call13, 102
  %eq.i6439 = zext i1 %eq38 to i64
  %cond40 = trunc i64 %eq.i6439 to i1
  br i1 %cond40, label %then41, label %else42

then41:                                           ; preds = %merge35
  %tape44 = load i64, ptr %tape, align 4
  %call45 = call i64 @tape_emit(i64 %tape44, i64 8, i64 0)
  ret i64 0

else42:                                           ; preds = %merge35
  br label %merge43

merge43:                                          ; preds = %else42
  %eq46 = icmp eq i64 %call13, 110
  %eq.i6447 = zext i1 %eq46 to i64
  %cond48 = trunc i64 %eq.i6447 to i1
  br i1 %cond48, label %then49, label %else50

then49:                                           ; preds = %merge43
  %tape52 = load i64, ptr %tape, align 4
  %call53 = call i64 @tape_emit(i64 %tape52, i64 9, i64 0)
  ret i64 0

else50:                                           ; preds = %merge43
  br label %merge51

merge51:                                          ; preds = %else50
  %eq54 = icmp eq i64 %call13, 45
  %eq.i6455 = zext i1 %eq54 to i64
  %cond56 = trunc i64 %eq.i6455 to i1
  br i1 %cond56, label %then57, label %else58

then57:                                           ; preds = %merge51
  %tape60 = load i64, ptr %tape, align 4
  %call61 = call i64 @tape_emit(i64 %tape60, i64 6, i64 %call5)
  ret i64 0

else58:                                           ; preds = %merge51
  br label %merge59

merge59:                                          ; preds = %else58
  %ge62 = icmp sge i64 %call13, 48
  %ge.i6463 = zext i1 %ge62 to i64
  %cond64 = trunc i64 %ge.i6463 to i1
  br i1 %cond64, label %then65, label %else66

then65:                                           ; preds = %merge59
  %le = icmp sle i64 %call13, 57
  %le.i64 = zext i1 %le to i64
  %cond68 = trunc i64 %le.i64 to i1
  br i1 %cond68, label %then69, label %else70

else66:                                           ; preds = %merge59
  br label %merge67

merge67:                                          ; preds = %else66, %merge71
  %ifval = phi i64 [ 0, %merge71 ], [ 0, %else66 ]
  ret i64 0

then69:                                           ; preds = %then65
  %tape72 = load i64, ptr %tape, align 4
  %call73 = call i64 @tape_emit(i64 %tape72, i64 6, i64 %call5)
  ret i64 0

else70:                                           ; preds = %then65
  br label %merge71

merge71:                                          ; preds = %else70
  br label %merge67
}

define i64 @json_tape_from_structural(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %struct_handle = alloca i64, align 8
  store i64 %1, ptr %struct_handle, align 4
  %struct_handle1 = load i64, ptr %struct_handle, align 4
  %call = call i64 @json_structural_count(i64 %struct_handle1)
  %capacity = alloca i64, align 8
  %add = add i64 %call, 4
  store i64 %add, ptr %capacity, align 4
  %capacity2 = load i64, ptr %capacity, align 4
  %lt = icmp slt i64 %capacity2, 8
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  store i64 8, ptr %capacity, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 8, %then ], [ 0, %else ]
  %capacity3 = load i64, ptr %capacity, align 4
  %call4 = call i64 @tape_new(i64 %capacity3)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond5 = trunc i64 %eq.i64 to i1
  br i1 %cond5, label %then6, label %else7

then6:                                            ; preds = %merge
  %input9 = load i64, ptr %input, align 4
  %call10 = call i64 @strlen(i64 %input9)
  %gt = icmp sgt i64 %call10, 0
  %gt.i64 = zext i1 %gt to i64
  %cond11 = trunc i64 %gt.i64 to i1
  br i1 %cond11, label %then12, label %else13

else7:                                            ; preds = %merge
  br label %merge8

merge8:                                           ; preds = %else7
  %capacity18 = load i64, ptr %capacity, align 4
  %call19 = call i64 @scope_stack_new(i64 %capacity18)
  %capacity20 = load i64, ptr %capacity, align 4
  %call21 = call i64 @ctx_stack_new(i64 %capacity20)
  %expecting_key = alloca i64, align 8
  store i64 0, ptr %expecting_key, align 4
  %si = alloca i64, align 8
  store i64 0, ptr %si, align 4
  br label %while.cond

then12:                                           ; preds = %then6
  %input15 = load i64, ptr %input, align 4
  %call16 = call i64 @try_emit_scalar(i64 %call4, i64 %input15, i64 0)
  br label %merge14

else13:                                           ; preds = %then6
  br label %merge14

merge14:                                          ; preds = %else13, %then12
  %ifval17 = phi i64 [ %call16, %then12 ], [ 0, %else13 ]
  ret i64 %call4

while.cond:                                       ; preds = %merge147, %merge154, %then132, %merge119, %merge103, %then72, %merge63, %then36, %merge8
  %si22 = load i64, ptr %si, align 4
  %lt23 = icmp slt i64 %si22, %call
  %lt.i6424 = zext i1 %lt23 to i64
  %cond25 = trunc i64 %lt.i6424 to i1
  br i1 %cond25, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input26 = load i64, ptr %input, align 4
  %struct_handle27 = load i64, ptr %struct_handle, align 4
  %si28 = load i64, ptr %si, align 4
  %call29 = call i64 @json_structural_char_at(i64 %input26, i64 %struct_handle27, i64 %si28)
  %struct_handle30 = load i64, ptr %struct_handle, align 4
  %si31 = load i64, ptr %si, align 4
  %call32 = call i64 @json_structural_get(i64 %struct_handle30, i64 %si31)
  %eq33 = icmp eq i64 %call29, 123
  %eq.i6434 = zext i1 %eq33 to i64
  %cond35 = trunc i64 %eq.i6434 to i1
  br i1 %cond35, label %then36, label %else37

while.end:                                        ; preds = %while.cond
  ret i64 %call4

then36:                                           ; preds = %while.body
  %call39 = call i64 @__tui_buf_load(i64 %call4, i64 0)
  %call40 = call i64 @tape_emit(i64 %call4, i64 1, i64 0)
  %call41 = call i64 @scope_stack_push(i64 %call19, i64 %call39)
  %call42 = call i64 @ctx_stack_push(i64 %call21, i64 1)
  store i64 1, ptr %expecting_key, align 4
  %si43 = load i64, ptr %si, align 4
  %add44 = add i64 %si43, 1
  store i64 %add44, ptr %si, align 4
  br label %while.cond

else37:                                           ; preds = %while.body
  br label %merge38

merge38:                                          ; preds = %else37, %post.cont
  %ifval45 = phi i64 [ 0, %post.cont ], [ 0, %else37 ]
  %eq46 = icmp eq i64 %call29, 125
  %eq.i6447 = zext i1 %eq46 to i64
  %cond48 = trunc i64 %eq.i6447 to i1
  br i1 %cond48, label %then49, label %else50

post.cont:                                        ; No predecessors!
  br label %merge38

then49:                                           ; preds = %merge38
  %call52 = call i64 @scope_stack_pop(i64 %call19)
  %call53 = call i64 @ctx_stack_pop(i64 %call21)
  %call54 = call i64 @__tui_buf_load(i64 %call4, i64 0)
  %call55 = call i64 @tape_emit(i64 %call4, i64 2, i64 %call52)
  %call56 = call i64 @tape_patch_payload(i64 %call4, i64 %call52, i64 %call54)
  %call57 = call i64 @ctx_stack_top(i64 %call21)
  %eq58 = icmp eq i64 %call57, 1
  %eq.i6459 = zext i1 %eq58 to i64
  %cond60 = trunc i64 %eq.i6459 to i1
  br i1 %cond60, label %then61, label %else62

else50:                                           ; preds = %merge38
  br label %merge51

merge51:                                          ; preds = %else50, %post.cont67
  %ifval68 = phi i64 [ 0, %post.cont67 ], [ 0, %else50 ]
  %eq69 = icmp eq i64 %call29, 91
  %eq.i6470 = zext i1 %eq69 to i64
  %cond71 = trunc i64 %eq.i6470 to i1
  br i1 %cond71, label %then72, label %else73

then61:                                           ; preds = %then49
  store i64 1, ptr %expecting_key, align 4
  br label %merge63

else62:                                           ; preds = %then49
  store i64 0, ptr %expecting_key, align 4
  br label %merge63

merge63:                                          ; preds = %else62, %then61
  %ifval64 = phi i64 [ 1, %then61 ], [ 0, %else62 ]
  %si65 = load i64, ptr %si, align 4
  %add66 = add i64 %si65, 1
  store i64 %add66, ptr %si, align 4
  br label %while.cond

post.cont67:                                      ; No predecessors!
  br label %merge51

then72:                                           ; preds = %merge51
  %call75 = call i64 @__tui_buf_load(i64 %call4, i64 0)
  %call76 = call i64 @tape_emit(i64 %call4, i64 3, i64 0)
  %call77 = call i64 @scope_stack_push(i64 %call19, i64 %call75)
  %call78 = call i64 @ctx_stack_push(i64 %call21, i64 2)
  store i64 0, ptr %expecting_key, align 4
  %input79 = load i64, ptr %input, align 4
  %add80 = add i64 %call32, 1
  %call81 = call i64 @try_emit_scalar(i64 %call4, i64 %input79, i64 %add80)
  %si82 = load i64, ptr %si, align 4
  %add83 = add i64 %si82, 1
  store i64 %add83, ptr %si, align 4
  br label %while.cond

else73:                                           ; preds = %merge51
  br label %merge74

merge74:                                          ; preds = %else73, %post.cont84
  %ifval85 = phi i64 [ 0, %post.cont84 ], [ 0, %else73 ]
  %eq86 = icmp eq i64 %call29, 93
  %eq.i6487 = zext i1 %eq86 to i64
  %cond88 = trunc i64 %eq.i6487 to i1
  br i1 %cond88, label %then89, label %else90

post.cont84:                                      ; No predecessors!
  br label %merge74

then89:                                           ; preds = %merge74
  %call92 = call i64 @scope_stack_pop(i64 %call19)
  %call93 = call i64 @ctx_stack_pop(i64 %call21)
  %call94 = call i64 @__tui_buf_load(i64 %call4, i64 0)
  %call95 = call i64 @tape_emit(i64 %call4, i64 4, i64 %call92)
  %call96 = call i64 @tape_patch_payload(i64 %call4, i64 %call92, i64 %call94)
  %call97 = call i64 @ctx_stack_top(i64 %call21)
  %eq98 = icmp eq i64 %call97, 1
  %eq.i6499 = zext i1 %eq98 to i64
  %cond100 = trunc i64 %eq.i6499 to i1
  br i1 %cond100, label %then101, label %else102

else90:                                           ; preds = %merge74
  br label %merge91

merge91:                                          ; preds = %else90, %post.cont107
  %ifval108 = phi i64 [ 0, %post.cont107 ], [ 0, %else90 ]
  %eq109 = icmp eq i64 %call29, 34
  %eq.i64110 = zext i1 %eq109 to i64
  %cond111 = trunc i64 %eq.i64110 to i1
  br i1 %cond111, label %then112, label %else113

then101:                                          ; preds = %then89
  store i64 1, ptr %expecting_key, align 4
  br label %merge103

else102:                                          ; preds = %then89
  store i64 0, ptr %expecting_key, align 4
  br label %merge103

merge103:                                         ; preds = %else102, %then101
  %ifval104 = phi i64 [ 1, %then101 ], [ 0, %else102 ]
  %si105 = load i64, ptr %si, align 4
  %add106 = add i64 %si105, 1
  store i64 %add106, ptr %si, align 4
  br label %while.cond

post.cont107:                                     ; No predecessors!
  br label %merge91

then112:                                          ; preds = %merge91
  %expecting_key115 = load i64, ptr %expecting_key, align 4
  %cond116 = trunc i64 %expecting_key115 to i1
  br i1 %cond116, label %then117, label %else118

else113:                                          ; preds = %merge91
  br label %merge114

merge114:                                         ; preds = %else113, %post.cont127
  %ifval128 = phi i64 [ 0, %post.cont127 ], [ 0, %else113 ]
  %eq129 = icmp eq i64 %call29, 58
  %eq.i64130 = zext i1 %eq129 to i64
  %cond131 = trunc i64 %eq.i64130 to i1
  br i1 %cond131, label %then132, label %else133

then117:                                          ; preds = %then112
  %add120 = add i64 %call32, 1
  %call121 = call i64 @tape_emit(i64 %call4, i64 10, i64 %add120)
  store i64 0, ptr %expecting_key, align 4
  br label %merge119

else118:                                          ; preds = %then112
  %add122 = add i64 %call32, 1
  %call123 = call i64 @tape_emit(i64 %call4, i64 5, i64 %add122)
  br label %merge119

merge119:                                         ; preds = %else118, %then117
  %ifval124 = phi i64 [ 0, %then117 ], [ %call123, %else118 ]
  %si125 = load i64, ptr %si, align 4
  %add126 = add i64 %si125, 2
  store i64 %add126, ptr %si, align 4
  br label %while.cond

post.cont127:                                     ; No predecessors!
  br label %merge114

then132:                                          ; preds = %merge114
  %input135 = load i64, ptr %input, align 4
  %add136 = add i64 %call32, 1
  %call137 = call i64 @try_emit_scalar(i64 %call4, i64 %input135, i64 %add136)
  %si138 = load i64, ptr %si, align 4
  %add139 = add i64 %si138, 1
  store i64 %add139, ptr %si, align 4
  br label %while.cond

else133:                                          ; preds = %merge114
  br label %merge134

merge134:                                         ; preds = %else133, %post.cont140
  %ifval141 = phi i64 [ 0, %post.cont140 ], [ 0, %else133 ]
  %eq142 = icmp eq i64 %call29, 44
  %eq.i64143 = zext i1 %eq142 to i64
  %cond144 = trunc i64 %eq.i64143 to i1
  br i1 %cond144, label %then145, label %else146

post.cont140:                                     ; No predecessors!
  br label %merge134

then145:                                          ; preds = %merge134
  %call148 = call i64 @ctx_stack_top(i64 %call21)
  %eq149 = icmp eq i64 %call148, 1
  %eq.i64150 = zext i1 %eq149 to i64
  %cond151 = trunc i64 %eq.i64150 to i1
  br i1 %cond151, label %then152, label %else153

else146:                                          ; preds = %merge134
  br label %merge147

merge147:                                         ; preds = %else146, %post.cont161
  %ifval162 = phi i64 [ 0, %post.cont161 ], [ 0, %else146 ]
  %si163 = load i64, ptr %si, align 4
  %add164 = add i64 %si163, 1
  store i64 %add164, ptr %si, align 4
  br label %while.cond

then152:                                          ; preds = %then145
  store i64 1, ptr %expecting_key, align 4
  br label %merge154

else153:                                          ; preds = %then145
  store i64 0, ptr %expecting_key, align 4
  %input155 = load i64, ptr %input, align 4
  %add156 = add i64 %call32, 1
  %call157 = call i64 @try_emit_scalar(i64 %call4, i64 %input155, i64 %add156)
  br label %merge154

merge154:                                         ; preds = %else153, %then152
  %ifval158 = phi i64 [ 1, %then152 ], [ %call157, %else153 ]
  %si159 = load i64, ptr %si, align 4
  %add160 = add i64 %si159, 1
  store i64 %add160, ptr %si, align 4
  br label %while.cond

post.cont161:                                     ; No predecessors!
  br label %merge147
}

define i64 @json_tape_build(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @json_structural_scan_gated(i64 %input1)
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_tape_from_structural(i64 %input2, i64 %call)
  ret i64 %call3
}

define i64 @json_tape_count(i64 %0) {
entry:
  %tape = alloca i64, align 8
  store i64 %0, ptr %tape, align 4
  %tape1 = load i64, ptr %tape, align 4
  %call = call i64 @__tui_buf_load(i64 %tape1, i64 0)
  ret i64 %call
}

define i64 @json_tape_tag(i64 %0, i64 %1) {
entry:
  %tape = alloca i64, align 8
  store i64 %0, ptr %tape, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %idx1 = load i64, ptr %idx, align 4
  %mul = mul i64 %idx1, 16
  %add = add i64 8, %mul
  %tape2 = load i64, ptr %tape, align 4
  %call = call i64 @__tui_buf_load(i64 %tape2, i64 %add)
  ret i64 %call
}

define i64 @json_tape_payload(i64 %0, i64 %1) {
entry:
  %tape = alloca i64, align 8
  store i64 %0, ptr %tape, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %idx1 = load i64, ptr %idx, align 4
  %mul = mul i64 %idx1, 16
  %add = add i64 8, %mul
  %add2 = add i64 %add, 8
  %tape3 = load i64, ptr %tape, align 4
  %call = call i64 @__tui_buf_load(i64 %tape3, i64 %add2)
  ret i64 %call
}
