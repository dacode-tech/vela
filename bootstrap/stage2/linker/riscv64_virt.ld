/* riscv64_virt.ld — Linker script for RISC-V 64-bit QEMU virt machine
 *
 * Memory map (QEMU -machine virt):
 *   RAM:   0x80000000 - 0x88000000 (128MB default)
 *   UART:  0x10000000 (16550-compatible)
 *   CLINT: 0x02000000
 *   PLIC:  0x0C000000
 *
 * QEMU loads the ELF and jumps to ENTRY. Firmware (OpenSBI) is not
 * used — we pass -bios none and the ELF is loaded directly as kernel.
 */

MEMORY
{
  ram (rwx) : ORIGIN = 0x80000000, LENGTH = 128M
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
    *(.srodata*)
  } > ram

  .data :
  {
    _sdata = .;
    *(.data*)
    *(.sdata*)
    _edata = .;
  } > ram

  /* Global pointer for GP-relative addressing (RISC-V ABI convention).
   * Placed at .sdata + 0x800 so GP-relative loads/stores can reach
   * ±2KB of small data with a single instruction. */
  PROVIDE(__global_pointer$ = _sdata + 0x800);

  .bss :
  {
    _sbss = .;
    *(.bss*)
    *(.sbss*)
    *(COMMON)
    _ebss = .;
  } > ram

  /* Stack at top of first 1MB of RAM (plenty for tests) */
  __stack_top = ORIGIN(ram) + 1M;
}
