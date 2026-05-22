; runtime/dual_buffer_helpers.ll — Memory access intrinsics for DualBuffer.
; Provides byte-load and i64 load/store at ptr+offset.
; NOTE: __vela_store_byte is in fmt_helpers.ll — not duplicated here.
; NOTE: __vela_free is in platform.ll — not duplicated here.

define i64 @__vela_load_byte(i64 %base, i64 %offset) {
  %addr = add i64 %base, %offset
  %p = inttoptr i64 %addr to ptr
  %v8 = load i8, ptr %p
  %v64 = zext i8 %v8 to i64
  ret i64 %v64
}

define void @__vela_store_i64(i64 %base, i64 %offset, i64 %val) {
  %addr = add i64 %base, %offset
  %p = inttoptr i64 %addr to ptr
  store i64 %val, ptr %p, align 1
  ret void
}

define i64 @__vela_load_i64(i64 %base, i64 %offset) {
  %addr = add i64 %base, %offset
  %p = inttoptr i64 %addr to ptr
  %v = load i64, ptr %p, align 1
  ret i64 %v
}
