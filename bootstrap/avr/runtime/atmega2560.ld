/* Vela bare-metal AVR linker script — ATmega2560
 *
 * Memory map:
 *   Flash:  0x000000 – 0x03FFFF (256KB)
 *   SRAM:   0x800200 – 0x8021FF (8KB, offset by 0x800000 for AVR convention)
 *
 * Sections:
 *   .vectors → flash at 0x0000 (interrupt vector table)
 *   .text    → flash (program code)
 *   .data    → SRAM VMA, flash LMA (CRT copies at startup)
 *   .bss     → SRAM (CRT zeroes at startup)
 */

OUTPUT_FORMAT("elf32-avr")
OUTPUT_ARCH(avr:6)
ENTRY(__vectors)

MEMORY {
    flash (rx)   : ORIGIN = 0x000000, LENGTH = 256K
    sram  (rw!x) : ORIGIN = 0x800200, LENGTH = 8K
}

SECTIONS {
    /* Interrupt vector table — must be at address 0 */
    .vectors : {
        KEEP(*(.vectors))
    } > flash

    /* Program code */
    .text : {
        *(.text .text.*)
        *(.trampolines .trampolines.*)
    } > flash

    /* Record flash address where .data image starts */
    __data_load_start = .;

    /* Initialized data — lives in RAM, loaded from flash */
    .data : {
        __data_start = .;
        *(.rodata .rodata.*)
        *(.data .data.*)
        __data_end = .;
    } > sram AT> flash

    /* Zero-initialized data */
    .bss : {
        __bss_start = .;
        *(.bss .bss.*)
        *(COMMON)
        __bss_end = .;
    } > sram

    /* Discard unwanted sections */
    /DISCARD/ : {
        *(.note.GNU-stack)
        *(.comment)
    }
}
