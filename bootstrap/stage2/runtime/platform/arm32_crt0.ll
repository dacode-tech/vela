; arm32_crt0.ll — Minimal ARM32 (ARMv7-A) bare-metal runtime for QEMU testing
;
; Provides: reset entry (_start), UART output (arm32_putchar, println),
; and Vela string helpers (len, byte_at). Targets QEMU virt machine with
; PL011 UART at 0x09000000.
;
; NOTE: velac2 uses i64 ABI for all values. On ARM32 this means values
; are passed/returned in register pairs (r0:r1, r2:r3). The string runtime
; helpers must handle i64 parameters on a 32-bit architecture.
;
; Usage: link with arm-none-eabi-ld -T arm32_virt.ld

target triple = "armv7-none-eabi"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"

; Forward declaration — provided by compiled Vela source
declare void @__vela_user_main()

; Linker-defined symbols
@_sbss = external global i8
@_ebss = external global i8
@__stack_top = external global i8

; ---------------------------------------------------------------
; PL011 UART registers (QEMU virt machine)
; Base address: 0x09000000
;   DR   (offset 0x00) — Data Register
;   FR   (offset 0x18) — Flag Register (bit 5 = TXFF)
; ---------------------------------------------------------------

; ---------------------------------------------------------------
; Reset entry — _start (naked) sets SP, then branches to _start2.
; ---------------------------------------------------------------
define void @_start() naked section ".text.init" {
entry:
  call void asm sideeffect "ldr sp, =__stack_top\0Abl _start2", ""()
  unreachable
}

; ---------------------------------------------------------------
; _start2 — normal function (SP is valid here).
; ---------------------------------------------------------------
define void @_start2() section ".text.init" {
entry:
  %bss_start = ptrtoint ptr @_sbss to i32
  %bss_end = ptrtoint ptr @_ebss to i32
  %bss_empty = icmp uge i32 %bss_start, %bss_end
  br i1 %bss_empty, label %call_main, label %bss_loop

bss_loop:
  %bi = phi i32 [%bss_start, %entry], [%bi_next, %bss_next]
  %bptr = inttoptr i32 %bi to ptr
  store i8 0, ptr %bptr
  %bi_next = add i32 %bi, 1
  %bss_done = icmp uge i32 %bi_next, %bss_end
  br i1 %bss_done, label %call_main, label %bss_next
bss_next:
  br label %bss_loop

call_main:
  call void @__vela_user_main()
  br label %halt
halt:
  call void asm sideeffect "wfi", ""()
  br label %halt
}

; ---------------------------------------------------------------
; UART output: write one byte to PL011 UART
; velac2 passes char as i64 — on ARM32 this is a register pair.
; We only use the low 32 bits (first param register).
; ---------------------------------------------------------------
define void @arm32_putchar(i64 %c) {
entry:
  %c32 = trunc i64 %c to i32
  %byte = trunc i32 %c32 to i8
  ; UART base = 0x09000000
  %uart_base = inttoptr i32 150994944 to ptr  ; 0x09000000
  ; FR = base + 0x18
  %fr_ptr = getelementptr i8, ptr %uart_base, i32 24
  br label %wait
wait:
  %flags = load volatile i32, ptr %fr_ptr
  %txff = and i32 %flags, 32
  %full = icmp ne i32 %txff, 0
  br i1 %full, label %wait, label %send
send:
  store volatile i8 %byte, ptr %uart_base
  ret void
}

; ---------------------------------------------------------------
; Vela string runtime: len(i64) → i64
; On ARM32: i64 arg comes in r0:r1 pair. The pointer is in the
; low 32 bits (r0). Length prefix is i64 at ptr-8.
; ---------------------------------------------------------------
define i64 @len(i64 %s_i64) {
entry:
  %s32 = trunc i64 %s_i64 to i32
  %s = inttoptr i32 %s32 to ptr
  %len_ptr = getelementptr i8, ptr %s, i32 -8
  %length = load i64, ptr %len_ptr
  ret i64 %length
}

; ---------------------------------------------------------------
; Vela string runtime: byte_at(i64, i64) → i64
; ---------------------------------------------------------------
define i64 @byte_at(i64 %s_i64, i64 %idx) {
entry:
  %s32 = trunc i64 %s_i64 to i32
  %idx32 = trunc i64 %idx to i32
  %s = inttoptr i32 %s32 to ptr
  %bp = getelementptr i8, ptr %s, i32 %idx32
  %byte = load i8, ptr %bp
  %result = zext i8 %byte to i64
  ret i64 %result
}

; ---------------------------------------------------------------
; println — Vela's println(string) runtime call
; ---------------------------------------------------------------
define i64 @println(i64 %s_i64) {
entry:
  %s32 = trunc i64 %s_i64 to i32
  %s = inttoptr i32 %s32 to ptr
  %len_ptr = getelementptr i8, ptr %s, i32 -8
  %len64 = load i64, ptr %len_ptr
  %len32 = trunc i64 %len64 to i32
  %is_zero = icmp eq i32 %len32, 0
  br i1 %is_zero, label %newline, label %loop_start
loop_start:
  br label %loop
loop:
  %i = phi i32 [0, %loop_start], [%i_next, %loop_cont]
  %bp = getelementptr i8, ptr %s, i32 %i
  %byte = load i8, ptr %bp
  %byte64 = zext i8 %byte to i64
  call void @arm32_putchar(i64 %byte64)
  %i_next = add i32 %i, 1
  %done = icmp uge i32 %i_next, %len32
  br i1 %done, label %newline, label %loop_cont
loop_cont:
  br label %loop
newline:
  call void @arm32_putchar(i64 10)
  ret i64 0
}

define i64 @eprintln(i64 %s_i64) {
  %r = call i64 @println(i64 %s_i64)
  ret i64 0
}

; ARM EABI unwinder personality stub — required by ARM exception index tables.
; Bare-metal: no exceptions, so provide an empty stub.
define void @__aeabi_unwind_cpp_pr0() {
  ret void
}

define void @__aeabi_unwind_cpp_pr1() {
  ret void
}

define i64 @i64_to_string(i64 %val) {
  ret i64 0
}
