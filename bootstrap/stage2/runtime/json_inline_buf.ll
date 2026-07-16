; json_inline_buf.ll — Static BSS buffer for inline JSON parsing (J2).
; Provides a zero-cost (BSS, no mmap) scratch buffer for small inputs (<= 4 KB).
; NOT thread-safe: callers must not use json_parse_inline concurrently.
; The buffer is reused across calls; a returned pool is invalidated by the
; next json_parse_inline call on the same thread.

@__vela_json_inline_buf = internal global [98304 x i8] zeroinitializer, align 16

define i64 @__vela_json_inline_buf_ptr() {
    ret i64 ptrtoint (ptr @__vela_json_inline_buf to i64)
}
