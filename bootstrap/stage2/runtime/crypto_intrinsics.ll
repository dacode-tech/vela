; crypto_intrinsics.ll — Branchless bitwise intrinsics for cryptographic code.
;
; These operations map directly to single LLVM instructions or intrinsics,
; providing constant-time behavior required for side-channel resistance.
; velac2's `>>` operator is arithmetic (sign-extending); crypto algorithms
; universally need logical (zero-extending) right shift.
;
; All functions use i64 ABI (velac2 calling convention).

; --- LLVM intrinsic declarations ---
declare i64 @llvm.fshl.i64(i64, i64, i64)  ; funnel shift left (rotate)
declare i64 @llvm.fshr.i64(i64, i64, i64)  ; funnel shift right (rotate)
declare i64 @llvm.bswap.i64(i64)
declare i64 @llvm.ctlz.i64(i64, i1 immarg)

; ===========================================================================
; Logical right shift (zero-extending). Single instruction, branchless.
; Unlike velac2's >> which is arithmetic (sign-extending), this always
; fills vacated high bits with zeros — essential for all crypto bit manipulation.
;
; __vela_crypto_lshr(x, n) → x >>> n (logical)
; ===========================================================================
define i64 @__vela_crypto_lshr(i64 %x, i64 %n) {
  %result = lshr i64 %x, %n
  ret i64 %result
}

; ===========================================================================
; 32-bit rotate right. Used by SHA-256 (Σ₀, Σ₁, σ₀, σ₁), AES MixColumns.
; Operates on the low 32 bits; high 32 bits of result are zero.
;
; __vela_crypto_rotr32(val, n) → (val >>> n) | (val << (32-n)), masked to 32 bits
; ===========================================================================
define i64 @__vela_crypto_rotr32(i64 %val, i64 %n) {
  ; Mask to 32 bits
  %v32 = and i64 %val, 4294967295
  ; Compute rotation using shifts (branchless, constant-time)
  %right = lshr i64 %v32, %n
  %left_amt = sub i64 32, %n
  %left = shl i64 %v32, %left_amt
  %combined = or i64 %right, %left
  %masked = and i64 %combined, 4294967295
  ret i64 %masked
}

; ===========================================================================
; 64-bit rotate right. Used by SHA-512 and 64-bit crypto primitives.
;
; __vela_crypto_rotr64(val, n) → funnel shift right
; ===========================================================================
define i64 @__vela_crypto_rotr64(i64 %val, i64 %n) {
  %result = call i64 @llvm.fshr.i64(i64 %val, i64 %val, i64 %n)
  ret i64 %result
}

; ===========================================================================
; 64-bit rotate left. Used by xoshiro256** PRNG, SipHash.
;
; __vela_crypto_rotl64(val, n) → funnel shift left
; ===========================================================================
define i64 @__vela_crypto_rotl64(i64 %val, i64 %n) {
  %result = call i64 @llvm.fshl.i64(i64 %val, i64 %val, i64 %n)
  ret i64 %result
}

; ===========================================================================
; 64-bit byte swap (endian conversion). Single instruction on all targets.
; Converts between big-endian wire format and little-endian native.
;
; __vela_crypto_bswap64(x) → bytes reversed
; ===========================================================================
define i64 @__vela_crypto_bswap64(i64 %x) {
  %result = call i64 @llvm.bswap.i64(i64 %x)
  ret i64 %result
}

; ===========================================================================
; Count leading zeros. Returns 64 if input is 0.
; Used by bigint normalization, constant-time comparison.
;
; __vela_crypto_clz(x) → number of leading zero bits
; ===========================================================================
define i64 @__vela_crypto_clz(i64 %x) {
  %result = call i64 @llvm.ctlz.i64(i64 %x, i1 false)
  ret i64 %result
}

; ===========================================================================
; 32-bit logical right shift. For SHA-256/AES working in 32-bit lanes.
; Masks input to 32 bits, shifts logically, result is 32-bit clean.
;
; __vela_crypto_lshr32(val, n) → (val & 0xFFFFFFFF) >>> n
; ===========================================================================
define i64 @__vela_crypto_lshr32(i64 %val, i64 %n) {
  %v32 = and i64 %val, 4294967295
  %result = lshr i64 %v32, %n
  ret i64 %result
}

; ===========================================================================
; Secure memory wipe using volatile stores. Cannot be elided by optimizer.
; Zeroes `count` bytes starting at `ptr`.
;
; __vela_crypto_wipe(ptr, count) → void
; ===========================================================================
define void @__vela_crypto_wipe(i64 %ptr_raw, i64 %count) {
entry:
  %ptr = inttoptr i64 %ptr_raw to ptr
  %cmp = icmp sgt i64 %count, 0
  br i1 %cmp, label %loop, label %done

loop:
  %i = phi i64 [0, %entry], [%next, %loop]
  %addr = getelementptr i8, ptr %ptr, i64 %i
  store volatile i8 0, ptr %addr
  %next = add i64 %i, 1
  %cont = icmp slt i64 %next, %count
  br i1 %cont, label %loop, label %done

done:
  ; Compiler fence to prevent reordering past the wipe
  fence acq_rel
  ret void
}

; ===========================================================================
; Constant-time select: returns a if cond != 0, else b. Branchless.
; Critical for avoiding timing side-channels in crypto comparisons.
;
; __vela_crypto_ct_select(cond, a, b) → cond ? a : b (branchless)
; ===========================================================================
define i64 @__vela_crypto_ct_select(i64 %cond, i64 %a, i64 %b) {
  ; Convert cond to all-ones or all-zeros mask
  %nz = icmp ne i64 %cond, 0
  %mask = sext i1 %nz to i64            ; 0 or -1 (all bits set)
  %not_mask = xor i64 %mask, -1
  %va = and i64 %mask, %a
  %vb = and i64 %not_mask, %b
  %result = or i64 %va, %vb
  ret i64 %result
}

; ===========================================================================
; Constant-time byte comparison. Returns 0 if equal, non-zero otherwise.
; Timing-independent: always reads all bytes regardless of mismatch.
;
; __vela_crypto_ct_compare(ptr_a, ptr_b, len) → 0 if equal
; ===========================================================================
define i64 @__vela_crypto_ct_compare(i64 %a_raw, i64 %b_raw, i64 %len) {
entry:
  %a = inttoptr i64 %a_raw to ptr
  %b = inttoptr i64 %b_raw to ptr
  %cmp = icmp sgt i64 %len, 0
  br i1 %cmp, label %loop, label %ret_zero

loop:
  %i = phi i64 [0, %entry], [%next, %loop]
  %diff = phi i64 [0, %entry], [%new_diff, %loop]
  %pa = getelementptr i8, ptr %a, i64 %i
  %pb = getelementptr i8, ptr %b, i64 %i
  %va = load i8, ptr %pa
  %vb = load i8, ptr %pb
  %xor = xor i8 %va, %vb
  %xor64 = zext i8 %xor to i64
  %new_diff = or i64 %diff, %xor64
  %next = add i64 %i, 1
  %cont = icmp slt i64 %next, %len
  br i1 %cont, label %loop, label %ret_diff

ret_diff:
  %final_diff = phi i64 [%new_diff, %loop]
  ret i64 %final_diff

ret_zero:
  ret i64 0
}
