CROSS ?= riscv64-unknown-elf-
CC := $(CROSS)gcc
AS := $(CROSS)gcc
OBJCOPY := $(CROSS)objcopy

CFLAGS := -Os -march=rv32im -mabi=ilp32 -ffreestanding -nostdlib -nostartfiles -Wall -Wextra -Iinclude
LDFLAGS := -T linker.ld -nostdlib -Wl,--gc-sections

OBJS := start.o main.o hw/soc_uart.o hw/soc_emu_gpio.o

all: firmware.elf firmware.bin

firmware.elf: $(OBJS)
	$(CC) $(CFLAGS) $^ $(LDFLAGS) -o $@

start.o: start.S
	$(AS) -c -march=rv32im -mabi=ilp32 $< -o $@

main.o: main.c include/soc_uart.h include/soc_emu_gpio.h
	$(CC) -c $(CFLAGS) main.c -o main.o

hw/%.o: hw/%.c include/soc_uart.h include/soc_emu_gpio.h
	$(CC) -c $(CFLAGS) $< -o $@

firmware.bin: firmware.elf
	$(OBJCOPY) -O binary $< $@

run: firmware.elf
	qemu-system-riscv32 -M virt -nographic -bios none -kernel firmware.elf

gdb: firmware.elf
	qemu-system-riscv32 -M virt -nographic -bios none -kernel firmware.elf -s -S

clean:
	rm -f *.o hw/*.o *.elf *.bin
