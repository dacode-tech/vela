; json_pool_write.ll — Direct-memory pool and context operations for tier3 JSON parser.
;
; Eliminates per-node function call overhead by combining multiple memory ops
; into single functions. Pool layout: 32B header + 16B nodes.
; Header: [count(i64), capacity(i64), input_len(i64), root_idx(i64)]
; Node[i]: tag(i64) at offset 32+i*16, payload(i64) at offset 32+i*16+8
;
; Context (nesting stack) layout: 24B per level
; Level[d]: [node_idx(i64), child_count(i64), first_child(i64)]
;
; velac2 ABI: all parameters and return values are i64.

; =====================================================================
; Pool operations
; =====================================================================

; Push a node: write tag+payload at next slot, increment count, return index.
; Equivalent to: idx = pool[0]; pool[32+idx*16] = tag; pool[32+idx*16+8] = payload; pool[0] = idx+1
define i64 @__json_pool_push(i64 %pool_base, i64 %tag, i64 %payload) {
  %ptr = inttoptr i64 %pool_base to ptr

  ; Load current count
  %count = load i64, ptr %ptr
  
  ; Compute node address: base + 32 + count*16
  %offset = mul i64 %count, 16
  %node_off = add i64 %offset, 32
  %node_ptr = getelementptr i8, ptr %ptr, i64 %node_off

  ; Store tag at node+0
  store i64 %tag, ptr %node_ptr

  ; Store payload at node+8
  %pay_ptr = getelementptr i8, ptr %node_ptr, i64 8
  store i64 %payload, ptr %pay_ptr

  ; Increment count
  %new_count = add i64 %count, 1
  store i64 %new_count, ptr %ptr

  ret i64 %count
}

; Get current pool node count.
define i64 @__json_pool_get_count(i64 %pool_base) {
  %ptr = inttoptr i64 %pool_base to ptr
  %count = load i64, ptr %ptr
  ret i64 %count
}

; Set the tag of node at index idx.
define void @__json_pool_set_tag(i64 %pool_base, i64 %idx, i64 %tag) {
  %ptr = inttoptr i64 %pool_base to ptr
  %offset = mul i64 %idx, 16
  %node_off = add i64 %offset, 32
  %node_ptr = getelementptr i8, ptr %ptr, i64 %node_off
  store i64 %tag, ptr %node_ptr
  ret void
}

; Set the payload of node at index idx.
define void @__json_pool_set_payload(i64 %pool_base, i64 %idx, i64 %payload) {
  %ptr = inttoptr i64 %pool_base to ptr
  %offset = mul i64 %idx, 16
  %node_off = add i64 %offset, 32
  %pay_ptr = getelementptr i8, ptr %ptr, i64 %node_off
  %final_ptr = getelementptr i8, ptr %pay_ptr, i64 8
  store i64 %payload, ptr %final_ptr
  ret void
}

; Get the tag of node at index idx.
define i64 @__json_pool_get_tag(i64 %pool_base, i64 %idx) {
  %ptr = inttoptr i64 %pool_base to ptr
  %offset = mul i64 %idx, 16
  %node_off = add i64 %offset, 32
  %node_ptr = getelementptr i8, ptr %ptr, i64 %node_off
  %tag = load i64, ptr %node_ptr
  ret i64 %tag
}

; Get the payload of node at index idx.
define i64 @__json_pool_get_payload(i64 %pool_base, i64 %idx) {
  %ptr = inttoptr i64 %pool_base to ptr
  %offset = mul i64 %idx, 16
  %node_off = add i64 %offset, 32
  %pay_ptr = getelementptr i8, ptr %ptr, i64 %node_off
  %final_ptr = getelementptr i8, ptr %pay_ptr, i64 8
  %payload = load i64, ptr %final_ptr
  ret i64 %payload
}

; Store root_idx field (header offset 24).
define void @__json_pool_set_root(i64 %pool_base, i64 %root_idx) {
  %ptr = inttoptr i64 %pool_base to ptr
  %root_ptr = getelementptr i8, ptr %ptr, i64 24
  store i64 %root_idx, ptr %root_ptr
  ret void
}

; Initialize pool header: count=0, capacity=cap, input_len=len, root_idx=0.
define void @__json_pool_init(i64 %pool_base, i64 %capacity, i64 %input_len) {
  %ptr = inttoptr i64 %pool_base to ptr
  ; count = 0
  store i64 0, ptr %ptr
  ; capacity
  %cap_ptr = getelementptr i8, ptr %ptr, i64 8
  store i64 %capacity, ptr %cap_ptr
  ; input_len
  %len_ptr = getelementptr i8, ptr %ptr, i64 16
  store i64 %input_len, ptr %len_ptr
  ; root_idx = 0
  %root_ptr = getelementptr i8, ptr %ptr, i64 24
  store i64 0, ptr %root_ptr
  ret void
}

; =====================================================================
; Context (nesting stack) operations
; Layout per level: 24 bytes = [node_idx(8), child_count(8), first_child(8)]
; =====================================================================

; Push context: write node_idx, child_count=0, first_child; increment depth.
; Returns nothing (void). Depth bounds check: if depth >= 256, no-op.
define void @__json_ctx_push(i64 %ctx_base, i64 %depth_ptr_base, i64 %node_idx, i64 %first_child) {
  ; Load current depth
  %dp = inttoptr i64 %depth_ptr_base to ptr
  %depth = load i64, ptr %dp

  ; Bounds check
  %overflow = icmp uge i64 %depth, 256
  br i1 %overflow, label %done, label %push

push:
  %ctx = inttoptr i64 %ctx_base to ptr
  %off = mul i64 %depth, 24
  %level_ptr = getelementptr i8, ptr %ctx, i64 %off

  ; Store node_idx at level+0
  store i64 %node_idx, ptr %level_ptr

  ; Store child_count=0 at level+8
  %cnt_ptr = getelementptr i8, ptr %level_ptr, i64 8
  store i64 0, ptr %cnt_ptr

  ; Store first_child at level+16
  %fc_ptr = getelementptr i8, ptr %level_ptr, i64 16
  store i64 %first_child, ptr %fc_ptr

  ; Increment depth
  %new_depth = add i64 %depth, 1
  store i64 %new_depth, ptr %dp
  br label %done

done:
  ret void
}

; Pop context: decrement depth (clamped at 0).
define void @__json_ctx_pop(i64 %depth_ptr_base) {
  %dp = inttoptr i64 %depth_ptr_base to ptr
  %depth = load i64, ptr %dp
  %zero = icmp eq i64 %depth, 0
  br i1 %zero, label %done, label %pop

pop:
  %new_depth = sub i64 %depth, 1
  store i64 %new_depth, ptr %dp
  br label %done

done:
  ret void
}

; Get node_idx at given depth.
define i64 @__json_ctx_get_node(i64 %ctx_base, i64 %depth) {
  %ctx = inttoptr i64 %ctx_base to ptr
  %off = mul i64 %depth, 24
  %level_ptr = getelementptr i8, ptr %ctx, i64 %off
  %val = load i64, ptr %level_ptr
  ret i64 %val
}

; Get child_count at given depth.
define i64 @__json_ctx_get_count(i64 %ctx_base, i64 %depth) {
  %ctx = inttoptr i64 %ctx_base to ptr
  %off = mul i64 %depth, 24
  %level_ptr = getelementptr i8, ptr %ctx, i64 %off
  %cnt_ptr = getelementptr i8, ptr %level_ptr, i64 8
  %val = load i64, ptr %cnt_ptr
  ret i64 %val
}

; Get first_child at given depth.
define i64 @__json_ctx_get_first_child(i64 %ctx_base, i64 %depth) {
  %ctx = inttoptr i64 %ctx_base to ptr
  %off = mul i64 %depth, 24
  %level_ptr = getelementptr i8, ptr %ctx, i64 %off
  %fc_ptr = getelementptr i8, ptr %level_ptr, i64 16
  %val = load i64, ptr %fc_ptr
  ret i64 %val
}

; Increment child_count at given depth.
define void @__json_ctx_inc_count(i64 %ctx_base, i64 %depth) {
  %ctx = inttoptr i64 %ctx_base to ptr
  %off = mul i64 %depth, 24
  %level_ptr = getelementptr i8, ptr %ctx, i64 %off
  %cnt_ptr = getelementptr i8, ptr %level_ptr, i64 8
  %old = load i64, ptr %cnt_ptr
  %new = add i64 %old, 1
  store i64 %new, ptr %cnt_ptr
  ret void
}

; Load depth value.
define i64 @__json_depth_load(i64 %depth_ptr_base) {
  %dp = inttoptr i64 %depth_ptr_base to ptr
  %val = load i64, ptr %dp
  ret i64 %val
}

; Store depth value.
define void @__json_depth_store(i64 %depth_ptr_base, i64 %val) {
  %dp = inttoptr i64 %depth_ptr_base to ptr
  store i64 %val, ptr %dp
  ret void
}
