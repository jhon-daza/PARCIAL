# Midterm QEMU (integrado)

Este proyecto integra **tus fuentes originales** (en `user_srcs/`) con un *runtime* bare‑metal mínimo
para RV32IM sobre QEMU *virt*:

- `start.S`: arranque en M‑mode (stack, .bss, .data, salto a `main`).
- `linker.ld`: DRAM @ 0x8000_0000 (128 MiB). UART @ 0x1000_0000.
- `include/` y `hw/`: drivers mínimos de **UART** y **GPIO emulado** compatibles con tu `main`.
- `main.c`: versión **completada y corregida** basada en tu intención (u/d modifican un contador 8‑bit).

## Compilación
```
make
```

## Ejecución
```
make run
```
Sale con `Ctrl-A` seguido de `x`.

## Depuración (GDB)
```
make gdb       # Terminal 1: QEMU espera GDB (:1234)
riscv64-unknown-elf-gdb firmware.elf   # Terminal 2
(gdb) target remote :1234
(gdb) b main
(gdb) c
```

## Notas de integración
- Tus fuentes originales están **sin tocar** en `user_srcs/` (varios archivos estaban truncados `...`).
- Para que compile y funcione en QEMU, se implementaron `soc_uart.*` y `soc_emu_gpio.*` funcionales en `hw/`.
- Si luego completas tus drivers, puedes **reemplazar** los de `hw/` y ajustar el `Makefile`.
