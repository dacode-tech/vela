; runtime/intrinsics.ll — Compiler intrinsic stubs for stage1 bootstrap
; These would normally be generated during monomorphization. Since velac0
; doesn't monomorphize, we provide concrete implementations here.
;
; In stage1 everything is i64 (8 bytes), so sizeof stubs return constants.

target datalayout = "e-m:o-i64:64-i128:128-n32:64-S128"
target triple = "arm64-apple-macosx14.0.0"

; --- External declarations ---
declare ptr @__vela_page_alloc(i64)
declare ptr @memset(ptr, i32, i64)

; --- __sizeof_T: size of a monomorphized T ---
; In stage1 bootstrap, all values are i64 = 8 bytes.
define i64 @__sizeof_T() {
    ret i64 8
}

; --- __sizeof_MapEntry: size of a map entry (key + value + hash) ---
; MapEntry { key: K, value: V, occupied: bool } → 3 * 8 = 24 bytes
define i64 @__sizeof_MapEntry() {
    ret i64 24
}

; --- __arena_alloc: allocate from the global heap ---
; In stage1 bootstrap, we use mmap via __vela_page_alloc as a simple allocator.
; A real implementation would bump-allocate from a global arena.
; For bootstrap, every allocation gets its own page (wasteful but correct).
define ptr @__arena_alloc(i64 %size, i64 %align) {
entry:
    ; Round up to at least one page (4096)
    %need = icmp ult i64 %size, 4096
    br i1 %need, label %use_page, label %use_size

use_page:
    %ptr1 = call ptr @__vela_page_alloc(i64 4096)
    ret ptr %ptr1

use_size:
    %ptr2 = call ptr @__vela_page_alloc(i64 %size)
    ret ptr %ptr2
}

; --- __hash_key: FNV-1a hash of an i64 key ---
; Since keys are i64 in stage1, we hash the 8 bytes of the value.
; FNV-1a: hash = offset_basis; for each byte: hash ^= byte; hash *= prime
define i64 @__hash_key(ptr %key_ptr) {
entry:
    ; Load the key value (i64)
    %key = load i64, ptr %key_ptr
    ; FNV-1a offset basis
    %h0 = xor i64 14695981039346656037, 0  ; offset_basis

    ; Byte 0
    %b0 = and i64 %key, 255
    %h1 = xor i64 %h0, %b0
    %h2 = mul i64 %h1, 1099511628211      ; FNV prime

    ; Byte 1
    %s1 = lshr i64 %key, 8
    %b1 = and i64 %s1, 255
    %h3 = xor i64 %h2, %b1
    %h4 = mul i64 %h3, 1099511628211

    ; Byte 2
    %s2 = lshr i64 %key, 16
    %b2 = and i64 %s2, 255
    %h5 = xor i64 %h4, %b2
    %h6 = mul i64 %h5, 1099511628211

    ; Byte 3
    %s3 = lshr i64 %key, 24
    %b3 = and i64 %s3, 255
    %h7 = xor i64 %h6, %b3
    %h8 = mul i64 %h7, 1099511628211

    ; Byte 4
    %s4 = lshr i64 %key, 32
    %b4 = and i64 %s4, 255
    %h9 = xor i64 %h8, %b4
    %h10 = mul i64 %h9, 1099511628211

    ; Byte 5
    %s5 = lshr i64 %key, 40
    %b5 = and i64 %s5, 255
    %h11 = xor i64 %h10, %b5
    %h12 = mul i64 %h11, 1099511628211

    ; Byte 6
    %s6 = lshr i64 %key, 48
    %b6 = and i64 %s6, 255
    %h13 = xor i64 %h12, %b6
    %h14 = mul i64 %h13, 1099511628211

    ; Byte 7
    %s7 = lshr i64 %key, 56
    %b7 = and i64 %s7, 255
    %h15 = xor i64 %h14, %b7
    %h16 = mul i64 %h15, 1099511628211

    ret i64 %h16
}
