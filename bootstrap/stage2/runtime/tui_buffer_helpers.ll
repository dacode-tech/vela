; tui_buffer_helpers.ll — Buffer memory helpers for TUI
;
; Provides raw memory store/load for buffer cells and char-to-string conversion.
; NOTE: __tui_char_to_str uses a static 2-byte buffer — NOT thread-safe,
; but fine for single-threaded TUI rendering (bounded by screen size).

; Store i64 value at base + offset
define void @__tui_buf_store(i64 %base, i64 %offset, i64 %val) {
    %ptr = inttoptr i64 %base to ptr
    %addr = getelementptr i8, ptr %ptr, i64 %offset
    store i64 %val, ptr %addr
    ret void
}

; Load i64 from base + offset
define i64 @__tui_buf_load(i64 %base, i64 %offset) {
    %ptr = inttoptr i64 %base to ptr
    %addr = getelementptr i8, ptr %ptr, i64 %offset
    %val = load i64, ptr %addr
    ret i64 %val
}

; Get byte at index from string
define i64 @__tui_str_byte(ptr %s, i64 %idx) {
    %addr = getelementptr i8, ptr %s, i64 %idx
    %b = load i8, ptr %addr
    %ext = zext i8 %b to i64
    ret i64 %ext
}

; Convert a single ASCII code to a 1-char null-terminated string.
; Uses a static 2-byte buffer: [char, '\0'].
@.__tui_char_buf = internal global [2 x i8] zeroinitializer

define ptr @__tui_char_to_str(i64 %ch) {
    %c = trunc i64 %ch to i8
    store i8 %c, ptr @.__tui_char_buf
    %null = getelementptr i8, ptr @.__tui_char_buf, i64 1
    store i8 0, ptr %null
    ret ptr @.__tui_char_buf
}
