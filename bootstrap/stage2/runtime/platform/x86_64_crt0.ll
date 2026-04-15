; x86_64_crt0.ll — Minimal x86-64 Linux user-mode runtime for QEMU testing
;
; Provides: entry (_start), Linux syscall I/O (println via write(2)),
; and Vela string helpers (len, byte_at). Runs under qemu-x86_64
; user-mode emulation (Linux ELF).
;
; Linux x86-64 syscall convention:
;   rax = syscall number
;   rdi = arg1, rsi = arg2, rdx = arg3
;   syscall instruction
;
; Syscall numbers: write=1, exit=60
;
; Usage: link with ld.lld --nostdlib --static -o out crt0.o test.o

target triple = "x86_64-unknown-linux-gnu"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"

; Forward declaration — provided by compiled Vela source
declare void @__vela_user_main()

; ---------------------------------------------------------------
; Entry point: _start
; In Linux user-mode, the kernel sets up the stack. We just call
; main and exit. No BSS zeroing needed (kernel does it).
; ---------------------------------------------------------------
define void @_start() section ".text.init" {
entry:
  call void @__vela_user_main()
  ; exit(0) — syscall 60
  call void @x86_64_exit(i64 0)
  unreachable
}

; ---------------------------------------------------------------
; x86_64_exit — terminate process via exit(2) syscall
; ---------------------------------------------------------------
define void @x86_64_exit(i64 %code) noreturn {
entry:
  call void asm sideeffect "movq $$60, %rax\0Asyscall", "{rdi},~{rcx},~{r11},~{memory}"(i64 %code)
  unreachable
}

; ---------------------------------------------------------------
; x86_64_write — write(fd, buf, len) via syscall
; Returns number of bytes written (or negative errno).
; ---------------------------------------------------------------
define i64 @x86_64_write(i64 %fd, ptr %buf, i64 %len) {
entry:
  %result = call i64 asm sideeffect "movq $$1, %rax\0Asyscall", "={rax},{rdi},{rsi},{rdx},~{rcx},~{r11},~{memory}"(i64 %fd, ptr %buf, i64 %len)
  ret i64 %result
}

; ---------------------------------------------------------------
; Vela string runtime: len(i64) → i64
; velac2 passes strings as i64 (ptrtoint); we recover the ptr.
; Vela strings have an i64 length prefix at ptr - 8.
; ---------------------------------------------------------------
define i64 @len(i64 %s_i64) {
entry:
  %s = inttoptr i64 %s_i64 to ptr
  %len_ptr = getelementptr i8, ptr %s, i64 -8
  %length = load i64, ptr %len_ptr
  ret i64 %length
}

; ---------------------------------------------------------------
; Vela string runtime: byte_at(i64, i64) → i64
; Returns the byte at the given index as i64.
; ---------------------------------------------------------------
define i64 @byte_at(i64 %s_i64, i64 %idx) {
entry:
  %s = inttoptr i64 %s_i64 to ptr
  %bp = getelementptr i8, ptr %s, i64 %idx
  %byte = load i8, ptr %bp
  %result = zext i8 %byte to i64
  ret i64 %result
}

; ---------------------------------------------------------------
; println — Vela's println(string) runtime call
; Uses write(1, buf, len) syscall to stdout, then writes newline.
; ---------------------------------------------------------------

; Newline constant
@.newline = private constant [1 x i8] c"\0A"

define i64 @println(i64 %s_i64) {
entry:
  %s = inttoptr i64 %s_i64 to ptr
  %len_ptr = getelementptr i8, ptr %s, i64 -8
  %len64 = load i64, ptr %len_ptr
  %is_zero = icmp eq i64 %len64, 0
  br i1 %is_zero, label %newline, label %write_str

write_str:
  ; write(1, str_ptr, len)
  %_w = call i64 @x86_64_write(i64 1, ptr %s, i64 %len64)
  br label %newline

newline:
  ; write(1, "\n", 1)
  %nl_ptr = getelementptr [1 x i8], ptr @.newline, i64 0, i64 0
  %_w2 = call i64 @x86_64_write(i64 1, ptr %nl_ptr, i64 1)
  ret i64 0
}

; Alias for eprintln (write to stderr fd=2)
define i64 @eprintln(i64 %s_i64) {
entry:
  %s = inttoptr i64 %s_i64 to ptr
  %len_ptr = getelementptr i8, ptr %s, i64 -8
  %len64 = load i64, ptr %len_ptr
  %is_zero = icmp eq i64 %len64, 0
  br i1 %is_zero, label %newline, label %write_str

write_str:
  ; write(2, str_ptr, len)
  %_w = call i64 @x86_64_write(i64 2, ptr %s, i64 %len64)
  br label %newline

newline:
  %nl_ptr = getelementptr [1 x i8], ptr @.newline, i64 0, i64 0
  %_w2 = call i64 @x86_64_write(i64 2, ptr %nl_ptr, i64 1)
  ret i64 0
}

; ---------------------------------------------------------------
; i64_to_string — stub (returns empty string)
; Full implementation requires heap allocation.
; ---------------------------------------------------------------
define i64 @i64_to_string(i64 %val) {
  ret i64 0
}
