; runtime/libc_strlen.ll — Minimal shim for __libc_strlen.
; Kept in LLVM IR to avoid duplicate declaration attribute conflicts
; with the bootstrap emitter predeclared @strlen.

; target datalayout removed — LLC infers from host target

declare i64 @strlen(ptr) nounwind

define i64 @__libc_strlen(ptr %s) {
entry:
    %r = call i64 @strlen(ptr %s)
    ret i64 %r
}