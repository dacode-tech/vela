; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/tier3/parse_indexed.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/tier3/parse_indexed.vl"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @__vela_page_alloc(i64)

declare i64 @__tui_buf_store(i64, i64, i64)

declare i64 @__tui_buf_load(i64, i64)

declare i64 @__tui_str_byte(i64, i64)

declare i64 @strlen(i64)

declare i64 @__json_pool_push(i64, i64, i64)

declare i64 @__json_pool_get_count(i64)

declare i64 @__json_pool_set_tag(i64, i64, i64)

declare i64 @__json_pool_set_payload(i64, i64, i64)

declare i64 @__json_pool_get_tag(i64, i64)

declare i64 @__json_pool_get_payload(i64, i64)

declare i64 @__json_pool_set_root(i64, i64)

declare i64 @__json_pool_init(i64, i64, i64)

declare i64 @__json_ctx_push(i64, i64, i64, i64)

declare i64 @__json_ctx_pop(i64)

declare i64 @__json_ctx_get_node(i64, i64)

declare i64 @__json_ctx_get_count(i64, i64)

declare i64 @__json_ctx_get_first_child(i64, i64)

declare i64 @__json_ctx_inc_count(i64, i64)

declare i64 @__json_depth_load(i64)

declare i64 @__json_depth_store(i64, i64)

declare i64 @__json_si_get_pos(i64, i64)

declare i64 @__json_si_get_byte(i64, i64, i64)

declare i64 @__json_open_container(i64, i64, i64, i64)

declare i64 @__json_close_container(i64, i64, i64, i64)

declare i64 @__json_push_string(i64, i64, i64, i64, i64, i64)

declare i64 @__json_parse_scalar_fast(i64, i64, i64, i64)

declare i64 @json_structural_scan_simd(i64)

declare i64 @json_structural_scan_simd_into(i64, i64)

declare i64 @json_structural_count_simd(i64)

declare i64 @json_structural_get_simd(i64, i64)

define internal i64 @IDX_T_NULL() {
entry:
  ret i64 0
}

define internal i64 @IDX_T_BOOL() {
entry:
  ret i64 1
}

define internal i64 @IDX_T_NUMBER() {
entry:
  ret i64 2
}

define internal i64 @IDX_T_STRING() {
entry:
  ret i64 3
}

define internal i64 @IDX_T_ARRAY() {
entry:
  ret i64 4
}

define internal i64 @IDX_T_OBJECT() {
entry:
  ret i64 5
}

define internal i64 @IDX_T_KEY() {
entry:
  ret i64 6
}

define internal i64 @IDX_POOL_HEADER() {
entry:
  ret i64 32
}

define internal i64 @IDX_NODE_SIZE() {
entry:
  ret i64 16
}

define internal i64 @IDX_STACK_MAX() {
entry:
  ret i64 256
}

define internal i64 @idx_make_tag(i64 %0, i64 %1) {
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

define internal i64 @idx_pool_alloc(i64 %0) {
entry:
  %capacity = alloca i64, align 8
  store i64 %0, ptr %capacity, align 4
  %call = call i64 @IDX_POOL_HEADER()
  %capacity1 = load i64, ptr %capacity, align 4
  %call2 = call i64 @IDX_NODE_SIZE()
  %mul = mul i64 %capacity1, %call2
  %add = add i64 %call, %mul
  %call3 = call i64 @__vela_page_alloc(i64 %add)
  %capacity4 = load i64, ptr %capacity, align 4
  %call5 = call i64 @__json_pool_init(i64 %call3, i64 %capacity4, i64 0)
  ret i64 %call3
}

define internal i64 @idx_pool_push(i64 %0, i64 %1, i64 %2) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %tag = alloca i64, align 8
  store i64 %1, ptr %tag, align 4
  %payload = alloca i64, align 8
  store i64 %2, ptr %payload, align 4
  %pool1 = load i64, ptr %pool, align 4
  %tag2 = load i64, ptr %tag, align 4
  %payload3 = load i64, ptr %payload, align 4
  %call = call i64 @__json_pool_push(i64 %pool1, i64 %tag2, i64 %payload3)
  ret i64 %call
}

define internal i64 @idx_pool_count(i64 %0) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %pool1 = load i64, ptr %pool, align 4
  %call = call i64 @__json_pool_get_count(i64 %pool1)
  ret i64 %call
}

define internal i64 @idx_pool_set_tag(i64 %0, i64 %1, i64 %2) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %tag = alloca i64, align 8
  store i64 %2, ptr %tag, align 4
  %pool1 = load i64, ptr %pool, align 4
  %idx2 = load i64, ptr %idx, align 4
  %tag3 = load i64, ptr %tag, align 4
  %call = call i64 @__json_pool_set_tag(i64 %pool1, i64 %idx2, i64 %tag3)
  ret i64 0
}

define internal i64 @idx_pool_set_payload(i64 %0, i64 %1, i64 %2) {
entry:
  %pool = alloca i64, align 8
  store i64 %0, ptr %pool, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %payload = alloca i64, align 8
  store i64 %2, ptr %payload, align 4
  %pool1 = load i64, ptr %pool, align 4
  %idx2 = load i64, ptr %idx, align 4
  %payload3 = load i64, ptr %payload, align 4
  %call = call i64 @__json_pool_set_payload(i64 %pool1, i64 %idx2, i64 %payload3)
  ret i64 0
}

define internal i64 @idx_ctx_alloc() {
entry:
  %call = call i64 @IDX_STACK_MAX()
  %mul = mul i64 %call, 24
  %call1 = call i64 @__vela_page_alloc(i64 %mul)
  ret i64 %call1
}

define internal i64 @idx_ctx_push(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 4
  %depth_ptr = alloca i64, align 8
  store i64 %1, ptr %depth_ptr, align 4
  %node_idx = alloca i64, align 8
  store i64 %2, ptr %node_idx, align 4
  %first_child = alloca i64, align 8
  store i64 %3, ptr %first_child, align 4
  %ctx1 = load i64, ptr %ctx, align 4
  %depth_ptr2 = load i64, ptr %depth_ptr, align 4
  %node_idx3 = load i64, ptr %node_idx, align 4
  %first_child4 = load i64, ptr %first_child, align 4
  %call = call i64 @__json_ctx_push(i64 %ctx1, i64 %depth_ptr2, i64 %node_idx3, i64 %first_child4)
  ret i64 0
}

define internal i64 @idx_ctx_pop(i64 %0, i64 %1) {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 4
  %depth_ptr = alloca i64, align 8
  store i64 %1, ptr %depth_ptr, align 4
  %depth_ptr1 = load i64, ptr %depth_ptr, align 4
  %call = call i64 @__json_ctx_pop(i64 %depth_ptr1)
  ret i64 0
}

define internal i64 @idx_ctx_node(i64 %0, i64 %1) {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 4
  %depth = alloca i64, align 8
  store i64 %1, ptr %depth, align 4
  %ctx1 = load i64, ptr %ctx, align 4
  %depth2 = load i64, ptr %depth, align 4
  %call = call i64 @__json_ctx_get_node(i64 %ctx1, i64 %depth2)
  ret i64 %call
}

define internal i64 @idx_ctx_count(i64 %0, i64 %1) {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 4
  %depth = alloca i64, align 8
  store i64 %1, ptr %depth, align 4
  %ctx1 = load i64, ptr %ctx, align 4
  %depth2 = load i64, ptr %depth, align 4
  %call = call i64 @__json_ctx_get_count(i64 %ctx1, i64 %depth2)
  ret i64 %call
}

define internal i64 @idx_ctx_first_child(i64 %0, i64 %1) {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 4
  %depth = alloca i64, align 8
  store i64 %1, ptr %depth, align 4
  %ctx1 = load i64, ptr %ctx, align 4
  %depth2 = load i64, ptr %depth, align 4
  %call = call i64 @__json_ctx_get_first_child(i64 %ctx1, i64 %depth2)
  ret i64 %call
}

define internal i64 @idx_ctx_inc_count(i64 %0, i64 %1) {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 4
  %depth = alloca i64, align 8
  store i64 %1, ptr %depth, align 4
  %ctx1 = load i64, ptr %ctx, align 4
  %depth2 = load i64, ptr %depth, align 4
  %call = call i64 @__json_ctx_inc_count(i64 %ctx1, i64 %depth2)
  ret i64 0
}

define internal i64 @idx_skip_ws(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %from = alloca i64, align 8
  store i64 %1, ptr %from, align 4
  %to = alloca i64, align 8
  store i64 %2, ptr %to, align 4
  %p = alloca i64, align 8
  %from1 = load i64, ptr %from, align 4
  store i64 %from1, ptr %p, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge, %entry
  %p2 = load i64, ptr %p, align 4
  %to3 = load i64, ptr %to, align 4
  %lt = icmp slt i64 %p2, %to3
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input4 = load i64, ptr %input, align 4
  %p5 = load i64, ptr %p, align 4
  %call = call i64 @__tui_str_byte(i64 %input4, i64 %p5)
  %ne = icmp ne i64 %call, 32
  %ne.i64 = zext i1 %ne to i64
  %cond6 = trunc i64 %ne.i64 to i1
  br i1 %cond6, label %then, label %else

while.end:                                        ; preds = %while.cond
  %to29 = load i64, ptr %to, align 4
  ret i64 %to29

then:                                             ; preds = %while.body
  %ne7 = icmp ne i64 %call, 9
  %ne.i648 = zext i1 %ne7 to i64
  %cond9 = trunc i64 %ne.i648 to i1
  br i1 %cond9, label %then10, label %else11

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else, %merge12
  %ifval27 = phi i64 [ %ifval26, %merge12 ], [ 0, %else ]
  %p28 = load i64, ptr %p, align 4
  %add = add i64 %p28, 1
  store i64 %add, ptr %p, align 4
  br label %while.cond

then10:                                           ; preds = %then
  %ne13 = icmp ne i64 %call, 10
  %ne.i6414 = zext i1 %ne13 to i64
  %cond15 = trunc i64 %ne.i6414 to i1
  br i1 %cond15, label %then16, label %else17

else11:                                           ; preds = %then
  br label %merge12

merge12:                                          ; preds = %else11, %merge18
  %ifval26 = phi i64 [ %ifval, %merge18 ], [ 0, %else11 ]
  br label %merge

then16:                                           ; preds = %then10
  %ne19 = icmp ne i64 %call, 13
  %ne.i6420 = zext i1 %ne19 to i64
  %cond21 = trunc i64 %ne.i6420 to i1
  br i1 %cond21, label %then22, label %else23

else17:                                           ; preds = %then10
  br label %merge18

merge18:                                          ; preds = %else17, %merge24
  %ifval = phi i64 [ 0, %merge24 ], [ 0, %else17 ]
  br label %merge12

then22:                                           ; preds = %then16
  %p25 = load i64, ptr %p, align 4
  ret i64 %p25

else23:                                           ; preds = %then16
  br label %merge24

merge24:                                          ; preds = %else23
  br label %merge18
}

define internal i64 @idx_parse_number(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pool = alloca i64, align 8
  store i64 %1, ptr %pool, align 4
  %start = alloca i64, align 8
  store i64 %2, ptr %start, align 4
  %bound = alloca i64, align 8
  store i64 %3, ptr %bound, align 4
  %neg = alloca i64, align 8
  store i64 0, ptr %neg, align 4
  %p = alloca i64, align 8
  %start1 = load i64, ptr %start, align 4
  store i64 %start1, ptr %p, align 4
  %input2 = load i64, ptr %input, align 4
  %p3 = load i64, ptr %p, align 4
  %call = call i64 @__tui_str_byte(i64 %input2, i64 %p3)
  %eq = icmp eq i64 %call, 45
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  store i64 1, ptr %neg, align 4
  %p4 = load i64, ptr %p, align 4
  %add = add i64 %p4, 1
  store i64 %add, ptr %p, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ]
  %result = alloca i64, align 8
  store i64 0, ptr %result, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge14, %merge
  %p5 = load i64, ptr %p, align 4
  %bound6 = load i64, ptr %bound, align 4
  %lt = icmp slt i64 %p5, %bound6
  %lt.i64 = zext i1 %lt to i64
  %cond7 = trunc i64 %lt.i64 to i1
  br i1 %cond7, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input8 = load i64, ptr %input, align 4
  %p9 = load i64, ptr %p, align 4
  %call10 = call i64 @__tui_str_byte(i64 %input8, i64 %p9)
  %ge = icmp sge i64 %call10, 48
  %ge.i64 = zext i1 %ge to i64
  %cond11 = trunc i64 %ge.i64 to i1
  br i1 %cond11, label %then12, label %else13

while.end:                                        ; preds = %while.cond
  %neg59 = load i64, ptr %neg, align 4
  %cond60 = trunc i64 %neg59 to i1
  br i1 %cond60, label %then61, label %else62

then12:                                           ; preds = %while.body
  %le = icmp sle i64 %call10, 57
  %le.i64 = zext i1 %le to i64
  %cond15 = trunc i64 %le.i64 to i1
  br i1 %cond15, label %then16, label %else17

else13:                                           ; preds = %while.body
  %eq36 = icmp eq i64 %call10, 46
  %eq.i6437 = zext i1 %eq36 to i64
  %or.l38 = trunc i64 %eq.i6437 to i1
  br i1 %or.l38, label %or.merge40, label %or.rhs39

merge14:                                          ; preds = %merge53, %merge18
  %ifval58 = phi i64 [ %ifval35, %merge18 ], [ %ifval57, %merge53 ]
  br label %while.cond

then16:                                           ; preds = %then12
  %result19 = load i64, ptr %result, align 4
  %mul = mul i64 %result19, 10
  %sub = sub i64 %call10, 48
  %add20 = add i64 %mul, %sub
  store i64 %add20, ptr %result, align 4
  %p21 = load i64, ptr %p, align 4
  %add22 = add i64 %p21, 1
  store i64 %add22, ptr %p, align 4
  br label %merge18

else17:                                           ; preds = %then12
  %eq23 = icmp eq i64 %call10, 101
  %eq.i6424 = zext i1 %eq23 to i64
  %or.l = trunc i64 %eq.i6424 to i1
  br i1 %or.l, label %or.merge, label %or.rhs

merge18:                                          ; preds = %merge30, %then16
  %ifval35 = phi i64 [ %add22, %then16 ], [ %ifval34, %merge30 ]
  br label %merge14

or.rhs:                                           ; preds = %else17
  %eq25 = icmp eq i64 %call10, 69
  %eq.i6426 = zext i1 %eq25 to i64
  br label %or.merge

or.merge:                                         ; preds = %or.rhs, %else17
  %or = phi i64 [ 1, %else17 ], [ %eq.i6426, %or.rhs ]
  %cond27 = trunc i64 %or to i1
  br i1 %cond27, label %then28, label %else29

then28:                                           ; preds = %or.merge
  %p31 = load i64, ptr %p, align 4
  %add32 = add i64 %p31, 1
  store i64 %add32, ptr %p, align 4
  br label %merge30

else29:                                           ; preds = %or.merge
  %bound33 = load i64, ptr %bound, align 4
  store i64 %bound33, ptr %p, align 4
  br label %merge30

merge30:                                          ; preds = %else29, %then28
  %ifval34 = phi i64 [ %add32, %then28 ], [ %bound33, %else29 ]
  br label %merge18

or.rhs39:                                         ; preds = %else13
  %eq41 = icmp eq i64 %call10, 43
  %eq.i6442 = zext i1 %eq41 to i64
  br label %or.merge40

or.merge40:                                       ; preds = %or.rhs39, %else13
  %or43 = phi i64 [ 1, %else13 ], [ %eq.i6442, %or.rhs39 ]
  %or.l44 = trunc i64 %or43 to i1
  br i1 %or.l44, label %or.merge46, label %or.rhs45

or.rhs45:                                         ; preds = %or.merge40
  %eq47 = icmp eq i64 %call10, 45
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
  %bound56 = load i64, ptr %bound, align 4
  store i64 %bound56, ptr %p, align 4
  br label %merge53

merge53:                                          ; preds = %else52, %then51
  %ifval57 = phi i64 [ %add55, %then51 ], [ %bound56, %else52 ]
  br label %merge14

then61:                                           ; preds = %while.end
  %result64 = load i64, ptr %result, align 4
  %sub65 = sub i64 0, %result64
  store i64 %sub65, ptr %result, align 4
  br label %merge63

else62:                                           ; preds = %while.end
  br label %merge63

merge63:                                          ; preds = %else62, %then61
  %ifval66 = phi i64 [ %sub65, %then61 ], [ 0, %else62 ]
  %pool67 = load i64, ptr %pool, align 4
  %call68 = call i64 @IDX_T_NUMBER()
  %call69 = call i64 @idx_make_tag(i64 %call68, i64 0)
  %result70 = load i64, ptr %result, align 4
  %call71 = call i64 @idx_pool_push(i64 %pool67, i64 %call69, i64 %result70)
  ret i64 0
}

define internal i64 @idx_parse_scalar(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pool = alloca i64, align 8
  store i64 %1, ptr %pool, align 4
  %from = alloca i64, align 8
  store i64 %2, ptr %from, align 4
  %to = alloca i64, align 8
  store i64 %3, ptr %to, align 4
  %input1 = load i64, ptr %input, align 4
  %from2 = load i64, ptr %from, align 4
  %to3 = load i64, ptr %to, align 4
  %call = call i64 @idx_skip_ws(i64 %input1, i64 %from2, i64 %to3)
  %to4 = load i64, ptr %to, align 4
  %ge = icmp sge i64 %call, %to4
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %pool5 = load i64, ptr %pool, align 4
  %call6 = call i64 @IDX_T_NULL()
  %call7 = call i64 @idx_make_tag(i64 %call6, i64 0)
  %call8 = call i64 @idx_pool_push(i64 %pool5, i64 %call7, i64 0)
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input9 = load i64, ptr %input, align 4
  %call10 = call i64 @__tui_str_byte(i64 %input9, i64 %call)
  %eq = icmp eq i64 %call10, 116
  %eq.i64 = zext i1 %eq to i64
  %cond11 = trunc i64 %eq.i64 to i1
  br i1 %cond11, label %then12, label %else13

then12:                                           ; preds = %merge
  %add = add i64 %call, 4
  %to15 = load i64, ptr %to, align 4
  %le = icmp sle i64 %add, %to15
  %le.i64 = zext i1 %le to i64
  %cond16 = trunc i64 %le.i64 to i1
  br i1 %cond16, label %then17, label %else18

else13:                                           ; preds = %merge
  br label %merge14

merge14:                                          ; preds = %else13, %merge19
  %ifval53 = phi i64 [ %ifval52, %merge19 ], [ 0, %else13 ]
  %eq54 = icmp eq i64 %call10, 102
  %eq.i6455 = zext i1 %eq54 to i64
  %cond56 = trunc i64 %eq.i6455 to i1
  br i1 %cond56, label %then57, label %else58

then17:                                           ; preds = %then12
  %input20 = load i64, ptr %input, align 4
  %add21 = add i64 %call, 1
  %call22 = call i64 @__tui_str_byte(i64 %input20, i64 %add21)
  %eq23 = icmp eq i64 %call22, 114
  %eq.i6424 = zext i1 %eq23 to i64
  %cond25 = trunc i64 %eq.i6424 to i1
  br i1 %cond25, label %then26, label %else27

else18:                                           ; preds = %then12
  br label %merge19

merge19:                                          ; preds = %else18, %merge28
  %ifval52 = phi i64 [ %ifval51, %merge28 ], [ 0, %else18 ]
  br label %merge14

then26:                                           ; preds = %then17
  %input29 = load i64, ptr %input, align 4
  %add30 = add i64 %call, 2
  %call31 = call i64 @__tui_str_byte(i64 %input29, i64 %add30)
  %eq32 = icmp eq i64 %call31, 117
  %eq.i6433 = zext i1 %eq32 to i64
  %cond34 = trunc i64 %eq.i6433 to i1
  br i1 %cond34, label %then35, label %else36

else27:                                           ; preds = %then17
  br label %merge28

merge28:                                          ; preds = %else27, %merge37
  %ifval51 = phi i64 [ %ifval, %merge37 ], [ 0, %else27 ]
  br label %merge19

then35:                                           ; preds = %then26
  %input38 = load i64, ptr %input, align 4
  %add39 = add i64 %call, 3
  %call40 = call i64 @__tui_str_byte(i64 %input38, i64 %add39)
  %eq41 = icmp eq i64 %call40, 101
  %eq.i6442 = zext i1 %eq41 to i64
  %cond43 = trunc i64 %eq.i6442 to i1
  br i1 %cond43, label %then44, label %else45

else36:                                           ; preds = %then26
  br label %merge37

merge37:                                          ; preds = %else36, %merge46
  %ifval = phi i64 [ 0, %merge46 ], [ 0, %else36 ]
  br label %merge28

then44:                                           ; preds = %then35
  %pool47 = load i64, ptr %pool, align 4
  %call48 = call i64 @IDX_T_BOOL()
  %call49 = call i64 @idx_make_tag(i64 %call48, i64 0)
  %call50 = call i64 @idx_pool_push(i64 %pool47, i64 %call49, i64 1)
  ret i64 0

else45:                                           ; preds = %then35
  br label %merge46

merge46:                                          ; preds = %else45
  br label %merge37

then57:                                           ; preds = %merge14
  %add60 = add i64 %call, 5
  %to61 = load i64, ptr %to, align 4
  %le62 = icmp sle i64 %add60, %to61
  %le.i6463 = zext i1 %le62 to i64
  %cond64 = trunc i64 %le.i6463 to i1
  br i1 %cond64, label %then65, label %else66

else58:                                           ; preds = %merge14
  br label %merge59

merge59:                                          ; preds = %else58, %merge67
  %ifval112 = phi i64 [ %ifval111, %merge67 ], [ 0, %else58 ]
  %eq113 = icmp eq i64 %call10, 110
  %eq.i64114 = zext i1 %eq113 to i64
  %cond115 = trunc i64 %eq.i64114 to i1
  br i1 %cond115, label %then116, label %else117

then65:                                           ; preds = %then57
  %input68 = load i64, ptr %input, align 4
  %add69 = add i64 %call, 1
  %call70 = call i64 @__tui_str_byte(i64 %input68, i64 %add69)
  %eq71 = icmp eq i64 %call70, 97
  %eq.i6472 = zext i1 %eq71 to i64
  %cond73 = trunc i64 %eq.i6472 to i1
  br i1 %cond73, label %then74, label %else75

else66:                                           ; preds = %then57
  br label %merge67

merge67:                                          ; preds = %else66, %merge76
  %ifval111 = phi i64 [ %ifval110, %merge76 ], [ 0, %else66 ]
  br label %merge59

then74:                                           ; preds = %then65
  %input77 = load i64, ptr %input, align 4
  %add78 = add i64 %call, 2
  %call79 = call i64 @__tui_str_byte(i64 %input77, i64 %add78)
  %eq80 = icmp eq i64 %call79, 108
  %eq.i6481 = zext i1 %eq80 to i64
  %cond82 = trunc i64 %eq.i6481 to i1
  br i1 %cond82, label %then83, label %else84

else75:                                           ; preds = %then65
  br label %merge76

merge76:                                          ; preds = %else75, %merge85
  %ifval110 = phi i64 [ %ifval109, %merge85 ], [ 0, %else75 ]
  br label %merge67

then83:                                           ; preds = %then74
  %input86 = load i64, ptr %input, align 4
  %add87 = add i64 %call, 3
  %call88 = call i64 @__tui_str_byte(i64 %input86, i64 %add87)
  %eq89 = icmp eq i64 %call88, 115
  %eq.i6490 = zext i1 %eq89 to i64
  %cond91 = trunc i64 %eq.i6490 to i1
  br i1 %cond91, label %then92, label %else93

else84:                                           ; preds = %then74
  br label %merge85

merge85:                                          ; preds = %else84, %merge94
  %ifval109 = phi i64 [ %ifval108, %merge94 ], [ 0, %else84 ]
  br label %merge76

then92:                                           ; preds = %then83
  %input95 = load i64, ptr %input, align 4
  %add96 = add i64 %call, 4
  %call97 = call i64 @__tui_str_byte(i64 %input95, i64 %add96)
  %eq98 = icmp eq i64 %call97, 101
  %eq.i6499 = zext i1 %eq98 to i64
  %cond100 = trunc i64 %eq.i6499 to i1
  br i1 %cond100, label %then101, label %else102

else93:                                           ; preds = %then83
  br label %merge94

merge94:                                          ; preds = %else93, %merge103
  %ifval108 = phi i64 [ 0, %merge103 ], [ 0, %else93 ]
  br label %merge85

then101:                                          ; preds = %then92
  %pool104 = load i64, ptr %pool, align 4
  %call105 = call i64 @IDX_T_BOOL()
  %call106 = call i64 @idx_make_tag(i64 %call105, i64 0)
  %call107 = call i64 @idx_pool_push(i64 %pool104, i64 %call106, i64 0)
  ret i64 0

else102:                                          ; preds = %then92
  br label %merge103

merge103:                                         ; preds = %else102
  br label %merge94

then116:                                          ; preds = %merge59
  %add119 = add i64 %call, 4
  %to120 = load i64, ptr %to, align 4
  %le121 = icmp sle i64 %add119, %to120
  %le.i64122 = zext i1 %le121 to i64
  %cond123 = trunc i64 %le.i64122 to i1
  br i1 %cond123, label %then124, label %else125

else117:                                          ; preds = %merge59
  br label %merge118

merge118:                                         ; preds = %else117, %merge126
  %ifval161 = phi i64 [ %ifval160, %merge126 ], [ 0, %else117 ]
  %eq162 = icmp eq i64 %call10, 45
  %eq.i64163 = zext i1 %eq162 to i64
  %or.l = trunc i64 %eq.i64163 to i1
  br i1 %or.l, label %or.merge, label %or.rhs

then124:                                          ; preds = %then116
  %input127 = load i64, ptr %input, align 4
  %add128 = add i64 %call, 1
  %call129 = call i64 @__tui_str_byte(i64 %input127, i64 %add128)
  %eq130 = icmp eq i64 %call129, 117
  %eq.i64131 = zext i1 %eq130 to i64
  %cond132 = trunc i64 %eq.i64131 to i1
  br i1 %cond132, label %then133, label %else134

else125:                                          ; preds = %then116
  br label %merge126

merge126:                                         ; preds = %else125, %merge135
  %ifval160 = phi i64 [ %ifval159, %merge135 ], [ 0, %else125 ]
  br label %merge118

then133:                                          ; preds = %then124
  %input136 = load i64, ptr %input, align 4
  %add137 = add i64 %call, 2
  %call138 = call i64 @__tui_str_byte(i64 %input136, i64 %add137)
  %eq139 = icmp eq i64 %call138, 108
  %eq.i64140 = zext i1 %eq139 to i64
  %cond141 = trunc i64 %eq.i64140 to i1
  br i1 %cond141, label %then142, label %else143

else134:                                          ; preds = %then124
  br label %merge135

merge135:                                         ; preds = %else134, %merge144
  %ifval159 = phi i64 [ %ifval158, %merge144 ], [ 0, %else134 ]
  br label %merge126

then142:                                          ; preds = %then133
  %input145 = load i64, ptr %input, align 4
  %add146 = add i64 %call, 3
  %call147 = call i64 @__tui_str_byte(i64 %input145, i64 %add146)
  %eq148 = icmp eq i64 %call147, 108
  %eq.i64149 = zext i1 %eq148 to i64
  %cond150 = trunc i64 %eq.i64149 to i1
  br i1 %cond150, label %then151, label %else152

else143:                                          ; preds = %then133
  br label %merge144

merge144:                                         ; preds = %else143, %merge153
  %ifval158 = phi i64 [ 0, %merge153 ], [ 0, %else143 ]
  br label %merge135

then151:                                          ; preds = %then142
  %pool154 = load i64, ptr %pool, align 4
  %call155 = call i64 @IDX_T_NULL()
  %call156 = call i64 @idx_make_tag(i64 %call155, i64 0)
  %call157 = call i64 @idx_pool_push(i64 %pool154, i64 %call156, i64 0)
  ret i64 0

else152:                                          ; preds = %then142
  br label %merge153

merge153:                                         ; preds = %else152
  br label %merge144

or.rhs:                                           ; preds = %merge118
  %ge164 = icmp sge i64 %call10, 48
  %ge.i64165 = zext i1 %ge164 to i64
  %and.l = trunc i64 %ge.i64165 to i1
  br i1 %and.l, label %and.rhs, label %and.merge

or.merge:                                         ; preds = %and.merge, %merge118
  %or = phi i64 [ 1, %merge118 ], [ %and, %and.merge ]
  %cond168 = trunc i64 %or to i1
  br i1 %cond168, label %then169, label %else170

and.rhs:                                          ; preds = %or.rhs
  %le166 = icmp sle i64 %call10, 57
  %le.i64167 = zext i1 %le166 to i64
  %and.r = trunc i64 %le.i64167 to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %or.rhs
  %and = phi i64 [ 0, %or.rhs ], [ %le.i64167, %and.rhs ]
  br label %or.merge

then169:                                          ; preds = %or.merge
  %input172 = load i64, ptr %input, align 4
  %pool173 = load i64, ptr %pool, align 4
  %to174 = load i64, ptr %to, align 4
  %call175 = call i64 @idx_parse_number(i64 %input172, i64 %pool173, i64 %call, i64 %to174)
  ret i64 0

else170:                                          ; preds = %or.merge
  br label %merge171

merge171:                                         ; preds = %else170
  %pool176 = load i64, ptr %pool, align 4
  %call177 = call i64 @IDX_T_NULL()
  %call178 = call i64 @idx_make_tag(i64 %call177, i64 0)
  %call179 = call i64 @idx_pool_push(i64 %pool176, i64 %call178, i64 0)
  ret i64 0
}

define i64 @json_indexed_pool_build(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %si_handle = alloca i64, align 8
  store i64 %1, ptr %si_handle, align 4
  %si_handle1 = load i64, ptr %si_handle, align 4
  %call = call i64 @json_structural_count_simd(i64 %si_handle1)
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @strlen(i64 %input2)
  %cap = alloca i64, align 8
  %add = add i64 %call, 1
  store i64 %add, ptr %cap, align 4
  %cap4 = load i64, ptr %cap, align 4
  %lt = icmp slt i64 %cap4, 64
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
  %cap5 = load i64, ptr %cap, align 4
  %call6 = call i64 @idx_pool_alloc(i64 %cap5)
  %call7 = call i64 @__tui_buf_store(i64 %call6, i64 16, i64 %call3)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond8 = trunc i64 %eq.i64 to i1
  br i1 %cond8, label %then9, label %else10

then9:                                            ; preds = %merge
  %input12 = load i64, ptr %input, align 4
  %call13 = call i64 @__json_parse_scalar_fast(i64 %input12, i64 %call6, i64 0, i64 %call3)
  %call14 = call i64 @__json_pool_set_root(i64 %call6, i64 0)
  ret i64 %call6

else10:                                           ; preds = %merge
  br label %merge11

merge11:                                          ; preds = %else10
  %si_handle15 = load i64, ptr %si_handle, align 4
  %call16 = call i64 @json_structural_get_simd(i64 %si_handle15, i64 0)
  %input17 = load i64, ptr %input, align 4
  %call18 = call i64 @__tui_str_byte(i64 %input17, i64 %call16)
  %ne = icmp ne i64 %call18, 123
  %ne.i64 = zext i1 %ne to i64
  %cond19 = trunc i64 %ne.i64 to i1
  br i1 %cond19, label %then20, label %else21

then20:                                           ; preds = %merge11
  %ne23 = icmp ne i64 %call18, 91
  %ne.i6424 = zext i1 %ne23 to i64
  %cond25 = trunc i64 %ne.i6424 to i1
  br i1 %cond25, label %then26, label %else27

else21:                                           ; preds = %merge11
  br label %merge22

merge22:                                          ; preds = %else21, %merge28
  %ifval39 = phi i64 [ %ifval38, %merge28 ], [ 0, %else21 ]
  %call40 = call i64 @idx_ctx_alloc()
  %call41 = call i64 @__vela_page_alloc(i64 8)
  %call42 = call i64 @__json_depth_store(i64 %call41, i64 0)
  %si = alloca i64, align 8
  store i64 0, ptr %si, align 4
  br label %while.cond

then26:                                           ; preds = %then20
  %ne29 = icmp ne i64 %call18, 34
  %ne.i6430 = zext i1 %ne29 to i64
  %cond31 = trunc i64 %ne.i6430 to i1
  br i1 %cond31, label %then32, label %else33

else27:                                           ; preds = %then20
  br label %merge28

merge28:                                          ; preds = %else27, %merge34
  %ifval38 = phi i64 [ 0, %merge34 ], [ 0, %else27 ]
  br label %merge22

then32:                                           ; preds = %then26
  %input35 = load i64, ptr %input, align 4
  %call36 = call i64 @__json_parse_scalar_fast(i64 %input35, i64 %call6, i64 0, i64 %call16)
  %call37 = call i64 @__json_pool_set_root(i64 %call6, i64 0)
  ret i64 %call6

else33:                                           ; preds = %then26
  br label %merge34

merge34:                                          ; preds = %else33
  br label %merge28

while.cond:                                       ; preds = %merge57, %merge22
  %si43 = load i64, ptr %si, align 4
  %lt44 = icmp slt i64 %si43, %call
  %lt.i6445 = zext i1 %lt44 to i64
  %cond46 = trunc i64 %lt.i6445 to i1
  br i1 %cond46, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %si_handle47 = load i64, ptr %si_handle, align 4
  %si48 = load i64, ptr %si, align 4
  %call49 = call i64 @json_structural_get_simd(i64 %si_handle47, i64 %si48)
  %input50 = load i64, ptr %input, align 4
  %call51 = call i64 @__tui_str_byte(i64 %input50, i64 %call49)
  %eq52 = icmp eq i64 %call51, 123
  %eq.i6453 = zext i1 %eq52 to i64
  %cond54 = trunc i64 %eq.i6453 to i1
  br i1 %cond54, label %then55, label %else56

while.end:                                        ; preds = %while.cond
  %call390 = call i64 @__json_pool_set_root(i64 %call6, i64 0)
  ret i64 %call6

then55:                                           ; preds = %while.body
  %call58 = call i64 @IDX_T_OBJECT()
  %call59 = call i64 @idx_make_tag(i64 %call58, i64 0)
  %call60 = call i64 @idx_pool_push(i64 %call6, i64 %call59, i64 0)
  %call61 = call i64 @idx_pool_count(i64 %call6)
  %call62 = call i64 @idx_ctx_push(i64 %call40, i64 %call41, i64 %call60, i64 %call61)
  %si63 = load i64, ptr %si, align 4
  %add64 = add i64 %si63, 1
  store i64 %add64, ptr %si, align 4
  br label %merge57

else56:                                           ; preds = %while.body
  %eq65 = icmp eq i64 %call51, 125
  %eq.i6466 = zext i1 %eq65 to i64
  %cond67 = trunc i64 %eq.i6466 to i1
  br i1 %cond67, label %then68, label %else69

merge57:                                          ; preds = %merge70, %then55
  %ifval389 = phi i64 [ %add64, %then55 ], [ %ifval388, %merge70 ]
  br label %while.cond

then68:                                           ; preds = %else56
  %call71 = call i64 @__json_depth_load(i64 %call41)
  %sub = sub i64 %call71, 1
  %call72 = call i64 @idx_ctx_node(i64 %call40, i64 %sub)
  %call73 = call i64 @idx_ctx_count(i64 %call40, i64 %sub)
  %call74 = call i64 @idx_ctx_first_child(i64 %call40, i64 %sub)
  %call75 = call i64 @IDX_T_OBJECT()
  %call76 = call i64 @idx_make_tag(i64 %call75, i64 %call73)
  %call77 = call i64 @idx_pool_set_tag(i64 %call6, i64 %call72, i64 %call76)
  %call78 = call i64 @idx_pool_set_payload(i64 %call6, i64 %call72, i64 %call74)
  %call79 = call i64 @idx_ctx_pop(i64 %call40, i64 %call41)
  %si80 = load i64, ptr %si, align 4
  %add81 = add i64 %si80, 1
  store i64 %add81, ptr %si, align 4
  %gt = icmp sgt i64 %sub, 0
  %gt.i64 = zext i1 %gt to i64
  %cond82 = trunc i64 %gt.i64 to i1
  br i1 %cond82, label %then83, label %else84

else69:                                           ; preds = %else56
  %eq89 = icmp eq i64 %call51, 91
  %eq.i6490 = zext i1 %eq89 to i64
  %cond91 = trunc i64 %eq.i6490 to i1
  br i1 %cond91, label %then92, label %else93

merge70:                                          ; preds = %merge94, %merge85
  %ifval388 = phi i64 [ %ifval88, %merge85 ], [ %ifval387, %merge94 ]
  br label %merge57

then83:                                           ; preds = %then68
  %sub86 = sub i64 %sub, 1
  %call87 = call i64 @idx_ctx_inc_count(i64 %call40, i64 %sub86)
  br label %merge85

else84:                                           ; preds = %then68
  br label %merge85

merge85:                                          ; preds = %else84, %then83
  %ifval88 = phi i64 [ %call87, %then83 ], [ 0, %else84 ]
  br label %merge70

then92:                                           ; preds = %else69
  %call95 = call i64 @IDX_T_ARRAY()
  %call96 = call i64 @idx_make_tag(i64 %call95, i64 0)
  %call97 = call i64 @idx_pool_push(i64 %call6, i64 %call96, i64 0)
  %call98 = call i64 @idx_pool_count(i64 %call6)
  %call99 = call i64 @idx_ctx_push(i64 %call40, i64 %call41, i64 %call97, i64 %call98)
  %si100 = load i64, ptr %si, align 4
  %add101 = add i64 %si100, 1
  store i64 %add101, ptr %si, align 4
  %si102 = load i64, ptr %si, align 4
  %lt103 = icmp slt i64 %si102, %call
  %lt.i64104 = zext i1 %lt103 to i64
  %cond105 = trunc i64 %lt.i64104 to i1
  br i1 %cond105, label %then106, label %else107

else93:                                           ; preds = %else69
  %eq165 = icmp eq i64 %call51, 93
  %eq.i64166 = zext i1 %eq165 to i64
  %cond167 = trunc i64 %eq.i64166 to i1
  br i1 %cond167, label %then168, label %else169

merge94:                                          ; preds = %merge170, %merge108
  %ifval387 = phi i64 [ %ifval164, %merge108 ], [ %ifval386, %merge170 ]
  br label %merge70

then106:                                          ; preds = %then92
  %si_handle109 = load i64, ptr %si_handle, align 4
  %si110 = load i64, ptr %si, align 4
  %call111 = call i64 @json_structural_get_simd(i64 %si_handle109, i64 %si110)
  %input112 = load i64, ptr %input, align 4
  %call113 = call i64 @__tui_str_byte(i64 %input112, i64 %call111)
  %eq114 = icmp eq i64 %call113, 93
  %eq.i64115 = zext i1 %eq114 to i64
  %cond116 = trunc i64 %eq.i64115 to i1
  br i1 %cond116, label %then117, label %else118

else107:                                          ; preds = %then92
  br label %merge108

merge108:                                         ; preds = %else107, %merge119
  %ifval164 = phi i64 [ %ifval163, %merge119 ], [ 0, %else107 ]
  br label %merge94

then117:                                          ; preds = %then106
  %input120 = load i64, ptr %input, align 4
  %add121 = add i64 %call49, 1
  %call122 = call i64 @idx_skip_ws(i64 %input120, i64 %add121, i64 %call111)
  %lt123 = icmp slt i64 %call122, %call111
  %lt.i64124 = zext i1 %lt123 to i64
  %cond125 = trunc i64 %lt.i64124 to i1
  br i1 %cond125, label %then126, label %else127

else118:                                          ; preds = %then106
  %ne136 = icmp ne i64 %call113, 34
  %ne.i64137 = zext i1 %ne136 to i64
  %cond138 = trunc i64 %ne.i64137 to i1
  br i1 %cond138, label %then139, label %else140

merge119:                                         ; preds = %merge141, %merge128
  %ifval163 = phi i64 [ %ifval135, %merge128 ], [ %ifval162, %merge141 ]
  br label %merge108

then126:                                          ; preds = %then117
  %input129 = load i64, ptr %input, align 4
  %add130 = add i64 %call49, 1
  %call131 = call i64 @__json_parse_scalar_fast(i64 %input129, i64 %call6, i64 %add130, i64 %call111)
  %call132 = call i64 @__json_depth_load(i64 %call41)
  %sub133 = sub i64 %call132, 1
  %call134 = call i64 @idx_ctx_inc_count(i64 %call40, i64 %sub133)
  br label %merge128

else127:                                          ; preds = %then117
  br label %merge128

merge128:                                         ; preds = %else127, %then126
  %ifval135 = phi i64 [ %call134, %then126 ], [ 0, %else127 ]
  br label %merge119

then139:                                          ; preds = %else118
  %ne142 = icmp ne i64 %call113, 123
  %ne.i64143 = zext i1 %ne142 to i64
  %cond144 = trunc i64 %ne.i64143 to i1
  br i1 %cond144, label %then145, label %else146

else140:                                          ; preds = %else118
  br label %merge141

merge141:                                         ; preds = %else140, %merge147
  %ifval162 = phi i64 [ %ifval161, %merge147 ], [ 0, %else140 ]
  br label %merge119

then145:                                          ; preds = %then139
  %ne148 = icmp ne i64 %call113, 91
  %ne.i64149 = zext i1 %ne148 to i64
  %cond150 = trunc i64 %ne.i64149 to i1
  br i1 %cond150, label %then151, label %else152

else146:                                          ; preds = %then139
  br label %merge147

merge147:                                         ; preds = %else146, %merge153
  %ifval161 = phi i64 [ %ifval160, %merge153 ], [ 0, %else146 ]
  br label %merge141

then151:                                          ; preds = %then145
  %input154 = load i64, ptr %input, align 4
  %add155 = add i64 %call49, 1
  %call156 = call i64 @__json_parse_scalar_fast(i64 %input154, i64 %call6, i64 %add155, i64 %call111)
  %call157 = call i64 @__json_depth_load(i64 %call41)
  %sub158 = sub i64 %call157, 1
  %call159 = call i64 @idx_ctx_inc_count(i64 %call40, i64 %sub158)
  br label %merge153

else152:                                          ; preds = %then145
  br label %merge153

merge153:                                         ; preds = %else152, %then151
  %ifval160 = phi i64 [ %call159, %then151 ], [ 0, %else152 ]
  br label %merge147

then168:                                          ; preds = %else93
  %call171 = call i64 @__json_depth_load(i64 %call41)
  %sub172 = sub i64 %call171, 1
  %call173 = call i64 @idx_ctx_node(i64 %call40, i64 %sub172)
  %call174 = call i64 @idx_ctx_count(i64 %call40, i64 %sub172)
  %call175 = call i64 @idx_ctx_first_child(i64 %call40, i64 %sub172)
  %call176 = call i64 @IDX_T_ARRAY()
  %call177 = call i64 @idx_make_tag(i64 %call176, i64 %call174)
  %call178 = call i64 @idx_pool_set_tag(i64 %call6, i64 %call173, i64 %call177)
  %call179 = call i64 @idx_pool_set_payload(i64 %call6, i64 %call173, i64 %call175)
  %call180 = call i64 @idx_ctx_pop(i64 %call40, i64 %call41)
  %si181 = load i64, ptr %si, align 4
  %add182 = add i64 %si181, 1
  store i64 %add182, ptr %si, align 4
  %gt183 = icmp sgt i64 %sub172, 0
  %gt.i64184 = zext i1 %gt183 to i64
  %cond185 = trunc i64 %gt.i64184 to i1
  br i1 %cond185, label %then186, label %else187

else169:                                          ; preds = %else93
  %eq192 = icmp eq i64 %call51, 34
  %eq.i64193 = zext i1 %eq192 to i64
  %cond194 = trunc i64 %eq.i64193 to i1
  br i1 %cond194, label %then195, label %else196

merge170:                                         ; preds = %merge197, %merge188
  %ifval386 = phi i64 [ %ifval191, %merge188 ], [ %ifval385, %merge197 ]
  br label %merge94

then186:                                          ; preds = %then168
  %sub189 = sub i64 %sub172, 1
  %call190 = call i64 @idx_ctx_inc_count(i64 %call40, i64 %sub189)
  br label %merge188

else187:                                          ; preds = %then168
  br label %merge188

merge188:                                         ; preds = %else187, %then186
  %ifval191 = phi i64 [ %call190, %then186 ], [ 0, %else187 ]
  br label %merge170

then195:                                          ; preds = %else169
  %si198 = load i64, ptr %si, align 4
  %add199 = add i64 %si198, 1
  store i64 %add199, ptr %si, align 4
  %si200 = load i64, ptr %si, align 4
  %ge = icmp sge i64 %si200, %call
  %ge.i64 = zext i1 %ge to i64
  %cond201 = trunc i64 %ge.i64 to i1
  br i1 %cond201, label %then202, label %else203

else196:                                          ; preds = %else169
  %eq260 = icmp eq i64 %call51, 58
  %eq.i64261 = zext i1 %eq260 to i64
  %cond262 = trunc i64 %eq.i64261 to i1
  br i1 %cond262, label %then263, label %else264

merge197:                                         ; preds = %merge265, %merge204
  %ifval385 = phi i64 [ %ifval259, %merge204 ], [ %ifval384, %merge265 ]
  br label %merge170

then202:                                          ; preds = %then195
  %call205 = call i64 @IDX_T_STRING()
  %call206 = call i64 @idx_make_tag(i64 %call205, i64 0)
  %add207 = add i64 %call49, 1
  %call208 = call i64 @idx_pool_push(i64 %call6, i64 %call206, i64 %add207)
  store i64 %call, ptr %si, align 4
  br label %merge204

else203:                                          ; preds = %then195
  %si_handle209 = load i64, ptr %si_handle, align 4
  %si210 = load i64, ptr %si, align 4
  %call211 = call i64 @json_structural_get_simd(i64 %si_handle209, i64 %si210)
  %add212 = add i64 %call49, 1
  %sub213 = sub i64 %call211, %call49
  %sub214 = sub i64 %sub213, 1
  %si215 = load i64, ptr %si, align 4
  %add216 = add i64 %si215, 1
  store i64 %add216, ptr %si, align 4
  %is_key = alloca i64, align 8
  store i64 0, ptr %is_key, align 4
  %si217 = load i64, ptr %si, align 4
  %lt218 = icmp slt i64 %si217, %call
  %lt.i64219 = zext i1 %lt218 to i64
  %cond220 = trunc i64 %lt.i64219 to i1
  br i1 %cond220, label %then221, label %else222

merge204:                                         ; preds = %merge241, %then202
  %ifval259 = phi i64 [ %call, %then202 ], [ %ifval258, %merge241 ]
  br label %merge197

then221:                                          ; preds = %else203
  %si_handle224 = load i64, ptr %si_handle, align 4
  %si225 = load i64, ptr %si, align 4
  %call226 = call i64 @json_structural_get_simd(i64 %si_handle224, i64 %si225)
  %input227 = load i64, ptr %input, align 4
  %call228 = call i64 @__tui_str_byte(i64 %input227, i64 %call226)
  %eq229 = icmp eq i64 %call228, 58
  %eq.i64230 = zext i1 %eq229 to i64
  %cond231 = trunc i64 %eq.i64230 to i1
  br i1 %cond231, label %then232, label %else233

else222:                                          ; preds = %else203
  br label %merge223

merge223:                                         ; preds = %else222, %merge234
  %ifval236 = phi i64 [ %ifval235, %merge234 ], [ 0, %else222 ]
  %is_key237 = load i64, ptr %is_key, align 4
  %cond238 = trunc i64 %is_key237 to i1
  br i1 %cond238, label %then239, label %else240

then232:                                          ; preds = %then221
  store i64 1, ptr %is_key, align 4
  br label %merge234

else233:                                          ; preds = %then221
  br label %merge234

merge234:                                         ; preds = %else233, %then232
  %ifval235 = phi i64 [ 1, %then232 ], [ 0, %else233 ]
  br label %merge223

then239:                                          ; preds = %merge223
  %call242 = call i64 @IDX_T_KEY()
  %call243 = call i64 @idx_make_tag(i64 %call242, i64 %sub214)
  %call244 = call i64 @idx_pool_push(i64 %call6, i64 %call243, i64 %add212)
  br label %merge241

else240:                                          ; preds = %merge223
  %call245 = call i64 @IDX_T_STRING()
  %call246 = call i64 @idx_make_tag(i64 %call245, i64 %sub214)
  %call247 = call i64 @idx_pool_push(i64 %call6, i64 %call246, i64 %add212)
  %call248 = call i64 @__json_depth_load(i64 %call41)
  %gt249 = icmp sgt i64 %call248, 0
  %gt.i64250 = zext i1 %gt249 to i64
  %cond251 = trunc i64 %gt.i64250 to i1
  br i1 %cond251, label %then252, label %else253

merge241:                                         ; preds = %merge254, %then239
  %ifval258 = phi i64 [ %call244, %then239 ], [ %ifval257, %merge254 ]
  br label %merge204

then252:                                          ; preds = %else240
  %sub255 = sub i64 %call248, 1
  %call256 = call i64 @idx_ctx_inc_count(i64 %call40, i64 %sub255)
  br label %merge254

else253:                                          ; preds = %else240
  br label %merge254

merge254:                                         ; preds = %else253, %then252
  %ifval257 = phi i64 [ %call256, %then252 ], [ 0, %else253 ]
  br label %merge241

then263:                                          ; preds = %else196
  %si266 = load i64, ptr %si, align 4
  %add267 = add i64 %si266, 1
  store i64 %add267, ptr %si, align 4
  %si268 = load i64, ptr %si, align 4
  %lt269 = icmp slt i64 %si268, %call
  %lt.i64270 = zext i1 %lt269 to i64
  %cond271 = trunc i64 %lt.i64270 to i1
  br i1 %cond271, label %then272, label %else273

else264:                                          ; preds = %else196
  %eq315 = icmp eq i64 %call51, 44
  %eq.i64316 = zext i1 %eq315 to i64
  %cond317 = trunc i64 %eq.i64316 to i1
  br i1 %cond317, label %then318, label %else319

merge265:                                         ; preds = %merge320, %merge274
  %ifval384 = phi i64 [ %ifval314, %merge274 ], [ %ifval383, %merge320 ]
  br label %merge197

then272:                                          ; preds = %then263
  %si_handle275 = load i64, ptr %si_handle, align 4
  %si276 = load i64, ptr %si, align 4
  %call277 = call i64 @json_structural_get_simd(i64 %si_handle275, i64 %si276)
  %input278 = load i64, ptr %input, align 4
  %call279 = call i64 @__tui_str_byte(i64 %input278, i64 %call277)
  %ne280 = icmp ne i64 %call279, 34
  %ne.i64281 = zext i1 %ne280 to i64
  %cond282 = trunc i64 %ne.i64281 to i1
  br i1 %cond282, label %then283, label %else284

else273:                                          ; preds = %then263
  br label %merge274

merge274:                                         ; preds = %else273, %merge285
  %ifval314 = phi i64 [ %ifval313, %merge285 ], [ 0, %else273 ]
  br label %merge265

then283:                                          ; preds = %then272
  %ne286 = icmp ne i64 %call279, 123
  %ne.i64287 = zext i1 %ne286 to i64
  %cond288 = trunc i64 %ne.i64287 to i1
  br i1 %cond288, label %then289, label %else290

else284:                                          ; preds = %then272
  br label %merge285

merge285:                                         ; preds = %else284, %merge291
  %ifval313 = phi i64 [ %ifval312, %merge291 ], [ 0, %else284 ]
  br label %merge274

then289:                                          ; preds = %then283
  %ne292 = icmp ne i64 %call279, 91
  %ne.i64293 = zext i1 %ne292 to i64
  %cond294 = trunc i64 %ne.i64293 to i1
  br i1 %cond294, label %then295, label %else296

else290:                                          ; preds = %then283
  br label %merge291

merge291:                                         ; preds = %else290, %merge297
  %ifval312 = phi i64 [ %ifval311, %merge297 ], [ 0, %else290 ]
  br label %merge285

then295:                                          ; preds = %then289
  %input298 = load i64, ptr %input, align 4
  %add299 = add i64 %call49, 1
  %call300 = call i64 @__json_parse_scalar_fast(i64 %input298, i64 %call6, i64 %add299, i64 %call277)
  %call301 = call i64 @__json_depth_load(i64 %call41)
  %gt302 = icmp sgt i64 %call301, 0
  %gt.i64303 = zext i1 %gt302 to i64
  %cond304 = trunc i64 %gt.i64303 to i1
  br i1 %cond304, label %then305, label %else306

else296:                                          ; preds = %then289
  br label %merge297

merge297:                                         ; preds = %else296, %merge307
  %ifval311 = phi i64 [ %ifval310, %merge307 ], [ 0, %else296 ]
  br label %merge291

then305:                                          ; preds = %then295
  %sub308 = sub i64 %call301, 1
  %call309 = call i64 @idx_ctx_inc_count(i64 %call40, i64 %sub308)
  br label %merge307

else306:                                          ; preds = %then295
  br label %merge307

merge307:                                         ; preds = %else306, %then305
  %ifval310 = phi i64 [ %call309, %then305 ], [ 0, %else306 ]
  br label %merge297

then318:                                          ; preds = %else264
  %si321 = load i64, ptr %si, align 4
  %add322 = add i64 %si321, 1
  store i64 %add322, ptr %si, align 4
  %si323 = load i64, ptr %si, align 4
  %lt324 = icmp slt i64 %si323, %call
  %lt.i64325 = zext i1 %lt324 to i64
  %cond326 = trunc i64 %lt.i64325 to i1
  br i1 %cond326, label %then327, label %else328

else319:                                          ; preds = %else264
  %si381 = load i64, ptr %si, align 4
  %add382 = add i64 %si381, 1
  store i64 %add382, ptr %si, align 4
  br label %merge320

merge320:                                         ; preds = %else319, %merge329
  %ifval383 = phi i64 [ %ifval380, %merge329 ], [ %add382, %else319 ]
  br label %merge265

then327:                                          ; preds = %then318
  %si_handle330 = load i64, ptr %si_handle, align 4
  %si331 = load i64, ptr %si, align 4
  %call332 = call i64 @json_structural_get_simd(i64 %si_handle330, i64 %si331)
  %input333 = load i64, ptr %input, align 4
  %call334 = call i64 @__tui_str_byte(i64 %input333, i64 %call332)
  %ne335 = icmp ne i64 %call334, 34
  %ne.i64336 = zext i1 %ne335 to i64
  %cond337 = trunc i64 %ne.i64336 to i1
  br i1 %cond337, label %then338, label %else339

else328:                                          ; preds = %then318
  br label %merge329

merge329:                                         ; preds = %else328, %merge340
  %ifval380 = phi i64 [ %ifval379, %merge340 ], [ 0, %else328 ]
  br label %merge320

then338:                                          ; preds = %then327
  %ne341 = icmp ne i64 %call334, 123
  %ne.i64342 = zext i1 %ne341 to i64
  %cond343 = trunc i64 %ne.i64342 to i1
  br i1 %cond343, label %then344, label %else345

else339:                                          ; preds = %then327
  br label %merge340

merge340:                                         ; preds = %else339, %merge346
  %ifval379 = phi i64 [ %ifval378, %merge346 ], [ 0, %else339 ]
  br label %merge329

then344:                                          ; preds = %then338
  %ne347 = icmp ne i64 %call334, 91
  %ne.i64348 = zext i1 %ne347 to i64
  %cond349 = trunc i64 %ne.i64348 to i1
  br i1 %cond349, label %then350, label %else351

else345:                                          ; preds = %then338
  br label %merge346

merge346:                                         ; preds = %else345, %merge352
  %ifval378 = phi i64 [ %ifval377, %merge352 ], [ 0, %else345 ]
  br label %merge340

then350:                                          ; preds = %then344
  %call353 = call i64 @__json_depth_load(i64 %call41)
  %gt354 = icmp sgt i64 %call353, 0
  %gt.i64355 = zext i1 %gt354 to i64
  %cond356 = trunc i64 %gt.i64355 to i1
  br i1 %cond356, label %then357, label %else358

else351:                                          ; preds = %then344
  br label %merge352

merge352:                                         ; preds = %else351, %merge359
  %ifval377 = phi i64 [ %ifval376, %merge359 ], [ 0, %else351 ]
  br label %merge346

then357:                                          ; preds = %then350
  %sub360 = sub i64 %call353, 1
  %call361 = call i64 @idx_ctx_node(i64 %call40, i64 %sub360)
  %call362 = call i64 @__json_pool_get_tag(i64 %call6, i64 %call361)
  %rem = srem i64 %call362, 256
  %call363 = call i64 @IDX_T_ARRAY()
  %eq364 = icmp eq i64 %rem, %call363
  %eq.i64365 = zext i1 %eq364 to i64
  %cond366 = trunc i64 %eq.i64365 to i1
  br i1 %cond366, label %then367, label %else368

else358:                                          ; preds = %then350
  br label %merge359

merge359:                                         ; preds = %else358, %merge369
  %ifval376 = phi i64 [ %ifval375, %merge369 ], [ 0, %else358 ]
  br label %merge352

then367:                                          ; preds = %then357
  %input370 = load i64, ptr %input, align 4
  %add371 = add i64 %call49, 1
  %call372 = call i64 @__json_parse_scalar_fast(i64 %input370, i64 %call6, i64 %add371, i64 %call332)
  %sub373 = sub i64 %call353, 1
  %call374 = call i64 @idx_ctx_inc_count(i64 %call40, i64 %sub373)
  br label %merge369

else368:                                          ; preds = %then357
  br label %merge369

merge369:                                         ; preds = %else368, %then367
  %ifval375 = phi i64 [ %call374, %then367 ], [ 0, %else368 ]
  br label %merge359
}

define i64 @json_pool_parse_fast(i64 %0) {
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
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %add = add i64 %call, 1
  %mul = mul i64 %add, 4
  %add2 = add i64 8, %mul
  %call3 = call i64 @__vela_page_alloc(i64 %add2)
  %call4 = call i64 @__tui_buf_store(i64 %call3, i64 0, i64 0)
  %input5 = load i64, ptr %input, align 4
  %call6 = call i64 @json_structural_scan_simd_into(i64 %input5, i64 %call3)
  %call7 = call i64 @json_structural_count_simd(i64 %call3)
  %pool_cap = alloca i64, align 8
  %add8 = add i64 %call7, 1
  store i64 %add8, ptr %pool_cap, align 4
  %pool_cap9 = load i64, ptr %pool_cap, align 4
  %lt = icmp slt i64 %pool_cap9, 64
  %lt.i64 = zext i1 %lt to i64
  %cond10 = trunc i64 %lt.i64 to i1
  br i1 %cond10, label %then11, label %else12

then11:                                           ; preds = %merge
  store i64 64, ptr %pool_cap, align 4
  br label %merge13

else12:                                           ; preds = %merge
  br label %merge13

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ 64, %then11 ], [ 0, %else12 ]
  %call14 = call i64 @IDX_POOL_HEADER()
  %pool_cap15 = load i64, ptr %pool_cap, align 4
  %call16 = call i64 @IDX_NODE_SIZE()
  %mul17 = mul i64 %pool_cap15, %call16
  %add18 = add i64 %call14, %mul17
  %call19 = call i64 @IDX_STACK_MAX()
  %mul20 = mul i64 %call19, 24
  %add21 = add i64 %add18, %mul20
  %add22 = add i64 %add21, 8
  %call23 = call i64 @__vela_page_alloc(i64 %add22)
  %add24 = add i64 %call23, %add18
  %add25 = add i64 %add24, %mul20
  %pool_cap26 = load i64, ptr %pool_cap, align 4
  %call27 = call i64 @__json_pool_init(i64 %call23, i64 %pool_cap26, i64 %call)
  %call28 = call i64 @__json_depth_store(i64 %add25, i64 0)
  %eq = icmp eq i64 %call7, 0
  %eq.i64 = zext i1 %eq to i64
  %cond29 = trunc i64 %eq.i64 to i1
  br i1 %cond29, label %then30, label %else31

then30:                                           ; preds = %merge13
  %input33 = load i64, ptr %input, align 4
  %call34 = call i64 @__json_parse_scalar_fast(i64 %input33, i64 %call23, i64 0, i64 %call)
  %call35 = call i64 @__json_pool_set_root(i64 %call23, i64 0)
  ret i64 %call23

else31:                                           ; preds = %merge13
  br label %merge32

merge32:                                          ; preds = %else31
  %input36 = load i64, ptr %input, align 4
  %call37 = call i64 @__json_si_get_byte(i64 %call3, i64 0, i64 %input36)
  %ne = icmp ne i64 %call37, 123
  %ne.i64 = zext i1 %ne to i64
  %cond38 = trunc i64 %ne.i64 to i1
  br i1 %cond38, label %then39, label %else40

then39:                                           ; preds = %merge32
  %ne42 = icmp ne i64 %call37, 91
  %ne.i6443 = zext i1 %ne42 to i64
  %cond44 = trunc i64 %ne.i6443 to i1
  br i1 %cond44, label %then45, label %else46

else40:                                           ; preds = %merge32
  br label %merge41

merge41:                                          ; preds = %else40, %merge47
  %ifval59 = phi i64 [ %ifval58, %merge47 ], [ 0, %else40 ]
  %si = alloca i64, align 8
  store i64 0, ptr %si, align 4
  br label %while.cond

then45:                                           ; preds = %then39
  %ne48 = icmp ne i64 %call37, 34
  %ne.i6449 = zext i1 %ne48 to i64
  %cond50 = trunc i64 %ne.i6449 to i1
  br i1 %cond50, label %then51, label %else52

else46:                                           ; preds = %then39
  br label %merge47

merge47:                                          ; preds = %else46, %merge53
  %ifval58 = phi i64 [ 0, %merge53 ], [ 0, %else46 ]
  br label %merge41

then51:                                           ; preds = %then45
  %call54 = call i64 @__json_si_get_pos(i64 %call3, i64 0)
  %input55 = load i64, ptr %input, align 4
  %call56 = call i64 @__json_parse_scalar_fast(i64 %input55, i64 %call23, i64 0, i64 %call54)
  %call57 = call i64 @__json_pool_set_root(i64 %call23, i64 0)
  ret i64 %call23

else52:                                           ; preds = %then45
  br label %merge53

merge53:                                          ; preds = %else52
  br label %merge47

while.cond:                                       ; preds = %merge72, %merge41
  %si60 = load i64, ptr %si, align 4
  %lt61 = icmp slt i64 %si60, %call7
  %lt.i6462 = zext i1 %lt61 to i64
  %cond63 = trunc i64 %lt.i6462 to i1
  br i1 %cond63, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %si64 = load i64, ptr %si, align 4
  %input65 = load i64, ptr %input, align 4
  %call66 = call i64 @__json_si_get_byte(i64 %call3, i64 %si64, i64 %input65)
  %eq67 = icmp eq i64 %call66, 123
  %eq.i6468 = zext i1 %eq67 to i64
  %cond69 = trunc i64 %eq.i6468 to i1
  br i1 %cond69, label %then70, label %else71

while.end:                                        ; preds = %while.cond
  %call360 = call i64 @__json_pool_set_root(i64 %call23, i64 0)
  ret i64 %call23

then70:                                           ; preds = %while.body
  %call73 = call i64 @IDX_T_OBJECT()
  %call74 = call i64 @__json_open_container(i64 %call23, i64 %add24, i64 %add25, i64 %call73)
  %si75 = load i64, ptr %si, align 4
  %add76 = add i64 %si75, 1
  store i64 %add76, ptr %si, align 4
  br label %merge72

else71:                                           ; preds = %while.body
  %eq77 = icmp eq i64 %call66, 125
  %eq.i6478 = zext i1 %eq77 to i64
  %cond79 = trunc i64 %eq.i6478 to i1
  br i1 %cond79, label %then80, label %else81

merge72:                                          ; preds = %merge82, %then70
  %ifval359 = phi i64 [ %add76, %then70 ], [ %ifval358, %merge82 ]
  br label %while.cond

then80:                                           ; preds = %else71
  %call83 = call i64 @IDX_T_OBJECT()
  %call84 = call i64 @__json_close_container(i64 %call23, i64 %add24, i64 %add25, i64 %call83)
  %si85 = load i64, ptr %si, align 4
  %add86 = add i64 %si85, 1
  store i64 %add86, ptr %si, align 4
  br label %merge82

else81:                                           ; preds = %else71
  %eq87 = icmp eq i64 %call66, 91
  %eq.i6488 = zext i1 %eq87 to i64
  %cond89 = trunc i64 %eq.i6488 to i1
  br i1 %cond89, label %then90, label %else91

merge82:                                          ; preds = %merge92, %then80
  %ifval358 = phi i64 [ %add86, %then80 ], [ %ifval357, %merge92 ]
  br label %merge72

then90:                                           ; preds = %else81
  %call93 = call i64 @IDX_T_ARRAY()
  %call94 = call i64 @__json_open_container(i64 %call23, i64 %add24, i64 %add25, i64 %call93)
  %si95 = load i64, ptr %si, align 4
  %add96 = add i64 %si95, 1
  store i64 %add96, ptr %si, align 4
  %si97 = load i64, ptr %si, align 4
  %lt98 = icmp slt i64 %si97, %call7
  %lt.i6499 = zext i1 %lt98 to i64
  %cond100 = trunc i64 %lt.i6499 to i1
  br i1 %cond100, label %then101, label %else102

else91:                                           ; preds = %else81
  %eq167 = icmp eq i64 %call66, 93
  %eq.i64168 = zext i1 %eq167 to i64
  %cond169 = trunc i64 %eq.i64168 to i1
  br i1 %cond169, label %then170, label %else171

merge92:                                          ; preds = %merge172, %merge103
  %ifval357 = phi i64 [ %ifval166, %merge103 ], [ %ifval356, %merge172 ]
  br label %merge82

then101:                                          ; preds = %then90
  %si104 = load i64, ptr %si, align 4
  %input105 = load i64, ptr %input, align 4
  %call106 = call i64 @__json_si_get_byte(i64 %call3, i64 %si104, i64 %input105)
  %eq107 = icmp eq i64 %call106, 93
  %eq.i64108 = zext i1 %eq107 to i64
  %cond109 = trunc i64 %eq.i64108 to i1
  br i1 %cond109, label %then110, label %else111

else102:                                          ; preds = %then90
  br label %merge103

merge103:                                         ; preds = %else102, %merge112
  %ifval166 = phi i64 [ %ifval165, %merge112 ], [ 0, %else102 ]
  br label %merge92

then110:                                          ; preds = %then101
  %si113 = load i64, ptr %si, align 4
  %sub = sub i64 %si113, 1
  %call114 = call i64 @__json_si_get_pos(i64 %call3, i64 %sub)
  %si115 = load i64, ptr %si, align 4
  %call116 = call i64 @__json_si_get_pos(i64 %call3, i64 %si115)
  %input117 = load i64, ptr %input, align 4
  %add118 = add i64 %call114, 1
  %call119 = call i64 @idx_skip_ws(i64 %input117, i64 %add118, i64 %call116)
  %lt120 = icmp slt i64 %call119, %call116
  %lt.i64121 = zext i1 %lt120 to i64
  %cond122 = trunc i64 %lt.i64121 to i1
  br i1 %cond122, label %then123, label %else124

else111:                                          ; preds = %then101
  %ne133 = icmp ne i64 %call106, 34
  %ne.i64134 = zext i1 %ne133 to i64
  %cond135 = trunc i64 %ne.i64134 to i1
  br i1 %cond135, label %then136, label %else137

merge112:                                         ; preds = %merge138, %merge125
  %ifval165 = phi i64 [ %ifval132, %merge125 ], [ %ifval164, %merge138 ]
  br label %merge103

then123:                                          ; preds = %then110
  %input126 = load i64, ptr %input, align 4
  %add127 = add i64 %call114, 1
  %call128 = call i64 @__json_parse_scalar_fast(i64 %input126, i64 %call23, i64 %add127, i64 %call116)
  %call129 = call i64 @__json_depth_load(i64 %add25)
  %sub130 = sub i64 %call129, 1
  %call131 = call i64 @__json_ctx_inc_count(i64 %add24, i64 %sub130)
  br label %merge125

else124:                                          ; preds = %then110
  br label %merge125

merge125:                                         ; preds = %else124, %then123
  %ifval132 = phi i64 [ %call131, %then123 ], [ 0, %else124 ]
  br label %merge112

then136:                                          ; preds = %else111
  %ne139 = icmp ne i64 %call106, 123
  %ne.i64140 = zext i1 %ne139 to i64
  %cond141 = trunc i64 %ne.i64140 to i1
  br i1 %cond141, label %then142, label %else143

else137:                                          ; preds = %else111
  br label %merge138

merge138:                                         ; preds = %else137, %merge144
  %ifval164 = phi i64 [ %ifval163, %merge144 ], [ 0, %else137 ]
  br label %merge112

then142:                                          ; preds = %then136
  %ne145 = icmp ne i64 %call106, 91
  %ne.i64146 = zext i1 %ne145 to i64
  %cond147 = trunc i64 %ne.i64146 to i1
  br i1 %cond147, label %then148, label %else149

else143:                                          ; preds = %then136
  br label %merge144

merge144:                                         ; preds = %else143, %merge150
  %ifval163 = phi i64 [ %ifval162, %merge150 ], [ 0, %else143 ]
  br label %merge138

then148:                                          ; preds = %then142
  %si151 = load i64, ptr %si, align 4
  %sub152 = sub i64 %si151, 1
  %call153 = call i64 @__json_si_get_pos(i64 %call3, i64 %sub152)
  %si154 = load i64, ptr %si, align 4
  %call155 = call i64 @__json_si_get_pos(i64 %call3, i64 %si154)
  %input156 = load i64, ptr %input, align 4
  %add157 = add i64 %call153, 1
  %call158 = call i64 @__json_parse_scalar_fast(i64 %input156, i64 %call23, i64 %add157, i64 %call155)
  %call159 = call i64 @__json_depth_load(i64 %add25)
  %sub160 = sub i64 %call159, 1
  %call161 = call i64 @__json_ctx_inc_count(i64 %add24, i64 %sub160)
  br label %merge150

else149:                                          ; preds = %then142
  br label %merge150

merge150:                                         ; preds = %else149, %then148
  %ifval162 = phi i64 [ %call161, %then148 ], [ 0, %else149 ]
  br label %merge144

then170:                                          ; preds = %else91
  %call173 = call i64 @IDX_T_ARRAY()
  %call174 = call i64 @__json_close_container(i64 %call23, i64 %add24, i64 %add25, i64 %call173)
  %si175 = load i64, ptr %si, align 4
  %add176 = add i64 %si175, 1
  store i64 %add176, ptr %si, align 4
  br label %merge172

else171:                                          ; preds = %else91
  %eq177 = icmp eq i64 %call66, 34
  %eq.i64178 = zext i1 %eq177 to i64
  %cond179 = trunc i64 %eq.i64178 to i1
  br i1 %cond179, label %then180, label %else181

merge172:                                         ; preds = %merge182, %then170
  %ifval356 = phi i64 [ %add176, %then170 ], [ %ifval355, %merge182 ]
  br label %merge92

then180:                                          ; preds = %else171
  %si183 = load i64, ptr %si, align 4
  %call184 = call i64 @__json_si_get_pos(i64 %call3, i64 %si183)
  %si185 = load i64, ptr %si, align 4
  %add186 = add i64 %si185, 1
  store i64 %add186, ptr %si, align 4
  %si187 = load i64, ptr %si, align 4
  %ge = icmp sge i64 %si187, %call7
  %ge.i64 = zext i1 %ge to i64
  %cond188 = trunc i64 %ge.i64 to i1
  br i1 %cond188, label %then189, label %else190

else181:                                          ; preds = %else171
  %eq224 = icmp eq i64 %call66, 58
  %eq.i64225 = zext i1 %eq224 to i64
  %cond226 = trunc i64 %eq.i64225 to i1
  br i1 %cond226, label %then227, label %else228

merge182:                                         ; preds = %merge229, %merge191
  %ifval355 = phi i64 [ %ifval223, %merge191 ], [ %ifval354, %merge229 ]
  br label %merge172

then189:                                          ; preds = %then180
  %call192 = call i64 @IDX_T_STRING()
  %call193 = call i64 @idx_make_tag(i64 %call192, i64 0)
  %add194 = add i64 %call184, 1
  %call195 = call i64 @__json_pool_push(i64 %call23, i64 %call193, i64 %add194)
  store i64 %call7, ptr %si, align 4
  br label %merge191

else190:                                          ; preds = %then180
  %si196 = load i64, ptr %si, align 4
  %call197 = call i64 @__json_si_get_pos(i64 %call3, i64 %si196)
  %add198 = add i64 %call184, 1
  %sub199 = sub i64 %call197, %call184
  %sub200 = sub i64 %sub199, 1
  %si201 = load i64, ptr %si, align 4
  %add202 = add i64 %si201, 1
  store i64 %add202, ptr %si, align 4
  %is_key_val = alloca i64, align 8
  store i64 0, ptr %is_key_val, align 4
  %si203 = load i64, ptr %si, align 4
  %lt204 = icmp slt i64 %si203, %call7
  %lt.i64205 = zext i1 %lt204 to i64
  %cond206 = trunc i64 %lt.i64205 to i1
  br i1 %cond206, label %then207, label %else208

merge191:                                         ; preds = %merge209, %then189
  %ifval223 = phi i64 [ %call7, %then189 ], [ %call222, %merge209 ]
  br label %merge182

then207:                                          ; preds = %else190
  %si210 = load i64, ptr %si, align 4
  %input211 = load i64, ptr %input, align 4
  %call212 = call i64 @__json_si_get_byte(i64 %call3, i64 %si210, i64 %input211)
  %eq213 = icmp eq i64 %call212, 58
  %eq.i64214 = zext i1 %eq213 to i64
  %cond215 = trunc i64 %eq.i64214 to i1
  br i1 %cond215, label %then216, label %else217

else208:                                          ; preds = %else190
  br label %merge209

merge209:                                         ; preds = %else208, %merge218
  %ifval220 = phi i64 [ %ifval219, %merge218 ], [ 0, %else208 ]
  %is_key_val221 = load i64, ptr %is_key_val, align 4
  %call222 = call i64 @__json_push_string(i64 %call23, i64 %add24, i64 %add25, i64 %add198, i64 %sub200, i64 %is_key_val221)
  br label %merge191

then216:                                          ; preds = %then207
  store i64 1, ptr %is_key_val, align 4
  br label %merge218

else217:                                          ; preds = %then207
  br label %merge218

merge218:                                         ; preds = %else217, %then216
  %ifval219 = phi i64 [ 1, %then216 ], [ 0, %else217 ]
  br label %merge209

then227:                                          ; preds = %else181
  %si230 = load i64, ptr %si, align 4
  %add231 = add i64 %si230, 1
  store i64 %add231, ptr %si, align 4
  %si232 = load i64, ptr %si, align 4
  %lt233 = icmp slt i64 %si232, %call7
  %lt.i64234 = zext i1 %lt233 to i64
  %cond235 = trunc i64 %lt.i64234 to i1
  br i1 %cond235, label %then236, label %else237

else228:                                          ; preds = %else181
  %eq282 = icmp eq i64 %call66, 44
  %eq.i64283 = zext i1 %eq282 to i64
  %cond284 = trunc i64 %eq.i64283 to i1
  br i1 %cond284, label %then285, label %else286

merge229:                                         ; preds = %merge287, %merge238
  %ifval354 = phi i64 [ %ifval281, %merge238 ], [ %ifval353, %merge287 ]
  br label %merge182

then236:                                          ; preds = %then227
  %si239 = load i64, ptr %si, align 4
  %input240 = load i64, ptr %input, align 4
  %call241 = call i64 @__json_si_get_byte(i64 %call3, i64 %si239, i64 %input240)
  %ne242 = icmp ne i64 %call241, 34
  %ne.i64243 = zext i1 %ne242 to i64
  %cond244 = trunc i64 %ne.i64243 to i1
  br i1 %cond244, label %then245, label %else246

else237:                                          ; preds = %then227
  br label %merge238

merge238:                                         ; preds = %else237, %merge247
  %ifval281 = phi i64 [ %ifval280, %merge247 ], [ 0, %else237 ]
  br label %merge229

then245:                                          ; preds = %then236
  %ne248 = icmp ne i64 %call241, 123
  %ne.i64249 = zext i1 %ne248 to i64
  %cond250 = trunc i64 %ne.i64249 to i1
  br i1 %cond250, label %then251, label %else252

else246:                                          ; preds = %then236
  br label %merge247

merge247:                                         ; preds = %else246, %merge253
  %ifval280 = phi i64 [ %ifval279, %merge253 ], [ 0, %else246 ]
  br label %merge238

then251:                                          ; preds = %then245
  %ne254 = icmp ne i64 %call241, 91
  %ne.i64255 = zext i1 %ne254 to i64
  %cond256 = trunc i64 %ne.i64255 to i1
  br i1 %cond256, label %then257, label %else258

else252:                                          ; preds = %then245
  br label %merge253

merge253:                                         ; preds = %else252, %merge259
  %ifval279 = phi i64 [ %ifval278, %merge259 ], [ 0, %else252 ]
  br label %merge247

then257:                                          ; preds = %then251
  %si260 = load i64, ptr %si, align 4
  %sub261 = sub i64 %si260, 1
  %call262 = call i64 @__json_si_get_pos(i64 %call3, i64 %sub261)
  %si263 = load i64, ptr %si, align 4
  %call264 = call i64 @__json_si_get_pos(i64 %call3, i64 %si263)
  %input265 = load i64, ptr %input, align 4
  %add266 = add i64 %call262, 1
  %call267 = call i64 @__json_parse_scalar_fast(i64 %input265, i64 %call23, i64 %add266, i64 %call264)
  %call268 = call i64 @__json_depth_load(i64 %add25)
  %gt269 = icmp sgt i64 %call268, 0
  %gt.i64270 = zext i1 %gt269 to i64
  %cond271 = trunc i64 %gt.i64270 to i1
  br i1 %cond271, label %then272, label %else273

else258:                                          ; preds = %then251
  br label %merge259

merge259:                                         ; preds = %else258, %merge274
  %ifval278 = phi i64 [ %ifval277, %merge274 ], [ 0, %else258 ]
  br label %merge253

then272:                                          ; preds = %then257
  %sub275 = sub i64 %call268, 1
  %call276 = call i64 @__json_ctx_inc_count(i64 %add24, i64 %sub275)
  br label %merge274

else273:                                          ; preds = %then257
  br label %merge274

merge274:                                         ; preds = %else273, %then272
  %ifval277 = phi i64 [ %call276, %then272 ], [ 0, %else273 ]
  br label %merge259

then285:                                          ; preds = %else228
  %si288 = load i64, ptr %si, align 4
  %add289 = add i64 %si288, 1
  store i64 %add289, ptr %si, align 4
  %si290 = load i64, ptr %si, align 4
  %lt291 = icmp slt i64 %si290, %call7
  %lt.i64292 = zext i1 %lt291 to i64
  %cond293 = trunc i64 %lt.i64292 to i1
  br i1 %cond293, label %then294, label %else295

else286:                                          ; preds = %else228
  %si351 = load i64, ptr %si, align 4
  %add352 = add i64 %si351, 1
  store i64 %add352, ptr %si, align 4
  br label %merge287

merge287:                                         ; preds = %else286, %merge296
  %ifval353 = phi i64 [ %ifval350, %merge296 ], [ %add352, %else286 ]
  br label %merge229

then294:                                          ; preds = %then285
  %si297 = load i64, ptr %si, align 4
  %input298 = load i64, ptr %input, align 4
  %call299 = call i64 @__json_si_get_byte(i64 %call3, i64 %si297, i64 %input298)
  %ne300 = icmp ne i64 %call299, 34
  %ne.i64301 = zext i1 %ne300 to i64
  %cond302 = trunc i64 %ne.i64301 to i1
  br i1 %cond302, label %then303, label %else304

else295:                                          ; preds = %then285
  br label %merge296

merge296:                                         ; preds = %else295, %merge305
  %ifval350 = phi i64 [ %ifval349, %merge305 ], [ 0, %else295 ]
  br label %merge287

then303:                                          ; preds = %then294
  %ne306 = icmp ne i64 %call299, 123
  %ne.i64307 = zext i1 %ne306 to i64
  %cond308 = trunc i64 %ne.i64307 to i1
  br i1 %cond308, label %then309, label %else310

else304:                                          ; preds = %then294
  br label %merge305

merge305:                                         ; preds = %else304, %merge311
  %ifval349 = phi i64 [ %ifval348, %merge311 ], [ 0, %else304 ]
  br label %merge296

then309:                                          ; preds = %then303
  %ne312 = icmp ne i64 %call299, 91
  %ne.i64313 = zext i1 %ne312 to i64
  %cond314 = trunc i64 %ne.i64313 to i1
  br i1 %cond314, label %then315, label %else316

else310:                                          ; preds = %then303
  br label %merge311

merge311:                                         ; preds = %else310, %merge317
  %ifval348 = phi i64 [ %ifval347, %merge317 ], [ 0, %else310 ]
  br label %merge305

then315:                                          ; preds = %then309
  %call318 = call i64 @__json_depth_load(i64 %add25)
  %gt319 = icmp sgt i64 %call318, 0
  %gt.i64320 = zext i1 %gt319 to i64
  %cond321 = trunc i64 %gt.i64320 to i1
  br i1 %cond321, label %then322, label %else323

else316:                                          ; preds = %then309
  br label %merge317

merge317:                                         ; preds = %else316, %merge324
  %ifval347 = phi i64 [ %ifval346, %merge324 ], [ 0, %else316 ]
  br label %merge311

then322:                                          ; preds = %then315
  %sub325 = sub i64 %call318, 1
  %call326 = call i64 @__json_ctx_get_node(i64 %add24, i64 %sub325)
  %call327 = call i64 @__json_pool_get_tag(i64 %call23, i64 %call326)
  %rem = srem i64 %call327, 256
  %call328 = call i64 @IDX_T_ARRAY()
  %eq329 = icmp eq i64 %rem, %call328
  %eq.i64330 = zext i1 %eq329 to i64
  %cond331 = trunc i64 %eq.i64330 to i1
  br i1 %cond331, label %then332, label %else333

else323:                                          ; preds = %then315
  br label %merge324

merge324:                                         ; preds = %else323, %merge334
  %ifval346 = phi i64 [ %ifval345, %merge334 ], [ 0, %else323 ]
  br label %merge317

then332:                                          ; preds = %then322
  %si335 = load i64, ptr %si, align 4
  %sub336 = sub i64 %si335, 1
  %call337 = call i64 @__json_si_get_pos(i64 %call3, i64 %sub336)
  %si338 = load i64, ptr %si, align 4
  %call339 = call i64 @__json_si_get_pos(i64 %call3, i64 %si338)
  %input340 = load i64, ptr %input, align 4
  %add341 = add i64 %call337, 1
  %call342 = call i64 @__json_parse_scalar_fast(i64 %input340, i64 %call23, i64 %add341, i64 %call339)
  %sub343 = sub i64 %call318, 1
  %call344 = call i64 @__json_ctx_inc_count(i64 %add24, i64 %sub343)
  br label %merge334

else333:                                          ; preds = %then322
  br label %merge334

merge334:                                         ; preds = %else333, %then332
  %ifval345 = phi i64 [ %call344, %then332 ], [ 0, %else333 ]
  br label %merge324
}

define internal i64 @WS_HEADER() {
entry:
  ret i64 48
}

define i64 @json_workspace_create(i64 %0) {
entry:
  %max_input_len = alloca i64, align 8
  store i64 %0, ptr %max_input_len, align 4
  %max_len = alloca i64, align 8
  %max_input_len1 = load i64, ptr %max_input_len, align 4
  store i64 %max_input_len1, ptr %max_len, align 4
  %max_len2 = load i64, ptr %max_len, align 4
  %gt = icmp sgt i64 %max_len2, 2147483647
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  store i64 2147483647, ptr %max_len, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 2147483647, %then ], [ 0, %else ]
  %max_len3 = load i64, ptr %max_len, align 4
  %add = add i64 %max_len3, 1
  %mul = mul i64 %add, 4
  %add4 = add i64 8, %mul
  %pool_cap = alloca i64, align 8
  %max_len5 = load i64, ptr %max_len, align 4
  %div = sdiv i64 %max_len5, 2
  %add6 = add i64 %div, 64
  store i64 %add6, ptr %pool_cap, align 4
  %pool_cap7 = load i64, ptr %pool_cap, align 4
  %lt = icmp slt i64 %pool_cap7, 64
  %lt.i64 = zext i1 %lt to i64
  %cond8 = trunc i64 %lt.i64 to i1
  br i1 %cond8, label %then9, label %else10

then9:                                            ; preds = %merge
  store i64 64, ptr %pool_cap, align 4
  br label %merge11

else10:                                           ; preds = %merge
  br label %merge11

merge11:                                          ; preds = %else10, %then9
  %ifval12 = phi i64 [ 64, %then9 ], [ 0, %else10 ]
  %call = call i64 @IDX_POOL_HEADER()
  %pool_cap13 = load i64, ptr %pool_cap, align 4
  %call14 = call i64 @IDX_NODE_SIZE()
  %mul15 = mul i64 %pool_cap13, %call14
  %add16 = add i64 %call, %mul15
  %call17 = call i64 @IDX_STACK_MAX()
  %mul18 = mul i64 %call17, 24
  %call19 = call i64 @WS_HEADER()
  %add20 = add i64 %call19, %add4
  %add21 = add i64 %add20, %add16
  %add22 = add i64 %add21, %mul18
  %add23 = add i64 %add22, 8
  %call24 = call i64 @__vela_page_alloc(i64 %add23)
  %call25 = call i64 @WS_HEADER()
  %add26 = add i64 %call24, %call25
  %add27 = add i64 %add26, %add4
  %add28 = add i64 %add27, %add16
  %add29 = add i64 %add28, %mul18
  %max_len30 = load i64, ptr %max_len, align 4
  %call31 = call i64 @__tui_buf_store(i64 %call24, i64 0, i64 %max_len30)
  %call32 = call i64 @__tui_buf_store(i64 %call24, i64 8, i64 %add26)
  %call33 = call i64 @__tui_buf_store(i64 %call24, i64 16, i64 %add27)
  %call34 = call i64 @__tui_buf_store(i64 %call24, i64 24, i64 %add28)
  %call35 = call i64 @__tui_buf_store(i64 %call24, i64 32, i64 %add29)
  %pool_cap36 = load i64, ptr %pool_cap, align 4
  %call37 = call i64 @__tui_buf_store(i64 %call24, i64 40, i64 %pool_cap36)
  ret i64 %call24
}

define i64 @json_pool_parse_ws(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %ws = alloca i64, align 8
  store i64 %1, ptr %ws, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %ws2 = load i64, ptr %ws, align 4
  %call3 = call i64 @__tui_buf_load(i64 %ws2, i64 0)
  %gt = icmp sgt i64 %call, %call3
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %input4 = load i64, ptr %input, align 4
  %call5 = call i64 @json_pool_parse_fast(i64 %input4)
  ret i64 %call5

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %ws6 = load i64, ptr %ws, align 4
  %call7 = call i64 @__tui_buf_load(i64 %ws6, i64 8)
  %ws8 = load i64, ptr %ws, align 4
  %call9 = call i64 @__tui_buf_load(i64 %ws8, i64 16)
  %ws10 = load i64, ptr %ws, align 4
  %call11 = call i64 @__tui_buf_load(i64 %ws10, i64 24)
  %ws12 = load i64, ptr %ws, align 4
  %call13 = call i64 @__tui_buf_load(i64 %ws12, i64 32)
  %ws14 = load i64, ptr %ws, align 4
  %call15 = call i64 @__tui_buf_load(i64 %ws14, i64 40)
  %call16 = call i64 @__tui_buf_store(i64 %call7, i64 0, i64 0)
  %input17 = load i64, ptr %input, align 4
  %call18 = call i64 @json_structural_scan_simd_into(i64 %input17, i64 %call7)
  %call19 = call i64 @__json_pool_init(i64 %call9, i64 %call15, i64 %call)
  %call20 = call i64 @__json_depth_store(i64 %call13, i64 0)
  %call21 = call i64 @json_structural_count_simd(i64 %call7)
  %eq = icmp eq i64 %call21, 0
  %eq.i64 = zext i1 %eq to i64
  %cond22 = trunc i64 %eq.i64 to i1
  br i1 %cond22, label %then23, label %else24

then23:                                           ; preds = %merge
  %input26 = load i64, ptr %input, align 4
  %call27 = call i64 @__json_parse_scalar_fast(i64 %input26, i64 %call9, i64 0, i64 %call)
  %call28 = call i64 @__json_pool_set_root(i64 %call9, i64 0)
  ret i64 %call9

else24:                                           ; preds = %merge
  br label %merge25

merge25:                                          ; preds = %else24
  %input29 = load i64, ptr %input, align 4
  %call30 = call i64 @__json_si_get_byte(i64 %call7, i64 0, i64 %input29)
  %ne = icmp ne i64 %call30, 123
  %ne.i64 = zext i1 %ne to i64
  %cond31 = trunc i64 %ne.i64 to i1
  br i1 %cond31, label %then32, label %else33

then32:                                           ; preds = %merge25
  %ne35 = icmp ne i64 %call30, 91
  %ne.i6436 = zext i1 %ne35 to i64
  %cond37 = trunc i64 %ne.i6436 to i1
  br i1 %cond37, label %then38, label %else39

else33:                                           ; preds = %merge25
  br label %merge34

merge34:                                          ; preds = %else33, %merge40
  %ifval51 = phi i64 [ %ifval, %merge40 ], [ 0, %else33 ]
  %si = alloca i64, align 8
  store i64 0, ptr %si, align 4
  br label %while.cond

then38:                                           ; preds = %then32
  %ne41 = icmp ne i64 %call30, 34
  %ne.i6442 = zext i1 %ne41 to i64
  %cond43 = trunc i64 %ne.i6442 to i1
  br i1 %cond43, label %then44, label %else45

else39:                                           ; preds = %then32
  br label %merge40

merge40:                                          ; preds = %else39, %merge46
  %ifval = phi i64 [ 0, %merge46 ], [ 0, %else39 ]
  br label %merge34

then44:                                           ; preds = %then38
  %call47 = call i64 @__json_si_get_pos(i64 %call7, i64 0)
  %input48 = load i64, ptr %input, align 4
  %call49 = call i64 @__json_parse_scalar_fast(i64 %input48, i64 %call9, i64 0, i64 %call47)
  %call50 = call i64 @__json_pool_set_root(i64 %call9, i64 0)
  ret i64 %call9

else45:                                           ; preds = %then38
  br label %merge46

merge46:                                          ; preds = %else45
  br label %merge40

while.cond:                                       ; preds = %merge62, %merge34
  %si52 = load i64, ptr %si, align 4
  %lt = icmp slt i64 %si52, %call21
  %lt.i64 = zext i1 %lt to i64
  %cond53 = trunc i64 %lt.i64 to i1
  br i1 %cond53, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %si54 = load i64, ptr %si, align 4
  %input55 = load i64, ptr %input, align 4
  %call56 = call i64 @__json_si_get_byte(i64 %call7, i64 %si54, i64 %input55)
  %eq57 = icmp eq i64 %call56, 123
  %eq.i6458 = zext i1 %eq57 to i64
  %cond59 = trunc i64 %eq.i6458 to i1
  br i1 %cond59, label %then60, label %else61

while.end:                                        ; preds = %while.cond
  %call349 = call i64 @__json_pool_set_root(i64 %call9, i64 0)
  ret i64 %call9

then60:                                           ; preds = %while.body
  %call63 = call i64 @IDX_T_OBJECT()
  %call64 = call i64 @__json_open_container(i64 %call9, i64 %call11, i64 %call13, i64 %call63)
  %si65 = load i64, ptr %si, align 4
  %add = add i64 %si65, 1
  store i64 %add, ptr %si, align 4
  br label %merge62

else61:                                           ; preds = %while.body
  %eq66 = icmp eq i64 %call56, 125
  %eq.i6467 = zext i1 %eq66 to i64
  %cond68 = trunc i64 %eq.i6467 to i1
  br i1 %cond68, label %then69, label %else70

merge62:                                          ; preds = %merge71, %then60
  %ifval348 = phi i64 [ %add, %then60 ], [ %ifval347, %merge71 ]
  br label %while.cond

then69:                                           ; preds = %else61
  %call72 = call i64 @IDX_T_OBJECT()
  %call73 = call i64 @__json_close_container(i64 %call9, i64 %call11, i64 %call13, i64 %call72)
  %si74 = load i64, ptr %si, align 4
  %add75 = add i64 %si74, 1
  store i64 %add75, ptr %si, align 4
  br label %merge71

else70:                                           ; preds = %else61
  %eq76 = icmp eq i64 %call56, 91
  %eq.i6477 = zext i1 %eq76 to i64
  %cond78 = trunc i64 %eq.i6477 to i1
  br i1 %cond78, label %then79, label %else80

merge71:                                          ; preds = %merge81, %then69
  %ifval347 = phi i64 [ %add75, %then69 ], [ %ifval346, %merge81 ]
  br label %merge62

then79:                                           ; preds = %else70
  %call82 = call i64 @IDX_T_ARRAY()
  %call83 = call i64 @__json_open_container(i64 %call9, i64 %call11, i64 %call13, i64 %call82)
  %si84 = load i64, ptr %si, align 4
  %add85 = add i64 %si84, 1
  store i64 %add85, ptr %si, align 4
  %si86 = load i64, ptr %si, align 4
  %lt87 = icmp slt i64 %si86, %call21
  %lt.i6488 = zext i1 %lt87 to i64
  %cond89 = trunc i64 %lt.i6488 to i1
  br i1 %cond89, label %then90, label %else91

else80:                                           ; preds = %else70
  %eq156 = icmp eq i64 %call56, 93
  %eq.i64157 = zext i1 %eq156 to i64
  %cond158 = trunc i64 %eq.i64157 to i1
  br i1 %cond158, label %then159, label %else160

merge81:                                          ; preds = %merge161, %merge92
  %ifval346 = phi i64 [ %ifval155, %merge92 ], [ %ifval345, %merge161 ]
  br label %merge71

then90:                                           ; preds = %then79
  %si93 = load i64, ptr %si, align 4
  %input94 = load i64, ptr %input, align 4
  %call95 = call i64 @__json_si_get_byte(i64 %call7, i64 %si93, i64 %input94)
  %eq96 = icmp eq i64 %call95, 93
  %eq.i6497 = zext i1 %eq96 to i64
  %cond98 = trunc i64 %eq.i6497 to i1
  br i1 %cond98, label %then99, label %else100

else91:                                           ; preds = %then79
  br label %merge92

merge92:                                          ; preds = %else91, %merge101
  %ifval155 = phi i64 [ %ifval154, %merge101 ], [ 0, %else91 ]
  br label %merge81

then99:                                           ; preds = %then90
  %si102 = load i64, ptr %si, align 4
  %sub = sub i64 %si102, 1
  %call103 = call i64 @__json_si_get_pos(i64 %call7, i64 %sub)
  %si104 = load i64, ptr %si, align 4
  %call105 = call i64 @__json_si_get_pos(i64 %call7, i64 %si104)
  %input106 = load i64, ptr %input, align 4
  %add107 = add i64 %call103, 1
  %call108 = call i64 @idx_skip_ws(i64 %input106, i64 %add107, i64 %call105)
  %lt109 = icmp slt i64 %call108, %call105
  %lt.i64110 = zext i1 %lt109 to i64
  %cond111 = trunc i64 %lt.i64110 to i1
  br i1 %cond111, label %then112, label %else113

else100:                                          ; preds = %then90
  %ne122 = icmp ne i64 %call95, 34
  %ne.i64123 = zext i1 %ne122 to i64
  %cond124 = trunc i64 %ne.i64123 to i1
  br i1 %cond124, label %then125, label %else126

merge101:                                         ; preds = %merge127, %merge114
  %ifval154 = phi i64 [ %ifval121, %merge114 ], [ %ifval153, %merge127 ]
  br label %merge92

then112:                                          ; preds = %then99
  %input115 = load i64, ptr %input, align 4
  %add116 = add i64 %call103, 1
  %call117 = call i64 @__json_parse_scalar_fast(i64 %input115, i64 %call9, i64 %add116, i64 %call105)
  %call118 = call i64 @__json_depth_load(i64 %call13)
  %sub119 = sub i64 %call118, 1
  %call120 = call i64 @__json_ctx_inc_count(i64 %call11, i64 %sub119)
  br label %merge114

else113:                                          ; preds = %then99
  br label %merge114

merge114:                                         ; preds = %else113, %then112
  %ifval121 = phi i64 [ %call120, %then112 ], [ 0, %else113 ]
  br label %merge101

then125:                                          ; preds = %else100
  %ne128 = icmp ne i64 %call95, 123
  %ne.i64129 = zext i1 %ne128 to i64
  %cond130 = trunc i64 %ne.i64129 to i1
  br i1 %cond130, label %then131, label %else132

else126:                                          ; preds = %else100
  br label %merge127

merge127:                                         ; preds = %else126, %merge133
  %ifval153 = phi i64 [ %ifval152, %merge133 ], [ 0, %else126 ]
  br label %merge101

then131:                                          ; preds = %then125
  %ne134 = icmp ne i64 %call95, 91
  %ne.i64135 = zext i1 %ne134 to i64
  %cond136 = trunc i64 %ne.i64135 to i1
  br i1 %cond136, label %then137, label %else138

else132:                                          ; preds = %then125
  br label %merge133

merge133:                                         ; preds = %else132, %merge139
  %ifval152 = phi i64 [ %ifval151, %merge139 ], [ 0, %else132 ]
  br label %merge127

then137:                                          ; preds = %then131
  %si140 = load i64, ptr %si, align 4
  %sub141 = sub i64 %si140, 1
  %call142 = call i64 @__json_si_get_pos(i64 %call7, i64 %sub141)
  %si143 = load i64, ptr %si, align 4
  %call144 = call i64 @__json_si_get_pos(i64 %call7, i64 %si143)
  %input145 = load i64, ptr %input, align 4
  %add146 = add i64 %call142, 1
  %call147 = call i64 @__json_parse_scalar_fast(i64 %input145, i64 %call9, i64 %add146, i64 %call144)
  %call148 = call i64 @__json_depth_load(i64 %call13)
  %sub149 = sub i64 %call148, 1
  %call150 = call i64 @__json_ctx_inc_count(i64 %call11, i64 %sub149)
  br label %merge139

else138:                                          ; preds = %then131
  br label %merge139

merge139:                                         ; preds = %else138, %then137
  %ifval151 = phi i64 [ %call150, %then137 ], [ 0, %else138 ]
  br label %merge133

then159:                                          ; preds = %else80
  %call162 = call i64 @IDX_T_ARRAY()
  %call163 = call i64 @__json_close_container(i64 %call9, i64 %call11, i64 %call13, i64 %call162)
  %si164 = load i64, ptr %si, align 4
  %add165 = add i64 %si164, 1
  store i64 %add165, ptr %si, align 4
  br label %merge161

else160:                                          ; preds = %else80
  %eq166 = icmp eq i64 %call56, 34
  %eq.i64167 = zext i1 %eq166 to i64
  %cond168 = trunc i64 %eq.i64167 to i1
  br i1 %cond168, label %then169, label %else170

merge161:                                         ; preds = %merge171, %then159
  %ifval345 = phi i64 [ %add165, %then159 ], [ %ifval344, %merge171 ]
  br label %merge81

then169:                                          ; preds = %else160
  %si172 = load i64, ptr %si, align 4
  %call173 = call i64 @__json_si_get_pos(i64 %call7, i64 %si172)
  %si174 = load i64, ptr %si, align 4
  %add175 = add i64 %si174, 1
  store i64 %add175, ptr %si, align 4
  %si176 = load i64, ptr %si, align 4
  %ge = icmp sge i64 %si176, %call21
  %ge.i64 = zext i1 %ge to i64
  %cond177 = trunc i64 %ge.i64 to i1
  br i1 %cond177, label %then178, label %else179

else170:                                          ; preds = %else160
  %eq213 = icmp eq i64 %call56, 58
  %eq.i64214 = zext i1 %eq213 to i64
  %cond215 = trunc i64 %eq.i64214 to i1
  br i1 %cond215, label %then216, label %else217

merge171:                                         ; preds = %merge218, %merge180
  %ifval344 = phi i64 [ %ifval212, %merge180 ], [ %ifval343, %merge218 ]
  br label %merge161

then178:                                          ; preds = %then169
  %call181 = call i64 @IDX_T_STRING()
  %call182 = call i64 @idx_make_tag(i64 %call181, i64 0)
  %add183 = add i64 %call173, 1
  %call184 = call i64 @__json_pool_push(i64 %call9, i64 %call182, i64 %add183)
  store i64 %call21, ptr %si, align 4
  br label %merge180

else179:                                          ; preds = %then169
  %si185 = load i64, ptr %si, align 4
  %call186 = call i64 @__json_si_get_pos(i64 %call7, i64 %si185)
  %add187 = add i64 %call173, 1
  %sub188 = sub i64 %call186, %call173
  %sub189 = sub i64 %sub188, 1
  %si190 = load i64, ptr %si, align 4
  %add191 = add i64 %si190, 1
  store i64 %add191, ptr %si, align 4
  %is_key_val = alloca i64, align 8
  store i64 0, ptr %is_key_val, align 4
  %si192 = load i64, ptr %si, align 4
  %lt193 = icmp slt i64 %si192, %call21
  %lt.i64194 = zext i1 %lt193 to i64
  %cond195 = trunc i64 %lt.i64194 to i1
  br i1 %cond195, label %then196, label %else197

merge180:                                         ; preds = %merge198, %then178
  %ifval212 = phi i64 [ %call21, %then178 ], [ %call211, %merge198 ]
  br label %merge171

then196:                                          ; preds = %else179
  %si199 = load i64, ptr %si, align 4
  %input200 = load i64, ptr %input, align 4
  %call201 = call i64 @__json_si_get_byte(i64 %call7, i64 %si199, i64 %input200)
  %eq202 = icmp eq i64 %call201, 58
  %eq.i64203 = zext i1 %eq202 to i64
  %cond204 = trunc i64 %eq.i64203 to i1
  br i1 %cond204, label %then205, label %else206

else197:                                          ; preds = %else179
  br label %merge198

merge198:                                         ; preds = %else197, %merge207
  %ifval209 = phi i64 [ %ifval208, %merge207 ], [ 0, %else197 ]
  %is_key_val210 = load i64, ptr %is_key_val, align 4
  %call211 = call i64 @__json_push_string(i64 %call9, i64 %call11, i64 %call13, i64 %add187, i64 %sub189, i64 %is_key_val210)
  br label %merge180

then205:                                          ; preds = %then196
  store i64 1, ptr %is_key_val, align 4
  br label %merge207

else206:                                          ; preds = %then196
  br label %merge207

merge207:                                         ; preds = %else206, %then205
  %ifval208 = phi i64 [ 1, %then205 ], [ 0, %else206 ]
  br label %merge198

then216:                                          ; preds = %else170
  %si219 = load i64, ptr %si, align 4
  %add220 = add i64 %si219, 1
  store i64 %add220, ptr %si, align 4
  %si221 = load i64, ptr %si, align 4
  %lt222 = icmp slt i64 %si221, %call21
  %lt.i64223 = zext i1 %lt222 to i64
  %cond224 = trunc i64 %lt.i64223 to i1
  br i1 %cond224, label %then225, label %else226

else217:                                          ; preds = %else170
  %eq271 = icmp eq i64 %call56, 44
  %eq.i64272 = zext i1 %eq271 to i64
  %cond273 = trunc i64 %eq.i64272 to i1
  br i1 %cond273, label %then274, label %else275

merge218:                                         ; preds = %merge276, %merge227
  %ifval343 = phi i64 [ %ifval270, %merge227 ], [ %ifval342, %merge276 ]
  br label %merge171

then225:                                          ; preds = %then216
  %si228 = load i64, ptr %si, align 4
  %input229 = load i64, ptr %input, align 4
  %call230 = call i64 @__json_si_get_byte(i64 %call7, i64 %si228, i64 %input229)
  %ne231 = icmp ne i64 %call230, 34
  %ne.i64232 = zext i1 %ne231 to i64
  %cond233 = trunc i64 %ne.i64232 to i1
  br i1 %cond233, label %then234, label %else235

else226:                                          ; preds = %then216
  br label %merge227

merge227:                                         ; preds = %else226, %merge236
  %ifval270 = phi i64 [ %ifval269, %merge236 ], [ 0, %else226 ]
  br label %merge218

then234:                                          ; preds = %then225
  %ne237 = icmp ne i64 %call230, 123
  %ne.i64238 = zext i1 %ne237 to i64
  %cond239 = trunc i64 %ne.i64238 to i1
  br i1 %cond239, label %then240, label %else241

else235:                                          ; preds = %then225
  br label %merge236

merge236:                                         ; preds = %else235, %merge242
  %ifval269 = phi i64 [ %ifval268, %merge242 ], [ 0, %else235 ]
  br label %merge227

then240:                                          ; preds = %then234
  %ne243 = icmp ne i64 %call230, 91
  %ne.i64244 = zext i1 %ne243 to i64
  %cond245 = trunc i64 %ne.i64244 to i1
  br i1 %cond245, label %then246, label %else247

else241:                                          ; preds = %then234
  br label %merge242

merge242:                                         ; preds = %else241, %merge248
  %ifval268 = phi i64 [ %ifval267, %merge248 ], [ 0, %else241 ]
  br label %merge236

then246:                                          ; preds = %then240
  %si249 = load i64, ptr %si, align 4
  %sub250 = sub i64 %si249, 1
  %call251 = call i64 @__json_si_get_pos(i64 %call7, i64 %sub250)
  %si252 = load i64, ptr %si, align 4
  %call253 = call i64 @__json_si_get_pos(i64 %call7, i64 %si252)
  %input254 = load i64, ptr %input, align 4
  %add255 = add i64 %call251, 1
  %call256 = call i64 @__json_parse_scalar_fast(i64 %input254, i64 %call9, i64 %add255, i64 %call253)
  %call257 = call i64 @__json_depth_load(i64 %call13)
  %gt258 = icmp sgt i64 %call257, 0
  %gt.i64259 = zext i1 %gt258 to i64
  %cond260 = trunc i64 %gt.i64259 to i1
  br i1 %cond260, label %then261, label %else262

else247:                                          ; preds = %then240
  br label %merge248

merge248:                                         ; preds = %else247, %merge263
  %ifval267 = phi i64 [ %ifval266, %merge263 ], [ 0, %else247 ]
  br label %merge242

then261:                                          ; preds = %then246
  %sub264 = sub i64 %call257, 1
  %call265 = call i64 @__json_ctx_inc_count(i64 %call11, i64 %sub264)
  br label %merge263

else262:                                          ; preds = %then246
  br label %merge263

merge263:                                         ; preds = %else262, %then261
  %ifval266 = phi i64 [ %call265, %then261 ], [ 0, %else262 ]
  br label %merge248

then274:                                          ; preds = %else217
  %si277 = load i64, ptr %si, align 4
  %add278 = add i64 %si277, 1
  store i64 %add278, ptr %si, align 4
  %si279 = load i64, ptr %si, align 4
  %lt280 = icmp slt i64 %si279, %call21
  %lt.i64281 = zext i1 %lt280 to i64
  %cond282 = trunc i64 %lt.i64281 to i1
  br i1 %cond282, label %then283, label %else284

else275:                                          ; preds = %else217
  %si340 = load i64, ptr %si, align 4
  %add341 = add i64 %si340, 1
  store i64 %add341, ptr %si, align 4
  br label %merge276

merge276:                                         ; preds = %else275, %merge285
  %ifval342 = phi i64 [ %ifval339, %merge285 ], [ %add341, %else275 ]
  br label %merge218

then283:                                          ; preds = %then274
  %si286 = load i64, ptr %si, align 4
  %input287 = load i64, ptr %input, align 4
  %call288 = call i64 @__json_si_get_byte(i64 %call7, i64 %si286, i64 %input287)
  %ne289 = icmp ne i64 %call288, 34
  %ne.i64290 = zext i1 %ne289 to i64
  %cond291 = trunc i64 %ne.i64290 to i1
  br i1 %cond291, label %then292, label %else293

else284:                                          ; preds = %then274
  br label %merge285

merge285:                                         ; preds = %else284, %merge294
  %ifval339 = phi i64 [ %ifval338, %merge294 ], [ 0, %else284 ]
  br label %merge276

then292:                                          ; preds = %then283
  %ne295 = icmp ne i64 %call288, 123
  %ne.i64296 = zext i1 %ne295 to i64
  %cond297 = trunc i64 %ne.i64296 to i1
  br i1 %cond297, label %then298, label %else299

else293:                                          ; preds = %then283
  br label %merge294

merge294:                                         ; preds = %else293, %merge300
  %ifval338 = phi i64 [ %ifval337, %merge300 ], [ 0, %else293 ]
  br label %merge285

then298:                                          ; preds = %then292
  %ne301 = icmp ne i64 %call288, 91
  %ne.i64302 = zext i1 %ne301 to i64
  %cond303 = trunc i64 %ne.i64302 to i1
  br i1 %cond303, label %then304, label %else305

else299:                                          ; preds = %then292
  br label %merge300

merge300:                                         ; preds = %else299, %merge306
  %ifval337 = phi i64 [ %ifval336, %merge306 ], [ 0, %else299 ]
  br label %merge294

then304:                                          ; preds = %then298
  %call307 = call i64 @__json_depth_load(i64 %call13)
  %gt308 = icmp sgt i64 %call307, 0
  %gt.i64309 = zext i1 %gt308 to i64
  %cond310 = trunc i64 %gt.i64309 to i1
  br i1 %cond310, label %then311, label %else312

else305:                                          ; preds = %then298
  br label %merge306

merge306:                                         ; preds = %else305, %merge313
  %ifval336 = phi i64 [ %ifval335, %merge313 ], [ 0, %else305 ]
  br label %merge300

then311:                                          ; preds = %then304
  %sub314 = sub i64 %call307, 1
  %call315 = call i64 @__json_ctx_get_node(i64 %call11, i64 %sub314)
  %call316 = call i64 @__json_pool_get_tag(i64 %call9, i64 %call315)
  %rem = srem i64 %call316, 256
  %call317 = call i64 @IDX_T_ARRAY()
  %eq318 = icmp eq i64 %rem, %call317
  %eq.i64319 = zext i1 %eq318 to i64
  %cond320 = trunc i64 %eq.i64319 to i1
  br i1 %cond320, label %then321, label %else322

else312:                                          ; preds = %then304
  br label %merge313

merge313:                                         ; preds = %else312, %merge323
  %ifval335 = phi i64 [ %ifval334, %merge323 ], [ 0, %else312 ]
  br label %merge306

then321:                                          ; preds = %then311
  %si324 = load i64, ptr %si, align 4
  %sub325 = sub i64 %si324, 1
  %call326 = call i64 @__json_si_get_pos(i64 %call7, i64 %sub325)
  %si327 = load i64, ptr %si, align 4
  %call328 = call i64 @__json_si_get_pos(i64 %call7, i64 %si327)
  %input329 = load i64, ptr %input, align 4
  %add330 = add i64 %call326, 1
  %call331 = call i64 @__json_parse_scalar_fast(i64 %input329, i64 %call9, i64 %add330, i64 %call328)
  %sub332 = sub i64 %call307, 1
  %call333 = call i64 @__json_ctx_inc_count(i64 %call11, i64 %sub332)
  br label %merge323

else322:                                          ; preds = %then311
  br label %merge323

merge323:                                         ; preds = %else322, %then321
  %ifval334 = phi i64 [ %call333, %then321 ], [ 0, %else322 ]
  br label %merge313
}
