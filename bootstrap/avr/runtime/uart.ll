; Vela AVR runtime — UART I/O for ATmega2560
;
; Provides bare-metal println/print_i16 for Vela programs targeting AVR.
; UART0 at 9600 baud, 8N1, 16MHz crystal (standard Arduino Mega 2560).
;
; Exported functions:
;   @uart_init()         — initialize UART0 (must call before any output)
;   @uart_putchar(i8)    — send one byte
;   @uart_puts(ptr)      — send null-terminated string from RAM
;   @println(ptr)        — send string + newline (Vela's println)
;   @print_i16(i16)      — print signed 16-bit integer as decimal
;   @__avr_halt()        — infinite loop (clean shutdown)

target datalayout = "e-P1-p:16:8-i8:8-i16:8-i32:8-i64:8-f32:8-f64:8-n8-a:8"
target triple = "avr-atmel-none"

; ATmega2560 USART0 memory-mapped registers:
;   UCSR0A = 0xC0  (status: UDRE0 = bit 5)
;   UCSR0B = 0xC1  (control: TXEN0 = bit 3)
;   UBRR0L = 0xC4  (baud rate low byte)
;   UBRR0H = 0xC5  (baud rate high byte)
;   UDR0   = 0xC6  (data register)

define void @uart_init() addrspace(1) {
  ; UBRR = 103 → 9600 baud at 16MHz
  store volatile i8 103, ptr inttoptr (i16 196 to ptr)  ; UBRR0L
  store volatile i8 0,   ptr inttoptr (i16 197 to ptr)  ; UBRR0H
  ; Enable transmitter
  store volatile i8 8,   ptr inttoptr (i16 193 to ptr)  ; UCSR0B: TXEN0
  ret void
}

define void @uart_putchar(i8 %c) addrspace(1) {
entry:
  br label %wait
wait:
  %status = load volatile i8, ptr inttoptr (i16 192 to ptr)  ; UCSR0A
  %ready = and i8 %status, 32                                ; UDRE0 mask
  %is_ready = icmp ne i8 %ready, 0
  br i1 %is_ready, label %send, label %wait
send:
  store volatile i8 %c, ptr inttoptr (i16 198 to ptr)        ; UDR0
  ret void
}

define void @uart_puts(ptr %str) addrspace(1) {
entry:
  br label %loop
loop:
  %i = phi i16 [0, %entry], [%next, %body]
  %ptr = getelementptr i8, ptr %str, i16 %i
  %ch = load i8, ptr %ptr
  %done = icmp eq i8 %ch, 0
  br i1 %done, label %exit, label %body
body:
  call addrspace(1) void @uart_putchar(i8 %ch)
  %next = add i16 %i, 1
  br label %loop
exit:
  ret void
}

; println — Vela's standard output function (sends string + \n)
define void @println(ptr %str) addrspace(1) {
  call addrspace(1) void @uart_puts(ptr %str)
  call addrspace(1) void @uart_putchar(i8 10)  ; '\n'
  ret void
}

; print_i16 — print signed 16-bit integer as decimal string
; Uses repeated subtraction to avoid division (no libgcc dependency)
define void @print_i16(i16 %val) addrspace(1) {
entry:
  %is_neg = icmp slt i16 %val, 0
  br i1 %is_neg, label %negate, label %positive

negate:
  call addrspace(1) void @uart_putchar(i8 45)  ; '-'
  %neg_val = sub i16 0, %val
  br label %positive

positive:
  %abs = phi i16 [%val, %entry], [%neg_val, %negate]
  %leading = alloca i1
  store i1 0, ptr %leading

  ; 10000s digit
  br label %d10000
d10000:
  %n10000 = phi i16 [%abs, %positive], [%n10000_next, %d10000_sub]
  %c10000 = phi i8 [48, %positive], [%c10000_next, %d10000_sub]
  %ge10000 = icmp uge i16 %n10000, 10000
  br i1 %ge10000, label %d10000_sub, label %d10000_emit
d10000_sub:
  %n10000_next = sub i16 %n10000, 10000
  %c10000_next = add i8 %c10000, 1
  br label %d10000
d10000_emit:
  %nz10000 = icmp ne i8 %c10000, 48
  br i1 %nz10000, label %do_emit10000, label %d1000_entry
do_emit10000:
  call addrspace(1) void @uart_putchar(i8 %c10000)
  store i1 1, ptr %leading
  br label %d1000_entry

  ; 1000s digit
d1000_entry:
  %rem1000 = phi i16 [%n10000, %d10000_emit], [%n10000, %do_emit10000]
  br label %d1000
d1000:
  %n1000 = phi i16 [%rem1000, %d1000_entry], [%n1000_next, %d1000_sub]
  %c1000 = phi i8 [48, %d1000_entry], [%c1000_next, %d1000_sub]
  %ge1000 = icmp uge i16 %n1000, 1000
  br i1 %ge1000, label %d1000_sub, label %d1000_emit
d1000_sub:
  %n1000_next = sub i16 %n1000, 1000
  %c1000_next = add i8 %c1000, 1
  br label %d1000
d1000_emit:
  %lead1 = load i1, ptr %leading
  %nz1000 = icmp ne i8 %c1000, 48
  %show1000 = or i1 %lead1, %nz1000
  br i1 %show1000, label %do_emit1000, label %d100_entry
do_emit1000:
  call addrspace(1) void @uart_putchar(i8 %c1000)
  store i1 1, ptr %leading
  br label %d100_entry

  ; 100s digit
d100_entry:
  %rem100 = phi i16 [%n1000, %d1000_emit], [%n1000, %do_emit1000]
  br label %d100
d100:
  %n100 = phi i16 [%rem100, %d100_entry], [%n100_next, %d100_sub]
  %c100 = phi i8 [48, %d100_entry], [%c100_next, %d100_sub]
  %ge100 = icmp uge i16 %n100, 100
  br i1 %ge100, label %d100_sub, label %d100_emit
d100_sub:
  %n100_next = sub i16 %n100, 100
  %c100_next = add i8 %c100, 1
  br label %d100
d100_emit:
  %lead2 = load i1, ptr %leading
  %nz100 = icmp ne i8 %c100, 48
  %show100 = or i1 %lead2, %nz100
  br i1 %show100, label %do_emit100, label %d10_entry
do_emit100:
  call addrspace(1) void @uart_putchar(i8 %c100)
  store i1 1, ptr %leading
  br label %d10_entry

  ; 10s digit
d10_entry:
  %rem10 = phi i16 [%n100, %d100_emit], [%n100, %do_emit100]
  br label %d10
d10:
  %n10 = phi i16 [%rem10, %d10_entry], [%n10_next, %d10_sub]
  %c10 = phi i8 [48, %d10_entry], [%c10_next, %d10_sub]
  %ge10 = icmp uge i16 %n10, 10
  br i1 %ge10, label %d10_sub, label %d10_emit
d10_sub:
  %n10_next = sub i16 %n10, 10
  %c10_next = add i8 %c10, 1
  br label %d10
d10_emit:
  %lead3 = load i1, ptr %leading
  %nz10 = icmp ne i8 %c10, 48
  %show10 = or i1 %lead3, %nz10
  br i1 %show10, label %do_emit10, label %d1_entry
do_emit10:
  call addrspace(1) void @uart_putchar(i8 %c10)
  br label %d1_entry

  ; 1s digit (always printed)
d1_entry:
  %ones = phi i16 [%n10, %d10_emit], [%n10, %do_emit10]
  %c1 = trunc i16 %ones to i8
  %c1_char = add i8 %c1, 48
  call addrspace(1) void @uart_putchar(i8 %c1_char)
  call addrspace(1) void @uart_putchar(i8 10)
  ret void
}

define void @__avr_halt() addrspace(1) noreturn {
entry:
  br label %loop
loop:
  br label %loop
}
