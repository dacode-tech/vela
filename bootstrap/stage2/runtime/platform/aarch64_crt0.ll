; aarch64_crt0.ll — Minimal AArch64 bare-metal runtime for QEMU testing
;
; Provides: reset entry (_start), UART output (aarch64_putchar, println),
; and Vela string helpers (len, byte_at). Targets QEMU virt machine with
; PL011 UART at 0x09000000.
;
; Usage: link with aarch64-elf-ld -T aarch64_virt.ld

target triple = "aarch64-none-elf"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"

; Forward declaration — provided by compiled Vela source
declare void @__vela_user_main()

; Linker-defined symbols
@_sbss = external global i8
@_ebss = external global i8
@__stack_top = external global i8

; ---------------------------------------------------------------
; PL011 UART registers (QEMU virt machine)
; Base address: 0x09000000
;   DR   (offset 0x00) — Data Register (read/write)
;   FR   (offset 0x18) — Flag Register (read)
;     Bit 5: TXFF (Transmit FIFO Full)
; ---------------------------------------------------------------

; ---------------------------------------------------------------
; Reset entry — _start (naked) sets SP, then branches to _start2.
; Must be naked because SP is undefined at EL1 entry.
; ---------------------------------------------------------------
define void @_start() naked section ".text.init" {
entry:
  call void asm sideeffect "ldr x0, =__stack_top\0Amov sp, x0\0Abl _start2", ""()
  unreachable
}

; ---------------------------------------------------------------
; _start2 — normal function (SP is valid here).
; Zeroes .bss, then calls user main, then halts.
; ---------------------------------------------------------------
define void @_start2() section ".text.init" {
entry:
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
; UART output: write one byte to PL011 UART
; ---------------------------------------------------------------
define void @aarch64_putchar(i64 %c) {
entry:
  %byte = trunc i64 %c to i8
  ; UART base = 0x09000000
  %uart_base = inttoptr i64 150994944 to ptr  ; 0x09000000
  ; FR = base + 0x18
  %fr_ptr = getelementptr i8, ptr %uart_base, i64 24
  br label %wait
wait:
  ; Wait until TXFF (bit 5 of FR) is clear
  %flags = load volatile i32, ptr %fr_ptr
  %txff = and i32 %flags, 32
  %full = icmp ne i32 %txff, 0
  br i1 %full, label %wait, label %send
send:
  ; Write byte to DR (offset 0)
  store volatile i8 %byte, ptr %uart_base
  ret void
}

; ---------------------------------------------------------------
; Vela string runtime: len(i64) → i64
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
  call void @aarch64_putchar(i64 %byte64)
  %i_next = add i64 %i, 1
  %done = icmp uge i64 %i_next, %len64
  br i1 %done, label %newline, label %loop_cont
loop_cont:
  br label %loop
newline:
  call void @aarch64_putchar(i64 10)
  ret i64 0
}

define i64 @eprintln(i64 %s_i64) {
  %r = call i64 @println(i64 %s_i64)
  ret i64 0
}

define i64 @i64_to_string(i64 %val) {
  ret i64 0
}
