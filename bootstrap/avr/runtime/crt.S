; Vela bare-metal AVR CRT — minimal startup for ATmega2560
;
; Responsibilities:
;   1. Vector table (RESET → __start, others → reti)
;   2. Stack pointer init (top of SRAM)
;   3. Copy .data from flash (LMA) to RAM (VMA)
;   4. Zero .bss
;   5. Call main()
;   6. Halt loop
;
; No libc, no interrupts, no heap. Pure bare-metal.

.section .vectors, "ax", @progbits
.global __vectors
__vectors:
    jmp __start             ; 0x00: RESET
    .rept 56                ; remaining 56 vectors → safe halt
    jmp __bad_interrupt
    .endr

.section .text

.global __bad_interrupt
__bad_interrupt:
    reti

.global __start
__start:
    ; Disable interrupts
    cli

    ; Set stack pointer to top of SRAM
    ; ATmega2560: RAMEND = 0x21FF (8KB SRAM starting at 0x0200)
    ldi r16, lo8(0x21FF)
    out 0x3D, r16           ; SPL
    ldi r16, hi8(0x21FF)
    out 0x3E, r16           ; SPH

    ; ABI: r1 must always be zero
    clr r1

    ; Copy .data from flash to RAM
    ldi r26, lo8(__data_start)
    ldi r27, hi8(__data_start)
    ldi r30, lo8(__data_load_start)
    ldi r31, hi8(__data_load_start)
    ldi r24, lo8(__data_end)
    ldi r25, hi8(__data_end)
.L_copy_loop:
    cp  r26, r24
    cpc r27, r25
    breq .L_copy_done
    lpm r0, Z+
    st  X+, r0
    rjmp .L_copy_loop
.L_copy_done:

    ; Zero .bss
    ldi r26, lo8(__bss_start)
    ldi r27, hi8(__bss_start)
    ldi r24, lo8(__bss_end)
    ldi r25, hi8(__bss_end)
.L_bss_loop:
    cp  r26, r24
    cpc r27, r25
    breq .L_bss_done
    st  X+, r1
    rjmp .L_bss_loop
.L_bss_done:

    ; Initialize UART before calling user code
    call uart_init
    ; Call main
    call main

    ; Halt: infinite loop (no OS to return to)
.global __halt
__halt:
    cli
    rjmp __halt
