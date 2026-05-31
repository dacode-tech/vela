; math_helpers.ll — DEC-029 arithmetic intrinsics
;
; Provides __vela_saturating_mul_i64 for the *| operator.
; Uses @llvm.smul.with.overflow.i64 to detect overflow, then clamps.

declare {i64, i1} @llvm.smul.with.overflow.i64(i64, i64)

; __vela_saturating_mul_i64(a, b) -> saturated product
; If overflow: returns INT_MAX (positive result) or INT_MIN (negative result)
define i64 @__vela_saturating_mul_i64(i64 %a, i64 %b) {
entry:
  %result = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %a, i64 %b)
  %val = extractvalue {i64, i1} %result, 0
  %overflow = extractvalue {i64, i1} %result, 1
  br i1 %overflow, label %saturate, label %done

saturate:
  ; Determine sign of result: positive if signs match, negative otherwise
  %a_neg = icmp slt i64 %a, 0
  %b_neg = icmp slt i64 %b, 0
  %signs_differ = xor i1 %a_neg, %b_neg
  ; INT_MAX = 9223372036854775807, INT_MIN = -9223372036854775808
  %sat_val = select i1 %signs_differ, i64 -9223372036854775808, i64 9223372036854775807
  br label %done

done:
  %phi = phi i64 [%val, %entry], [%sat_val, %saturate]
  ret i64 %phi
}
