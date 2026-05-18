; simd_json_branchless.ll — Branchless JSON structural scanner (S6)
;
; Implements simdjson's Stage 1 techniques adapted for 16-byte chunks:
;   1. Separate classification (structural / quote / backslash masks)
;   2. Branchless escape detection via subtraction trick
;   3. Prefix XOR for in-string state tracking
;   4. Batch position extraction with single count update
;
; References:
;   - simdjson VLDB 2019 (arXiv:1902.08318), §3.1.1
;   - simdjson/src/generic/stage1/json_escape_scanner.h
;   - simdjson/src/generic/stage1/json_string_scanner.h

declare i64 @llvm.cttz.i64(i64, i1 immarg)

; --- Classification ---
; Load 16 bytes and return three separate bitmasks:
;   bits[0:15]  = structural chars ({, }, [, ], :, ,)
;   bits[16:31] = quote (")
;   bits[32:47] = backslash (\)
define i64 @__simd_json_classify(i64 %base, i64 %offset) {
  %ptr = inttoptr i64 %base to ptr
  %addr = getelementptr i8, ptr %ptr, i64 %offset
  %vec = load <16 x i8>, ptr %addr, align 1

  %cmp_lbrace    = icmp eq <16 x i8> %vec, splat(i8 123)
  %cmp_rbrace    = icmp eq <16 x i8> %vec, splat(i8 125)
  %cmp_lbracket  = icmp eq <16 x i8> %vec, splat(i8 91)
  %cmp_rbracket  = icmp eq <16 x i8> %vec, splat(i8 93)
  %cmp_colon     = icmp eq <16 x i8> %vec, splat(i8 58)
  %cmp_comma     = icmp eq <16 x i8> %vec, splat(i8 44)
  %cmp_quote     = icmp eq <16 x i8> %vec, splat(i8 34)
  %cmp_backslash = icmp eq <16 x i8> %vec, splat(i8 92)

  ; Structural = { } [ ] : , (excluding quote and backslash)
  %or1 = or <16 x i1> %cmp_lbrace, %cmp_rbrace
  %or2 = or <16 x i1> %or1, %cmp_lbracket
  %or3 = or <16 x i1> %or2, %cmp_rbracket
  %or4 = or <16 x i1> %or3, %cmp_colon
  %structural = or <16 x i1> %or4, %cmp_comma

  %struct_bits = bitcast <16 x i1> %structural to i16
  %quote_bits  = bitcast <16 x i1> %cmp_quote to i16
  %bs_bits     = bitcast <16 x i1> %cmp_backslash to i16

  ; Pack: structural[0:15] | quote[16:31] | backslash[32:47]
  %s = zext i16 %struct_bits to i64
  %q_raw = zext i16 %quote_bits to i64
  %q = shl i64 %q_raw, 16
  %b_raw = zext i16 %bs_bits to i64
  %b = shl i64 %b_raw, 32

  %sq = or i64 %s, %q
  %result = or i64 %sq, %b
  ret i64 %result
}

; --- Escape Detection (simdjson subtraction trick) ---
; Computes which positions are escaped by preceding odd-length backslash runs.
;
; Algorithm (from simdjson json_escape_scanner.h):
;   1. potential_escape = bs & ~prev_carry (if carry, byte 0's BS is not an active escape)
;   2. maybe_escaped = potential_escape << 1
;   3. Use subtraction through ODD_BITS to propagate carry through BS runs
;   4. XOR with ODD_BITS isolates odd-length run endpoints
;   5. XOR with (bs | carry) extracts escaped positions
;
; Input:
;   bs_mask:    16-bit backslash positions
;   prev_carry: bit 0 = next_is_escaped from previous chunk
; Output:
;   bits[0:15] = escaped positions
;   bit 16     = next_is_escaped carry for next chunk
define i64 @__simd_json_find_escaped(i64 %bs_raw, i64 %prev_carry) {
  %bs = and i64 %bs_raw, 65535
  %carry_bit = and i64 %prev_carry, 1

  ; potential_escape = bs & ~carry_bit
  ; If carry=1, clear bit 0 of bs (that BS is itself escaped, not an active escape)
  %not_carry = xor i64 %carry_bit, -1
  %potential_escape = and i64 %bs, %not_carry

  ; maybe_escaped = potential_escape << 1 (positions after a potential escape)
  %maybe_escaped_raw = shl i64 %potential_escape, 1
  %maybe_escaped = and i64 %maybe_escaped_raw, 65535

  ; ODD_BITS_16 = 0xAAAA = 43690
  %me_odd = or i64 %maybe_escaped, 43690

  ; Subtraction propagates carry through consecutive BS runs
  %even_series_raw = sub i64 %me_odd, %potential_escape
  %even_series = and i64 %even_series_raw, 65535

  ; XOR with ODD_BITS isolates escape/terminal positions
  %escape_and_terminal = xor i64 %even_series, 43690

  ; escaped = escape_and_terminal ^ (bs | carry_bit)
  %bs_or_carry = or i64 %bs, %carry_bit
  %escaped_raw = xor i64 %escape_and_terminal, %bs_or_carry
  %escaped = and i64 %escaped_raw, 65535

  ; Carry out: active escape at bit 15 means next chunk's byte 0 is escaped
  ; escape = escape_and_terminal & bs
  %escape = and i64 %escape_and_terminal, %bs
  %carry_out_raw = lshr i64 %escape, 15
  %carry_out = and i64 %carry_out_raw, 1

  ; Pack: escaped[0:15] | carry_out in bit 16
  %carry_shifted = shl i64 %carry_out, 16
  %result = or i64 %escaped, %carry_shifted
  ret i64 %result
}

; --- Prefix XOR (16-bit) ---
; Computes prefix XOR: result bit i = XOR of input bits 0..i
; Used with quote mask to compute in-string state:
;   in_string = prefix_xor(unescaped_quotes) ^ prev_in_string
;
; ARM64 implementation: 4-step parallel prefix (simdjson arm64/bitmask.h)
define i64 @__simd_prefix_xor_16(i64 %val) {
  %v0 = and i64 %val, 65535

  %s1 = shl i64 %v0, 1
  %v1 = xor i64 %v0, %s1
  %v1m = and i64 %v1, 65535

  %s2 = shl i64 %v1m, 2
  %v2 = xor i64 %v1m, %s2
  %v2m = and i64 %v2, 65535

  %s4 = shl i64 %v2m, 4
  %v3 = xor i64 %v2m, %s4
  %v3m = and i64 %v3, 65535

  %s8 = shl i64 %v3m, 8
  %v4 = xor i64 %v3m, %s8
  %v4m = and i64 %v4, 65535

  ret i64 %v4m
}

; --- Batch Position Extraction ---
; Extract set bit positions from 16-bit mask and write to handle buffer.
; Same handle layout as structural.vl: count at offset 0, positions at (i+1)*8.
; Uses cttz + clear-lowest-bit loop (same as simdjson bit_indexer on ARM64).
;
; Returns number of positions written.
define i64 @__simd_json_write_positions(i64 %handle_raw, i64 %base_offset, i64 %mask_raw) {
entry:
  %handle = inttoptr i64 %handle_raw to ptr
  %mask_init = and i64 %mask_raw, 65535

  ; Load current count from handle[0] (i64 at byte 0)
  %count_init = load i64, ptr %handle, align 8

  ; Early exit if mask is empty
  %empty = icmp eq i64 %mask_init, 0
  br i1 %empty, label %done, label %loop

loop:
  %mask = phi i64 [%mask_init, %entry], [%mask_next, %loop]
  %count = phi i64 [%count_init, %entry], [%count_inc, %loop]
  %written = phi i64 [0, %entry], [%written_inc, %loop]

  ; Position of lowest set bit
  %bit_pos = call i64 @llvm.cttz.i64(i64 %mask, i1 true)
  %abs_pos = add i64 %base_offset, %bit_pos

  ; Write i32 position at byte offset 8 + count*4
  %byte_off = mul i64 %count, 4
  %byte_off8 = add i64 %byte_off, 8
  %slot_ptr = getelementptr i8, ptr %handle, i64 %byte_off8
  %pos32 = trunc i64 %abs_pos to i32
  store i32 %pos32, ptr %slot_ptr, align 4

  ; Clear lowest set bit: mask & (mask - 1)
  %mask_m1 = sub i64 %mask, 1
  %mask_next = and i64 %mask, %mask_m1
  %count_inc = add i64 %count, 1
  %written_inc = add i64 %written, 1

  %more = icmp ne i64 %mask_next, 0
  br i1 %more, label %loop, label %done

done:
  %final_count = phi i64 [%count_init, %entry], [%count_inc, %loop]
  %final_written = phi i64 [0, %entry], [%written_inc, %loop]

  ; Update count in handle
  store i64 %final_count, ptr %handle, align 8
  ret i64 %final_written
}

; --- 32-bit Batch Position Extraction ---
; Same as write_positions but accepts a 32-bit mask (for 2x unrolled chunks).
; Positions 0-15 come from base_offset, positions 16-31 from base_offset+16.
define i64 @__simd_json_write_positions_32(i64 %handle_raw, i64 %base_offset, i64 %mask_raw) {
entry:
  %handle = inttoptr i64 %handle_raw to ptr
  %mask_init = and i64 %mask_raw, 4294967295  ; 0xFFFFFFFF

  %count_init = load i64, ptr %handle, align 8

  %empty = icmp eq i64 %mask_init, 0
  br i1 %empty, label %done, label %loop

loop:
  %mask = phi i64 [%mask_init, %entry], [%mask_next, %loop]
  %count = phi i64 [%count_init, %entry], [%count_inc, %loop]
  %written = phi i64 [0, %entry], [%written_inc, %loop]

  %bit_pos = call i64 @llvm.cttz.i64(i64 %mask, i1 true)
  %abs_pos = add i64 %base_offset, %bit_pos

  ; Write i32 position at byte offset 8 + count*4
  %byte_off = mul i64 %count, 4
  %byte_off8 = add i64 %byte_off, 8
  %slot_ptr = getelementptr i8, ptr %handle, i64 %byte_off8
  %pos32 = trunc i64 %abs_pos to i32
  store i32 %pos32, ptr %slot_ptr, align 4

  %mask_m1 = sub i64 %mask, 1
  %mask_next = and i64 %mask, %mask_m1
  %count_inc = add i64 %count, 1
  %written_inc = add i64 %written, 1

  %more = icmp ne i64 %mask_next, 0
  br i1 %more, label %loop, label %done

done:
  %final_count = phi i64 [%count_init, %entry], [%count_inc, %loop]
  %final_written = phi i64 [0, %entry], [%written_inc, %loop]

  store i64 %final_count, ptr %handle, align 8
  ret i64 %final_written
}
