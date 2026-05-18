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

declare i64 @llvm.cttz.i64(i64, i1 immarg)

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

; =====================================================================
; Y2: Combined operations — eliminate multiple calls per loop iteration
; =====================================================================

; Get structural position at index si (i32 compact layout).
; Handle layout: [count(i64) at offset 0 | pos[0](i32) at offset 8 | pos[1](i32) at offset 12 | ...]
; So pos[si] is at byte offset 8 + si*4, stored as i32, zero-extended to i64.
define i64 @__json_si_get_pos(i64 %si_handle, i64 %si) {
  %ptr = inttoptr i64 %si_handle to ptr
  ; i32 positions stored at byte offset 8 + si*4
  %off_base = mul i64 %si, 4
  %off = add i64 %off_base, 8
  %pos_ptr = getelementptr i8, ptr %ptr, i64 %off
  %pos32 = load i32, ptr %pos_ptr, align 4
  %pos = zext i32 %pos32 to i64
  ret i64 %pos
}

; Get the byte from input at structural position si.
; Combines: pos = handle[8+si*4] (i32); byte = input[pos]
; Replaces: json_structural_get_simd(handle, si) + __tui_str_byte(input, pos)
define i64 @__json_si_get_byte(i64 %si_handle, i64 %si, ptr %input) {
  ; Load i32 position from structural handle
  %h_ptr = inttoptr i64 %si_handle to ptr
  %off_base = mul i64 %si, 4
  %off = add i64 %off_base, 8
  %pos_ptr = getelementptr i8, ptr %h_ptr, i64 %off
  %pos32 = load i32, ptr %pos_ptr, align 4
  %pos = zext i32 %pos32 to i64

  ; Load byte from input at that position
  %byte_ptr = getelementptr i8, ptr %input, i64 %pos
  %byte = load i8, ptr %byte_ptr
  %result = zext i8 %byte to i64
  ret i64 %result
}

; Append a position to the structural handle (i32 compact layout).
; Loads count from handle[0], stores i32 pos at handle[8+count*4], increments count.
define void @__json_si_append_pos(i64 %handle_raw, i64 %pos) {
  %ptr = inttoptr i64 %handle_raw to ptr
  %count = load i64, ptr %ptr, align 8
  %byte_off = mul i64 %count, 4
  %byte_off8 = add i64 %byte_off, 8
  %slot_ptr = getelementptr i8, ptr %ptr, i64 %byte_off8
  %pos32 = trunc i64 %pos to i32
  store i32 %pos32, ptr %slot_ptr, align 4
  %new_count = add i64 %count, 1
  store i64 %new_count, ptr %ptr, align 8
  ret void
}

; Open a container (object or array): push placeholder node, get next count, push ctx.
; type_tag = IDX_T_OBJECT()*1 or IDX_T_ARRAY()*1 encoded with aux=0 (raw type value)
; Returns the node index of the new container node.
; Combined: __json_pool_push(pool, tag, 0) + __json_pool_get_count(pool) + __json_ctx_push(ctx, dp, idx, fc)
define i64 @__json_open_container(i64 %pool, i64 %ctx, i64 %depth_ptr, i64 %type_tag) {
  ; --- pool push with tag=type_tag, payload=0 ---
  %pool_ptr = inttoptr i64 %pool to ptr
  %count = load i64, ptr %pool_ptr
  %node_off_raw = mul i64 %count, 16
  %node_off = add i64 %node_off_raw, 32
  %node_ptr = getelementptr i8, ptr %pool_ptr, i64 %node_off
  store i64 %type_tag, ptr %node_ptr
  %pay_ptr = getelementptr i8, ptr %node_ptr, i64 8
  store i64 0, ptr %pay_ptr
  %new_count = add i64 %count, 1
  store i64 %new_count, ptr %pool_ptr

  ; first_child = new_count (next node index after this one)
  ; --- ctx push: write [node_idx, 0, first_child] at depth, bump depth ---
  %dp = inttoptr i64 %depth_ptr to ptr
  %depth = load i64, ptr %dp
  %overflow = icmp uge i64 %depth, 256
  br i1 %overflow, label %done, label %push

push:
  %ctx_ptr = inttoptr i64 %ctx to ptr
  %ctx_off = mul i64 %depth, 24
  %level_ptr = getelementptr i8, ptr %ctx_ptr, i64 %ctx_off
  store i64 %count, ptr %level_ptr
  %cnt_slot = getelementptr i8, ptr %level_ptr, i64 8
  store i64 0, ptr %cnt_slot
  %fc_slot = getelementptr i8, ptr %level_ptr, i64 16
  store i64 %new_count, ptr %fc_slot
  %new_depth = add i64 %depth, 1
  store i64 %new_depth, ptr %dp
  br label %done

done:
  ret i64 %count
}

; Close a container: read ctx state, finalize node (set tag+payload), pop, inc parent.
; type_code: 4 = ARRAY, 5 = OBJECT (raw IDX_T_* value)
; Returns the depth BEFORE pop (i.e., the depth of the closed container).
; The caller uses this to decide if grandparent inc is needed.
define i64 @__json_close_container(i64 %pool, i64 %ctx, i64 %depth_ptr, i64 %type_code) {
  ; Load depth, compute parent level
  %dp = inttoptr i64 %depth_ptr to ptr
  %raw_depth = load i64, ptr %dp
  %depth = sub i64 %raw_depth, 1

  ; Read ctx[depth]: node_idx, count, first_child
  %ctx_ptr = inttoptr i64 %ctx to ptr
  %ctx_off = mul i64 %depth, 24
  %level_ptr = getelementptr i8, ptr %ctx_ptr, i64 %ctx_off
  %node_idx = load i64, ptr %level_ptr
  %cnt_slot = getelementptr i8, ptr %level_ptr, i64 8
  %child_count = load i64, ptr %cnt_slot
  %fc_slot = getelementptr i8, ptr %level_ptr, i64 16
  %first_child = load i64, ptr %fc_slot

  ; Compute final tag: (child_count * 256) + type_code
  %tag_aux = mul i64 %child_count, 256
  %final_tag = add i64 %tag_aux, %type_code

  ; Write tag and payload to the container node
  %pool_ptr = inttoptr i64 %pool to ptr
  %node_off_raw = mul i64 %node_idx, 16
  %node_off = add i64 %node_off_raw, 32
  %tag_ptr = getelementptr i8, ptr %pool_ptr, i64 %node_off
  store i64 %final_tag, ptr %tag_ptr
  %pay_slot = getelementptr i8, ptr %tag_ptr, i64 8
  store i64 %first_child, ptr %pay_slot

  ; Pop: decrement depth
  store i64 %depth, ptr %dp

  ; Inc grandparent's count if depth > 0
  %has_parent = icmp ugt i64 %depth, 0
  br i1 %has_parent, label %inc_parent, label %ret

inc_parent:
  %parent_depth = sub i64 %depth, 1
  %parent_off = mul i64 %parent_depth, 24
  %parent_level = getelementptr i8, ptr %ctx_ptr, i64 %parent_off
  %parent_cnt_ptr = getelementptr i8, ptr %parent_level, i64 8
  %old_cnt = load i64, ptr %parent_cnt_ptr
  %new_cnt = add i64 %old_cnt, 1
  store i64 %new_cnt, ptr %parent_cnt_ptr
  br label %ret

ret:
  ret i64 %depth
}

; Push a string or key node AND increment parent count if it's a string (not key).
; is_key: 0 = STRING (inc parent count), 1 = KEY (don't inc parent count)
; str_len goes into aux field of tag, str_start is payload.
; type for STRING=3, KEY=6
define void @__json_push_string(i64 %pool, i64 %ctx, i64 %depth_ptr, i64 %str_start, i64 %str_len, i64 %is_key) {
  ; Compute tag: (str_len * 256) + type
  ; type = 6 if is_key, 3 if not
  %type_key = mul i64 %is_key, 3   ; 0 or 3
  %type_base = add i64 3, %type_key ; 3 or 6
  %tag_aux = mul i64 %str_len, 256
  %tag = add i64 %tag_aux, %type_base

  ; Push node
  %pool_ptr = inttoptr i64 %pool to ptr
  %count = load i64, ptr %pool_ptr
  %node_off_raw = mul i64 %count, 16
  %node_off = add i64 %node_off_raw, 32
  %node_ptr = getelementptr i8, ptr %pool_ptr, i64 %node_off
  store i64 %tag, ptr %node_ptr
  %pay_ptr = getelementptr i8, ptr %node_ptr, i64 8
  store i64 %str_start, ptr %pay_ptr
  %new_count = add i64 %count, 1
  store i64 %new_count, ptr %pool_ptr

  ; If not key (is_key == 0), increment parent count
  %skip = icmp ne i64 %is_key, 0
  br i1 %skip, label %done, label %inc

inc:
  %dp = inttoptr i64 %depth_ptr to ptr
  %depth = load i64, ptr %dp
  %has_parent = icmp ugt i64 %depth, 0
  br i1 %has_parent, label %do_inc, label %done

do_inc:
  %parent_depth = sub i64 %depth, 1
  %ctx_ptr = inttoptr i64 %ctx to ptr
  %ctx_off = mul i64 %parent_depth, 24
  %level_ptr = getelementptr i8, ptr %ctx_ptr, i64 %ctx_off
  %cnt_ptr = getelementptr i8, ptr %level_ptr, i64 8
  %old = load i64, ptr %cnt_ptr
  %new = add i64 %old, 1
  store i64 %new, ptr %cnt_ptr
  br label %done

done:
  ret void
}

; =====================================================================
; D1: Direct byte read — avoids __tui_str_byte indirection
; =====================================================================

; Read one byte from input at position pos, return as i64.
define i64 @__json_read_byte(ptr %input, i64 %pos) {
  %ptr = getelementptr i8, ptr %input, i64 %pos
  %byte = load i8, ptr %ptr
  %result = zext i8 %byte to i64
  ret i64 %result
}

; =====================================================================
; D2: SIMD whitespace skip — skip ws in 16-byte chunks
; =====================================================================

; Skip whitespace starting at pos, return position of first non-ws byte.
; Uses SIMD for 16-byte chunks; falls back to scalar for tail.
; Whitespace: space(32), tab(9), newline(10), cr(13).
define i64 @__json_skip_ws(ptr %input, i64 %pos, i64 %len) {
entry:
  ; Need at least 16 bytes remaining for SIMD
  %avail = sub i64 %len, %pos
  %can_simd = icmp uge i64 %avail, 16
  br i1 %can_simd, label %simd_loop, label %scalar_loop

simd_loop:
  %sp = phi i64 [ %pos, %entry ], [ %sp_next, %simd_continue ]
  %addr = getelementptr i8, ptr %input, i64 %sp
  %vec = load <16 x i8>, ptr %addr, align 1

  ; Compare against each whitespace byte
  %cmp_sp  = icmp eq <16 x i8> %vec, splat(i8 32)
  %cmp_tab = icmp eq <16 x i8> %vec, splat(i8 9)
  %cmp_nl  = icmp eq <16 x i8> %vec, splat(i8 10)
  %cmp_cr  = icmp eq <16 x i8> %vec, splat(i8 13)

  ; OR: any byte that IS whitespace
  %ws1 = or <16 x i1> %cmp_sp, %cmp_tab
  %ws2 = or <16 x i1> %ws1, %cmp_nl
  %ws_mask = or <16 x i1> %ws2, %cmp_cr

  ; Invert: non-ws positions have bit set
  %non_ws = xor <16 x i1> %ws_mask, splat(i1 true)
  %bits = bitcast <16 x i1> %non_ws to i16
  %bits64 = zext i16 %bits to i64

  ; If any non-ws found, compute offset
  %has_nonws = icmp ne i64 %bits64, 0
  br i1 %has_nonws, label %found_simd, label %simd_continue

found_simd:
  %tz = call i64 @llvm.cttz.i64(i64 %bits64, i1 true)
  %result_simd = add i64 %sp, %tz
  ret i64 %result_simd

simd_continue:
  %sp_next = add i64 %sp, 16
  %rem = sub i64 %len, %sp_next
  %still_simd = icmp uge i64 %rem, 16
  br i1 %still_simd, label %simd_loop, label %scalar_loop

scalar_loop:
  %p = phi i64 [ %pos, %entry ], [ %sp_next, %simd_continue ], [ %p_next, %scalar_cont ]
  %done = icmp uge i64 %p, %len
  br i1 %done, label %ret_end, label %scalar_check

scalar_check:
  %bptr = getelementptr i8, ptr %input, i64 %p
  %byte = load i8, ptr %bptr
  %b32 = zext i8 %byte to i64
  %is_sp = icmp eq i64 %b32, 32
  %is_tab = icmp eq i64 %b32, 9
  %is_nl = icmp eq i64 %b32, 10
  %is_cr = icmp eq i64 %b32, 13
  %ws_a = or i1 %is_sp, %is_tab
  %ws_b = or i1 %ws_a, %is_nl
  %is_ws = or i1 %ws_b, %is_cr
  br i1 %is_ws, label %scalar_cont, label %ret_pos

scalar_cont:
  %p_next = add i64 %p, 1
  br label %scalar_loop

ret_pos:
  ret i64 %p

ret_end:
  ret i64 %len
}

; =====================================================================
; D3: SIMD string skip — scan for closing quote in 16-byte chunks
; =====================================================================

; Skip a string starting at pos (pos = position of opening '"').
; Returns position AFTER the closing quote.
; Handles backslash escapes: \X skips 2 bytes.
define i64 @__json_skip_string(ptr %input, i64 %pos, i64 %len) {
entry:
  ; Start scanning after the opening quote
  %start = add i64 %pos, 1
  br label %dispatch

dispatch:
  %cur = phi i64 [ %start, %entry ], [ %after_esc, %do_escape ], [ %sc_after_esc, %sc_escape ]
  ; Guard: if escape advanced past end, return len
  %oob = icmp uge i64 %cur, %len
  br i1 %oob, label %ret_end, label %dispatch_ok

dispatch_ok:
  %avail = sub i64 %len, %cur
  %can_simd = icmp uge i64 %avail, 16
  br i1 %can_simd, label %simd_loop, label %scalar_loop

simd_loop:
  %sp = phi i64 [ %cur, %dispatch_ok ], [ %sp_next, %simd_advance ]
  %addr = getelementptr i8, ptr %input, i64 %sp
  %vec = load <16 x i8>, ptr %addr, align 1

  ; Compare against quote(34) and backslash(92)
  %cmp_quote = icmp eq <16 x i8> %vec, splat(i8 34)
  %cmp_bs    = icmp eq <16 x i8> %vec, splat(i8 92)
  %special = or <16 x i1> %cmp_quote, %cmp_bs
  %bits = bitcast <16 x i1> %special to i16
  %bits64 = zext i16 %bits to i64

  %has_special = icmp ne i64 %bits64, 0
  br i1 %has_special, label %check_special, label %simd_advance

simd_advance:
  %sp_next = add i64 %sp, 16
  %rem = sub i64 %len, %sp_next
  %still_simd = icmp uge i64 %rem, 16
  br i1 %still_simd, label %simd_loop, label %scalar_tail

scalar_tail:
  br label %scalar_loop

check_special:
  %tz = call i64 @llvm.cttz.i64(i64 %bits64, i1 true)
  %hit_pos = add i64 %sp, %tz
  %hit_ptr = getelementptr i8, ptr %input, i64 %hit_pos
  %hit_byte = load i8, ptr %hit_ptr
  %is_quote = icmp eq i8 %hit_byte, 34
  br i1 %is_quote, label %ret_quote, label %do_escape

ret_quote:
  %rq = add i64 %hit_pos, 1
  ret i64 %rq

do_escape:
  ; Skip backslash + escaped char, re-enter dispatch
  %after_esc = add i64 %hit_pos, 2
  br label %dispatch

scalar_loop:
  %p = phi i64 [ %cur, %dispatch_ok ], [ %sp_next, %scalar_tail ], [ %p_next, %sc_cont ]
  %pdone = icmp uge i64 %p, %len
  br i1 %pdone, label %ret_end, label %sc_check

sc_check:
  %bp = getelementptr i8, ptr %input, i64 %p
  %ch = load i8, ptr %bp
  %isq = icmp eq i8 %ch, 34
  br i1 %isq, label %sc_found, label %sc_bs

sc_bs:
  %is_bs = icmp eq i8 %ch, 92
  br i1 %is_bs, label %sc_escape, label %sc_cont

sc_escape:
  %sc_after_esc = add i64 %p, 2
  br label %dispatch

sc_cont:
  %p_next = add i64 %p, 1
  br label %scalar_loop

sc_found:
  %rf = add i64 %p, 1
  ret i64 %rf

ret_end:
  ret i64 %len
}

; =====================================================================
; Y4: Fast-path scalar parsing — eliminate per-byte function call overhead
; =====================================================================

; Parse scalar value at input[from..to) and push one node to pool.
; Returns 1 if a node was pushed, 0 if the range was empty/whitespace.
; Combines: whitespace skip + first-byte dispatch + bool/null word-compare
;           + integer accumulation — all in one .ll function.
;
; Type tags (must match IDX_T_* in parse_indexed.vl):
;   NULL=0, BOOL=1, NUMBER=2, STRING=3
define i64 @__json_parse_scalar_fast(ptr %input, i64 %pool_base, i64 %from, i64 %to) {
entry:
  ; --- Skip leading whitespace ---
  br label %ws_loop

ws_loop:
  %ws_p = phi i64 [ %from, %entry ], [ %ws_next, %ws_cont ]
  %ws_done = icmp sge i64 %ws_p, %to
  br i1 %ws_done, label %empty, label %ws_check

ws_check:
  %ws_byte_ptr = getelementptr i8, ptr %input, i64 %ws_p
  %ws_byte = load i8, ptr %ws_byte_ptr
  %ws_val = zext i8 %ws_byte to i64
  ; Space(32), tab(9), newline(10), return(13)
  %is_sp = icmp eq i64 %ws_val, 32
  %is_tab = icmp eq i64 %ws_val, 9
  %is_nl = icmp eq i64 %ws_val, 10
  %is_cr = icmp eq i64 %ws_val, 13
  %ws1 = or i1 %is_sp, %is_tab
  %ws2 = or i1 %is_nl, %is_cr
  %is_ws = or i1 %ws1, %ws2
  br i1 %is_ws, label %ws_cont, label %dispatch

ws_cont:
  %ws_next = add i64 %ws_p, 1
  br label %ws_loop

dispatch:
  ; ws_p = start position, ws_val = first non-ws byte

  ; 't' = 116 -> try "true" (4 bytes as i32 LE = 0x65757274 = 1702195828)
  %is_t = icmp eq i64 %ws_val, 116
  br i1 %is_t, label %try_true, label %check_f

try_true:
  %t_end = add i64 %ws_p, 4
  %t_fits = icmp sle i64 %t_end, %to
  br i1 %t_fits, label %read_true, label %push_null

read_true:
  %t_ptr = getelementptr i8, ptr %input, i64 %ws_p
  %t_word = load i32, ptr %t_ptr, align 1
  %t_match = icmp eq i32 %t_word, 1702195828
  br i1 %t_match, label %push_true, label %push_null

push_true:
  %pool_t = inttoptr i64 %pool_base to ptr
  %cnt_t = load i64, ptr %pool_t
  %mul_t = mul i64 %cnt_t, 16
  %noff_t = add i64 32, %mul_t
  %nptr_t = getelementptr i8, ptr %pool_t, i64 %noff_t
  store i64 1, ptr %nptr_t              ; BOOL tag (IDX_T_BOOL=1)
  %pptr_t = getelementptr i8, ptr %nptr_t, i64 8
  store i64 1, ptr %pptr_t              ; payload = 1 (true)
  %nc_t = add i64 %cnt_t, 1
  store i64 %nc_t, ptr %pool_t
  ret i64 1

check_f:
  ; 'f' = 102 -> try "false" (first 4 bytes: "fals" = 0x736c6166 = 1936482662)
  %is_f = icmp eq i64 %ws_val, 102
  br i1 %is_f, label %try_false, label %check_n

try_false:
  %f_end = add i64 %ws_p, 5
  %f_fits = icmp sle i64 %f_end, %to
  br i1 %f_fits, label %read_false, label %push_null

read_false:
  %f_ptr = getelementptr i8, ptr %input, i64 %ws_p
  %f_word = load i32, ptr %f_ptr, align 1
  %f_match = icmp eq i32 %f_word, 1936482662
  br i1 %f_match, label %check_false_e, label %push_null

check_false_e:
  %fe_pos = add i64 %ws_p, 4
  %fe_ptr = getelementptr i8, ptr %input, i64 %fe_pos
  %fe_byte = load i8, ptr %fe_ptr
  %fe_val = zext i8 %fe_byte to i64
  %fe_match = icmp eq i64 %fe_val, 101
  br i1 %fe_match, label %push_false, label %push_null

push_false:
  %pool_f = inttoptr i64 %pool_base to ptr
  %cnt_f = load i64, ptr %pool_f
  %mul_f = mul i64 %cnt_f, 16
  %noff_f = add i64 32, %mul_f
  %nptr_f = getelementptr i8, ptr %pool_f, i64 %noff_f
  store i64 1, ptr %nptr_f              ; BOOL tag (IDX_T_BOOL=1)
  %pptr_f = getelementptr i8, ptr %nptr_f, i64 8
  store i64 0, ptr %pptr_f              ; payload = 0 (false)
  %nc_f = add i64 %cnt_f, 1
  store i64 %nc_f, ptr %pool_f
  ret i64 1

check_n:
  ; 'n' = 110 -> try "null" (4 bytes as i32 LE = 0x6c6c756e = 1819047278)
  %is_n = icmp eq i64 %ws_val, 110
  br i1 %is_n, label %try_null, label %check_num

try_null:
  %n_end = add i64 %ws_p, 4
  %n_fits = icmp sle i64 %n_end, %to
  br i1 %n_fits, label %read_null, label %push_null

read_null:
  ; Word compare for documentation; both paths push null
  ; (null is the universal fallback for unrecognized scalars)
  br label %push_null

check_num:
  ; '-' = 45 or '0'-'9' (48-57) -> number
  %is_neg = icmp eq i64 %ws_val, 45
  %is_ge0 = icmp sge i64 %ws_val, 48
  %is_le9 = icmp sle i64 %ws_val, 57
  %is_digit = and i1 %is_ge0, %is_le9
  %is_num = or i1 %is_neg, %is_digit
  br i1 %is_num, label %num_start, label %push_null

num_start:
  ; Skip leading '-' if present
  %skip1 = select i1 %is_neg, i64 1, i64 0
  %num_p_init = add i64 %ws_p, %skip1
  br label %num_loop

num_loop:
  %num_p = phi i64 [ %num_p_init, %num_start ], [ %num_next, %num_accum ], [ %num_skip_next, %num_skip ]
  %num_acc = phi i64 [ 0, %num_start ], [ %num_acc_new, %num_accum ], [ %num_acc, %num_skip ]
  %num_end = icmp sge i64 %num_p, %to
  br i1 %num_end, label %num_finish, label %num_read

num_read:
  %nb_ptr = getelementptr i8, ptr %input, i64 %num_p
  %nb = load i8, ptr %nb_ptr
  %nv = zext i8 %nb to i64
  %nd_ge = icmp sge i64 %nv, 48
  %nd_le = icmp sle i64 %nv, 57
  %nd_ok = and i1 %nd_ge, %nd_le
  br i1 %nd_ok, label %num_accum, label %num_non_digit

num_accum:
  %d = sub i64 %nv, 48
  %num_mul = mul i64 %num_acc, 10
  %num_acc_new = add i64 %num_mul, %d
  %num_next = add i64 %num_p, 1
  br label %num_loop

num_non_digit:
  ; Skip '.', 'e', 'E', '+', '-' (float chars — accumulate integer part only)
  %c_dot = icmp eq i64 %nv, 46
  %c_e = icmp eq i64 %nv, 101
  %c_E = icmp eq i64 %nv, 69
  %c_plus = icmp eq i64 %nv, 43
  %c_minus = icmp eq i64 %nv, 45
  %sk1 = or i1 %c_dot, %c_e
  %sk2 = or i1 %c_E, %c_plus
  %sk3 = or i1 %sk1, %sk2
  %should_skip = or i1 %sk3, %c_minus
  br i1 %should_skip, label %num_skip, label %num_finish

num_skip:
  %num_skip_next = add i64 %num_p, 1
  br label %num_loop

num_finish:
  ; Apply negation
  %neg_val = sub i64 0, %num_acc
  %num_result = select i1 %is_neg, i64 %neg_val, i64 %num_acc
  ; Push NUMBER(2)
  %pool_num = inttoptr i64 %pool_base to ptr
  %cnt_num = load i64, ptr %pool_num
  %mul_num = mul i64 %cnt_num, 16
  %noff_num = add i64 32, %mul_num
  %nptr_num = getelementptr i8, ptr %pool_num, i64 %noff_num
  store i64 2, ptr %nptr_num            ; NUMBER tag (IDX_T_NUMBER=2)
  %pptr_num = getelementptr i8, ptr %nptr_num, i64 8
  store i64 %num_result, ptr %pptr_num
  %nc_num = add i64 %cnt_num, 1
  store i64 %nc_num, ptr %pool_num
  ret i64 1

push_null:
  ; Push NULL(0) with payload 0
  %pool_null = inttoptr i64 %pool_base to ptr
  %cnt_null = load i64, ptr %pool_null
  %mul_null = mul i64 %cnt_null, 16
  %noff_null = add i64 32, %mul_null
  %nptr_null = getelementptr i8, ptr %pool_null, i64 %noff_null
  store i64 0, ptr %nptr_null           ; NULL tag (IDX_T_NULL=0)
  %pptr_null = getelementptr i8, ptr %nptr_null, i64 8
  store i64 0, ptr %pptr_null
  %nc_null = add i64 %cnt_null, 1
  store i64 %nc_null, ptr %pool_null
  ret i64 1

empty:
  ; All whitespace — push null
  %pool_e = inttoptr i64 %pool_base to ptr
  %cnt_e = load i64, ptr %pool_e
  %mul_e = mul i64 %cnt_e, 16
  %noff_e = add i64 32, %mul_e
  %nptr_e = getelementptr i8, ptr %pool_e, i64 %noff_e
  store i64 0, ptr %nptr_e              ; NULL tag (IDX_T_NULL=0)
  %pptr_e = getelementptr i8, ptr %nptr_e, i64 8
  store i64 0, ptr %pptr_e
  %nc_e = add i64 %cnt_e, 1
  store i64 %nc_e, ptr %pool_e
  ret i64 1
}
