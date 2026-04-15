; riscv64_crt0.ll — Minimal RISC-V 64-bit bare-metal runtime for QEMU testing
;
; Provides: reset entry (_start), UART output (riscv_putchar, println),
; and Vela string helpers (len, byte_at). Targets QEMU virt machine with
; 16550-compatible UART at 0x10000000.
;
; Usage: link with riscv64-unknown-elf-ld -T riscv64_virt.ld

target triple = "riscv64-unknown-elf"
target datalayout = "e-m:e-p:64:64-i64:64-i128:128-n32:64-S128"

; Forward declaration — provided by compiled Vela source
declare void @__vela_user_main()

; Linker-defined symbols
@_sbss = external global i8
@_ebss = external global i8
@__stack_top = external global i8

; ---------------------------------------------------------------
; 16550 UART registers (QEMU virt machine)
; Base address: 0x10000000
;   THR (offset 0) — Transmit Holding Register (write)
;   LSR (offset 5) — Line Status Register (read)
;     Bit 5: THRE (Transmitter Holding Register Empty)
; ---------------------------------------------------------------

; ---------------------------------------------------------------
; Reset entry — _start (naked) sets SP, then jumps to _start2.
; Must be naked because SP is undefined at entry.
; ---------------------------------------------------------------
define void @_start() naked section ".text.init" {
entry:
  ; Load __stack_top into sp, set gp, then tail-call _start2
  call void asm sideeffect "la sp, __stack_top\0A.option push\0A.option norelax\0Ala gp, __global_pointer$$\0A.option pop\0Acall _start2", ""()
  unreachable
}

; ---------------------------------------------------------------
; _start2 — normal function (SP is valid here).
; Zeroes .bss, then calls user main, then halts.
; ---------------------------------------------------------------
define void @_start2() section ".text.init" {
entry:
  ; Zero .bss section
  %bss_start = ptrtoint ptr @_sbss to i64
  %bss_end = ptrtoint ptr @_ebss to i64
  %bss_empty = icmp uge i64 %bss_start, %bss_end
  br i1 %bss_empty, label %call_main, label %bss_loop

bss_loop:
  %bi = phi i64 [%bss_start, %entry], [%bi_next, %bss_next]
  %bptr = inttoptr i64 %bi to ptr
  store i8 0, ptr %bptr
  %bi_next = add i64 %bi, 1
  %bss_done = icmp uge i64 %bi_next, %bss_end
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
; UART output: write one byte to 16550 UART
; ---------------------------------------------------------------
define void @riscv_putchar(i64 %c) {
entry:
  %byte = trunc i64 %c to i8
  ; UART base = 0x10000000
  %uart_base = inttoptr i64 268435456 to ptr  ; 0x10000000
  ; LSR = base + 5
  %lsr_ptr = getelementptr i8, ptr %uart_base, i64 5
  ; Wait for THRE (bit 5 of LSR)
  br label %wait
wait:
  %status = load volatile i8, ptr %lsr_ptr
  %thre = and i8 %status, 32
  %ready = icmp ne i8 %thre, 0
  br i1 %ready, label %send, label %wait
send:
  ; Write byte to THR (offset 0)
  store volatile i8 %byte, ptr %uart_base
  ret void
}

; ---------------------------------------------------------------
; Vela string runtime: len(i64) → i64
; velac2 passes strings as i64 (ptrtoint); we recover the ptr.
; Vela strings have an i64 length prefix at ptr - 8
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
; Returns the byte at the given index as i64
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
; velac2 passes the string as i64 (ptrtoint of Vela string ptr)
; ---------------------------------------------------------------
define i64 @println(i64 %s_i64) {
entry:
  %s = inttoptr i64 %s_i64 to ptr
  %len_ptr = getelementptr i8, ptr %s, i64 -8
  %len64 = load i64, ptr %len_ptr
  %is_zero = icmp eq i64 %len64, 0
  br i1 %is_zero, label %newline, label %loop_start
loop_start:
  br label %loop
loop:
  %i = phi i64 [0, %loop_start], [%i_next, %loop_cont]
  %bp = getelementptr i8, ptr %s, i64 %i
  %byte = load i8, ptr %bp
  %byte64 = zext i8 %byte to i64
  call void @riscv_putchar(i64 %byte64)
  %i_next = add i64 %i, 1
  %done = icmp uge i64 %i_next, %len64
  br i1 %done, label %newline, label %loop_cont
loop_cont:
  br label %loop
newline:
  call void @riscv_putchar(i64 10)
  ret i64 0
}

; Alias for eprintln (same as println on bare-metal)
define i64 @eprintln(i64 %s_i64) {
  %r = call i64 @println(i64 %s_i64)
  ret i64 0
}

; ---------------------------------------------------------------
; i64_to_string — stub (returns empty string for bare-metal)
; Full implementation requires heap allocation; bare-metal tests
; should avoid number-to-string conversion.
; ---------------------------------------------------------------
define i64 @i64_to_string(i64 %val) {
  ret i64 0
}
