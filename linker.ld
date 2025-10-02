OUTPUT_ARCH(riscv)
ENTRY(_start)
MEMORY { RAM (rwx) : ORIGIN = 0x80000000, LENGTH = 128M }
_stack_top = ORIGIN(RAM) + LENGTH(RAM);
SECTIONS{
  .init : { KEEP(*(.init)) } > RAM
  .text : { *(.text .text.*) *(.rodata .rodata.*) } > RAM
  . = ALIGN(4);
  _sidata = .;
  .data : AT(_sidata) { _sdata = .; *(.data .data.*) _edata = .; } > RAM
  .bss (NOLOAD) : { _sbss = .; *(.bss .bss.* COMMON) _ebss = .; } > RAM
}
