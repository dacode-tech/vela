; runtime/platform_linux.ll — OS memory interface for Vela runtime (Linux)
; Provides page allocation/deallocation via mmap/munmap.
;
; Stage 1: libc-linked. Uses mmap(MAP_ANONYMOUS|MAP_PRIVATE) for pages.

; target datalayout removed — LLC infers from host target

; --- libc declarations ---
declare ptr @mmap(ptr, i64, i32, i32, i32, i64)
declare i32 @munmap(ptr, i64)
declare ptr @malloc(i64)
declare void @free(ptr)
declare ptr @memset(ptr, i32, i64)
declare ptr @memcpy(ptr, ptr, i64)
declare i32 @memcmp(ptr, ptr, i64)

; --- Constants ---
; PROT_READ | PROT_WRITE = 0x01 | 0x02 = 3
; MAP_ANONYMOUS | MAP_PRIVATE = 0x20 | 0x02 = 0x22 = 34 (Linux)

; --- Page allocation ---
define ptr @__vela_page_alloc(i64 %size) {
entry:
    %ptr = call ptr @mmap(
        ptr null,
        i64 %size,
        i32 3,           ; PROT_READ | PROT_WRITE
        i32 34,          ; MAP_ANONYMOUS | MAP_PRIVATE (Linux)
        i32 -1,          ; fd = -1
        i64 0            ; offset = 0
    )
    %failed = icmp eq ptr %ptr, inttoptr (i64 -1 to ptr)
    br i1 %failed, label %fail, label %ok

fail:
    ret ptr null

ok:
    ret ptr %ptr
}

; --- Page deallocation ---
define void @__vela_page_free(ptr %ptr, i64 %size) {
entry:
    call i32 @munmap(ptr %ptr, i64 %size)
    ret void
}

; --- Small allocation fallback ---
define ptr @__vela_malloc(i64 %size) {
entry:
    %ptr = call ptr @malloc(i64 %size)
    ret ptr %ptr
}

define void @__vela_free(ptr %ptr) {
entry:
    call void @free(ptr %ptr)
    ret void
}

; --- Memory operations ---
define ptr @__vela_memset(ptr %dst, i32 %val, i64 %size) {
entry:
    %r = call ptr @memset(ptr %dst, i32 %val, i64 %size)
    ret ptr %r
}

define ptr @__vela_memcpy(ptr %dst, ptr %src, i64 %size) {
entry:
    %r = call ptr @memcpy(ptr %dst, ptr %src, i64 %size)
    ret ptr %r
}

define i32 @__vela_memcmp(ptr %a, ptr %b, i64 %size) {
entry:
    %r = call i32 @memcmp(ptr %a, ptr %b, i64 %size)
    ret i32 %r
}

; --- Page size ---
define i64 @__vela_page_size() {
entry:
    ret i64 4096
}
