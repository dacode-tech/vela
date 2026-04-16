; arm32_crt0.ll — Minimal ARM32 (ARMv7-A) bare-metal runtime for QEMU testing
;
; Provides: reset entry (_start), UART output (arm32_putchar, println),
; and Vela string helpers (len, byte_at). Targets QEMU virt machine with
; PL011 UART at 0x09000000.
;
; ABI: velac2 emits i32 values on ARM32 targets (codegen_target_ty_size).
; String headers are i32 length at ptr-4.
;
; Usage: link with arm-none-eabi-ld -T arm32_virt.ld

target triple = "armv7-none-eabi"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"

; Forward declaration — provided by compiled Vela source
declare void @main()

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
  call void @main()
  br label %halt
halt:
  call void asm sideeffect "wfi", ""()
  br label %halt
}

; ---------------------------------------------------------------
; UART output: write one byte to PL011 UART
; ---------------------------------------------------------------
define void @arm32_putchar(i32 %c) {
entry:
  %byte = trunc i32 %c to i8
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
; Vela string runtime: len(i32) → i32
; String header: i32 length at ptr-4.
; ---------------------------------------------------------------
define i32 @len(i32 %s_i32) {
entry:
  %s = inttoptr i32 %s_i32 to ptr
  %len_ptr = getelementptr i8, ptr %s, i32 -4
  %length = load i32, ptr %len_ptr
  ret i32 %length
}

; ---------------------------------------------------------------
; Vela string runtime: byte_at(i32, i32) → i32
; ---------------------------------------------------------------
define i32 @byte_at(i32 %s_i32, i32 %idx) {
entry:
  %s = inttoptr i32 %s_i32 to ptr
  %bp = getelementptr i8, ptr %s, i32 %idx
  %byte = load i8, ptr %bp
  %result = zext i8 %byte to i32
  ret i32 %result
}

; ---------------------------------------------------------------
; println — Vela's println(string) runtime call
; ---------------------------------------------------------------
define i32 @println(i32 %s_i32) {
entry:
  %s = inttoptr i32 %s_i32 to ptr
  %len_ptr = getelementptr i8, ptr %s, i32 -4
  %len32 = load i32, ptr %len_ptr
  %is_zero = icmp eq i32 %len32, 0
  br i1 %is_zero, label %newline, label %loop_start
loop_start:
  br label %loop
loop:
  %i = phi i32 [0, %loop_start], [%i_next, %loop_cont]
  %bp = getelementptr i8, ptr %s, i32 %i
  %byte = load i8, ptr %bp
  %byte32 = zext i8 %byte to i32
  call void @arm32_putchar(i32 %byte32)
  %i_next = add i32 %i, 1
  %done = icmp uge i32 %i_next, %len32
  br i1 %done, label %newline, label %loop_cont
loop_cont:
  br label %loop
newline:
  call void @arm32_putchar(i32 10)
  ret i32 0
}

define i32 @eprintln(i32 %s_i32) {
  %r = call i32 @println(i32 %s_i32)
  ret i32 0
}

; ARM EABI unwinder personality stub — required by ARM exception index tables.
; Bare-metal: no exceptions, so provide an empty stub.
define void @__aeabi_unwind_cpp_pr0() {
  ret void
}

define void @__aeabi_unwind_cpp_pr1() {
  ret void
}

define i32 @i64_to_string(i32 %val) {
  ret i32 0
}
