; runtime/platform.ll — OS memory interface for Vela runtime
; Provides page allocation/deallocation via mmap/munmap (macOS ARM64).
;
; Stage 1: libc-linked. Uses mmap(MAP_ANONYMOUS|MAP_PRIVATE) for pages.
; Stage 2: Direct syscalls (no libc dependency on Linux).

target datalayout = "e-m:o-i64:64-i128:128-n32:64-S128"
target triple = "arm64-apple-macosx14.0.0"

; --- libc declarations ---
; void *mmap(void *addr, size_t len, int prot, int flags, int fd, off_t offset)
declare ptr @mmap(ptr, i64, i32, i32, i32, i64)
; int munmap(void *addr, size_t len)
declare i32 @munmap(ptr, i64)
; void *malloc(size_t)
declare ptr @malloc(i64)
; void free(void *)
declare void @free(ptr)
; void *memset(void *s, int c, size_t n)
declare ptr @memset(ptr, i32, i64)
; void *memcpy(void *dst, void *src, size_t n)
declare ptr @memcpy(ptr, ptr, i64)
; int memcmp(void *s1, void *s2, size_t n)
declare i32 @memcmp(ptr, ptr, i64)

; --- Constants ---
; PROT_READ | PROT_WRITE = 0x01 | 0x02 = 3
; MAP_ANONYMOUS | MAP_PRIVATE = 0x1000 | 0x02 = 0x1002 (macOS)
; On Linux: MAP_ANONYMOUS = 0x20, so flags = 0x22
; The current values are for macOS. For Linux, replace 4098 with 34.

; --- Page allocation ---
; __vela_page_alloc(size: u64) -> ptr
; Returns a pointer to `size` bytes of zeroed memory, page-aligned.
; Returns null on failure.
define ptr @__vela_page_alloc(i64 %size) {
entry:
    ; mmap(NULL, size, PROT_READ|PROT_WRITE, MAP_ANON|MAP_PRIVATE, -1, 0)
    %ptr = call ptr @mmap(
        ptr null,
        i64 %size,
        i32 3,           ; PROT_READ | PROT_WRITE
        i32 4098,        ; MAP_ANONYMOUS | MAP_PRIVATE (macOS)
        i32 -1,          ; fd = -1
        i64 0            ; offset = 0
    )

    ; Check for MAP_FAILED (ptr == -1 on mmap failure)
    %failed = icmp eq ptr %ptr, inttoptr (i64 -1 to ptr)
    br i1 %failed, label %fail, label %ok

fail:
    ret ptr null

ok:
    ret ptr %ptr
}

; --- Page deallocation ---
; __vela_page_free(ptr: *u8, size: u64) -> void
; Returns pages to the OS.
define void @__vela_page_free(ptr %ptr, i64 %size) {
entry:
    call i32 @munmap(ptr %ptr, i64 %size)
    ret void
}

; --- Small allocation fallback (for oversized single items) ---
; __vela_malloc(size: u64) -> ptr
; Thin wrapper around libc malloc. Used when an allocation doesn't fit
; neatly into the arena pattern.
define ptr @__vela_malloc(i64 %size) {
entry:
    %ptr = call ptr @malloc(i64 %size)
    ret ptr %ptr
}

; --- Free for malloc'd memory ---
; __vela_free(ptr: *u8) -> void
define void @__vela_free(ptr %ptr) {
entry:
    call void @free(ptr %ptr)
    ret void
}

; --- Memory operations ---
; __vela_memset(ptr, value, size) -> ptr
define ptr @__vela_memset(ptr %dst, i32 %val, i64 %size) {
entry:
    %r = call ptr @memset(ptr %dst, i32 %val, i64 %size)
    ret ptr %r
}

; __vela_memcpy(dst, src, size) -> ptr
define ptr @__vela_memcpy(ptr %dst, ptr %src, i64 %size) {
entry:
    %r = call ptr @memcpy(ptr %dst, ptr %src, i64 %size)
    ret ptr %r
}

; __vela_memcmp(a, b, size) -> i32
define i32 @__vela_memcmp(ptr %a, ptr %b, i64 %size) {
entry:
    %r = call i32 @memcmp(ptr %a, ptr %b, i64 %size)
    ret i32 %r
}

; --- Page size ---
; __vela_page_size() -> u64
; Returns the system page size (4096 on most systems).
; Hardcoded for stage1; stage2 can query sysconf.
define i64 @__vela_page_size() {
entry:
    ret i64 4096
}
