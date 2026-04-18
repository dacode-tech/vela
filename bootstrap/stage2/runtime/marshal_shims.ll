; runtime/marshal_shims.ll -- Low-level shims for the marshal layer
; (DEC-039 pf-3). Two unrelated concerns living in one file:
;
;   1. Production: __vela_i64_to_u64_bits — bit-preserving i64→u64
;      reinterpret used by marshal_arg_i64 to produce the correct
;      two's-complement encoding for negative integers without needing
;      a static_cast that subset 0 doesn't have.
;
;   2. Test-only: __vela_marshal_test_alloc/_free — addr-of helpers for
;      the t623 roundtrip test. Tests compiled by velac1 link against
;      stage2_lib but cannot easily obtain a raw u64 address of a buffer
;      (no `addr_of` operator in subset 0) and cannot redeclare libc
;      malloc without colliding with velac1's own injected declaration.
;      These thin wrappers expose libc malloc/free under unique names so
;      the t623 test can allocate its fake shmem region without ABI
;      conflicts.

; __vela_i64_to_u64_bits(v: i64) -> i64
; Reinterprets the bit pattern of an i64 as a u64 (returned as i64 since
; the stage2 ABI uses i64 for both). For v >= 0 this is a no-op; for v < 0
; this yields v + 2^64 (two's-complement). Subset 0 cannot express this in
; pure Vela without a multi-step add that overflows the i64 bound check.
define i64 @__vela_i64_to_u64_bits(i64 %v) {
entry:
  ret i64 %v
}

declare ptr @malloc(i64)
declare void @free(ptr)

; __vela_marshal_test_alloc(size: i64) -> i64
; Wraps libc malloc and returns the address as i64 for direct use with
; __vela_volatile_load/store.
define i64 @__vela_marshal_test_alloc(i64 %size) {
entry:
  %p = call ptr @malloc(i64 %size)
  %addr = ptrtoint ptr %p to i64
  ret i64 %addr
}

; __vela_marshal_test_free(addr: i64) -> i64
; Frees a previously-allocated buffer. Returns 0 (so velac1 callers that
; ignore the return don't trip on void/non-void mismatches).
define i64 @__vela_marshal_test_free(i64 %addr) {
entry:
  %p = inttoptr i64 %addr to ptr
  call void @free(ptr %p)
  ret i64 0
}
