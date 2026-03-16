SDK_PREFIX = arm-none-eabi-
CC = $(SDK_PREFIX)gcc
OBJCOPY = $(SDK_PREFIX)objcopy
QEMU = /home/io-33_ushkalov/opt/xPacks/qemu-arm/xpack-qemu-arm-9.2.4-1/bin/qemu-system-arm

BOARD = netduinoplus2
TARGET = firmware

all: target

target:
	$(CC) -x assembler-with-cpp -c -g3 -mcpu=cortex-m4 -mthumb start.S -o start.o
	$(CC) -x assembler-with-cpp -c -g3 -mcpu=cortex-m4 -mthumb lab1.S -o lab1.o
	$(CC) start.o lab1.o -mcpu=cortex-m4 -mthumb --specs=nosys.specs -nostdlib -lgcc -T./lscript.ld -o $(TARGET).elf
	$(OBJCOPY) -O binary -F elf32-littlearm $(TARGET).elf $(TARGET).bin

qemu: target
	$(QEMU) -machine $(BOARD) -cpu cortex-m4 -d unimp,guest_errors -kernel $(TARGET).elf -gdb tcp::1234 -S

clean:
	rm -f *.o *.elf *.bin
