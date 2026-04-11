/* avr_atmega2560.ld — Linker script for ATmega2560 (QEMU mega2560 machine)
 *
 * Memory map:
 *   Flash:  0x000000 - 0x03FFFF (256KB, program memory)
 *   SRAM:   0x800200 - 0x802200 (8KB, data memory)
 *   EEPROM: 0x810000 - 0x811000 (4KB)
 *
 * The .init0 section is placed first to ensure __init (reset vector)
 * is at address 0x0 where the AVR starts execution.
 */

MEMORY
{
  flash (rx)  : ORIGIN = 0x000000, LENGTH = 256K
  sram  (rw!x): ORIGIN = 0x800200, LENGTH = 8K
}

ENTRY(__init)

SECTIONS
{
  .text 0x0 :
  {
    /* Reset entry must be first */
    *(.init0)
    *(.init*)
    *(.text*)
    *(.progmem.data*)
    _etext = .;
  } > flash

  .data :
  {
    _sdata = .;
    *(.data*)
    *(.rodata*)
    _edata = .;
  } > sram AT > flash

  _data_load = LOADADDR(.data);

  .bss :
  {
    _sbss = .;
    *(.bss*)
    *(COMMON)
    _ebss = .;
  } > sram

  /* Stack at top of SRAM */
  __stack = ORIGIN(sram) + LENGTH(sram) - 1;
}
