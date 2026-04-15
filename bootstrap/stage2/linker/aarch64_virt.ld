/* aarch64_virt.ld — Linker script for AArch64 QEMU virt machine
 *
 * Memory map (QEMU -machine virt -cpu cortex-a72):
 *   RAM:   0x40000000 - 0x80000000 (1GB default)
 *   UART:  0x09000000 (PL011)
 *   GIC:   0x08000000
 *
 * QEMU loads the ELF via -kernel and jumps to ENTRY at EL1.
 */

MEMORY
{
  ram (rwx) : ORIGIN = 0x40000000, LENGTH = 256M
}

ENTRY(_start)

SECTIONS
{
  .text ORIGIN(ram) :
  {
    *(.text.init)
    *(.text*)
    _etext = .;
  } > ram

  .rodata :
  {
    *(.rodata*)
  } > ram

  .data :
  {
    _sdata = .;
    *(.data*)
    _edata = .;
  } > ram

  .bss :
  {
    _sbss = .;
    *(.bss*)
    *(COMMON)
    _ebss = .;
  } > ram

  /* Stack at top of first 1MB of RAM */
  __stack_top = ORIGIN(ram) + 1M;
}
