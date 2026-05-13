; simd_intrinsics.ll — SIMD runtime intrinsics for the Vela compiler.
; Provides CTZ and popcount wrappers around LLVM intrinsics.
; Linked into the stage2 binary; called from simd_arch.vl at runtime.

; --- LLVM intrinsic declarations ---
declare i64 @llvm.cttz.i64(i64, i1 immarg)
declare i64 @llvm.ctpop.i64(i64)

; --- ABI wrappers (all take/return i64 for velac2 ABI) ---

; Count trailing zeros. Returns 64 if input is 0.
define i64 @__simd_cttz(i64 %val) {
  %result = call i64 @llvm.cttz.i64(i64 %val, i1 false)
  ret i64 %result
}

; Population count (number of set bits).
define i64 @__simd_popcount(i64 %val) {
  %result = call i64 @llvm.ctpop.i64(i64 %val)
  ret i64 %result
}

; Clear lowest set bit: val & (val - 1). Used for bitmask iteration.
define i64 @__simd_clear_lowest_bit(i64 %val) {
  %minus1 = sub i64 %val, 1
  %result = and i64 %val, %minus1
  ret i64 %result
}
