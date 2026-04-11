; avr_crt0.ll — Minimal AVR bare-metal runtime for QEMU testing
;
; Provides: reset entry (__init), UART output (avr_putchar, println),
; and Vela string helpers (len, byte_at). Targets ATmega2560 USART0
; (UDR0=0xC6, UCSR0A=0xC0, UCSR0B=0xC1).
;
; Usage: link with avr-ld -m avr6 -T avr_atmega2560.ld

target triple = "avr-atmel-none"
target datalayout = "e-P1-p:16:8-i8:8-i16:8-i32:8-i64:8-f32:8-f64:8-n8:16-a:8"

; Forward declaration — provided by compiled Vela source
declare void @__vela_user_main() addrspace(1)

; Linker-defined symbols for .data initialization and stack
@_data_load = external addrspace(1) constant i8
@_sdata = external global i8
@_edata = external global i8
@_sbss = external global i8
@_ebss = external global i8
@__stack = external global i8

; ---------------------------------------------------------------
; Reset entry — placed in .init0 to be at address 0x0
; Sets up stack pointer, UART, copies .data from flash to SRAM,
; zeroes .bss, then calls user main.
; ---------------------------------------------------------------
define void @__init() addrspace(1) section ".init0" {
entry:
  ; Initialize stack pointer (SPL=0x3D, SPH=0x3E) to __stack
  %sp = ptrtoint ptr @__stack to i16
  %sp_lo = trunc i16 %sp to i8
  %sp_hi16 = lshr i16 %sp, 8
  %sp_hi = trunc i16 %sp_hi16 to i8
  store volatile i8 %sp_lo, ptr inttoptr (i16 61 to ptr)
  store volatile i8 %sp_hi, ptr inttoptr (i16 62 to ptr)

  ; Set baud rate 9600 @ 16MHz (UBRR = 103)
  store volatile i8 103, ptr inttoptr (i16 196 to ptr)
  store volatile i8 0, ptr inttoptr (i16 197 to ptr)
  ; Enable transmitter: UCSR0B |= (1 << TXEN0)
  store volatile i8 8, ptr inttoptr (i16 193 to ptr)

  ; Copy .data from flash (LMA) to SRAM (VMA)
  %flash_start = ptrtoint ptr addrspace(1) @_data_load to i16
  %ram_start = ptrtoint ptr @_sdata to i16
  %ram_end = ptrtoint ptr @_edata to i16
  %data_empty = icmp uge i16 %ram_start, %ram_end
  br i1 %data_empty, label %bss_init, label %copy_loop

copy_loop:
  %fi = phi i16 [%flash_start, %entry], [%fi_next, %copy_next]
  %ri = phi i16 [%ram_start, %entry], [%ri_next, %copy_next]
  %fptr = inttoptr i16 %fi to ptr addrspace(1)
  %byte = load i8, ptr addrspace(1) %fptr
  %rptr = inttoptr i16 %ri to ptr
  store i8 %byte, ptr %rptr
  %fi_next = add i16 %fi, 1
  %ri_next = add i16 %ri, 1
  %copy_done = icmp uge i16 %ri_next, %ram_end
  br i1 %copy_done, label %bss_init, label %copy_next
copy_next:
  br label %copy_loop

  ; Zero .bss section
bss_init:
  %bss_start = ptrtoint ptr @_sbss to i16
  %bss_end = ptrtoint ptr @_ebss to i16
  %bss_empty = icmp uge i16 %bss_start, %bss_end
  br i1 %bss_empty, label %call_main, label %bss_loop
bss_loop:
  %bi = phi i16 [%bss_start, %bss_init], [%bi_next, %bss_next]
  %bptr = inttoptr i16 %bi to ptr
  store i8 0, ptr %bptr
  %bi_next = add i16 %bi, 1
  %bss_done = icmp uge i16 %bi_next, %bss_end
  br i1 %bss_done, label %call_main, label %bss_next
bss_next:
  br label %bss_loop

call_main:
  ; Run user program
  call addrspace(1) void @__vela_user_main()
  ; Halt after return
  br label %halt
halt:
  br label %halt
}

; ---------------------------------------------------------------
; UART output: write one byte to USART0
; ---------------------------------------------------------------
define void @avr_putchar(i64 %c) addrspace(1) {
entry:
  %byte = trunc i64 %c to i8
  ; Wait for UDRE0 (bit 5 of UCSR0A at 0xC0)
  br label %wait
wait:
  %status = load volatile i8, ptr inttoptr (i16 192 to ptr)
  %udre = and i8 %status, 32
  %ready = icmp ne i8 %udre, 0
  br i1 %ready, label %send, label %wait
send:
  store volatile i8 %byte, ptr inttoptr (i16 198 to ptr)
  ret void
}

; ---------------------------------------------------------------
; Vela string runtime: len(i64) → i64
; velac2 passes strings as i64 (ptrtoint); we recover the ptr.
; Vela strings have an i64 length prefix at ptr - 8
; ---------------------------------------------------------------
define i64 @len(i64 %s_i64) addrspace(1) {
entry:
  %s = inttoptr i64 %s_i64 to ptr
  %len_ptr = getelementptr i8, ptr %s, i16 -8
  %length = load i64, ptr %len_ptr
  ret i64 %length
}

; ---------------------------------------------------------------
; Vela string runtime: byte_at(i64, i64) → i64
; Returns the byte at the given index as i64
; ---------------------------------------------------------------
define i64 @byte_at(i64 %s_i64, i64 %idx) addrspace(1) {
entry:
  %s = inttoptr i64 %s_i64 to ptr
  %idx16 = trunc i64 %idx to i16
  %bp = getelementptr i8, ptr %s, i16 %idx16
  %byte = load i8, ptr %bp
  %result = zext i8 %byte to i64
  ret i64 %result
}

; ---------------------------------------------------------------
; println — Vela's println(string) runtime call
; velac2 passes the string as i64 (ptrtoint of Vela string ptr)
; ---------------------------------------------------------------
define i64 @println(i64 %s_i64) addrspace(1) {
entry:
  %s = inttoptr i64 %s_i64 to ptr
  %len_ptr = getelementptr i8, ptr %s, i16 -8
  %len64 = load i64, ptr %len_ptr
  %len = trunc i64 %len64 to i16
  %is_zero = icmp eq i16 %len, 0
  br i1 %is_zero, label %newline, label %loop_start
loop_start:
  br label %loop
loop:
  %i = phi i16 [0, %loop_start], [%i_next, %loop_cont]
  %bp = getelementptr i8, ptr %s, i16 %i
  %byte = load i8, ptr %bp
  %byte64 = zext i8 %byte to i64
  call addrspace(1) void @avr_putchar(i64 %byte64)
  %i_next = add i16 %i, 1
  %done = icmp uge i16 %i_next, %len
  br i1 %done, label %newline, label %loop_cont
loop_cont:
  br label %loop
newline:
  call addrspace(1) void @avr_putchar(i64 10)
  ret i64 0
}

; Alias for eprintln (same as println on bare-metal)
define i64 @eprintln(i64 %s_i64) addrspace(1) {
  %r = call addrspace(1) i64 @println(i64 %s_i64)
  ret i64 0
}
