
.RECIPEPREFIX := >

CC = i686-elf-gcc
NASM = nasm

BUILD = build

CFLAGS = -ffreestanding -fno-pie -fno-stack-protector -O0 -Wall -Wextra

all: $(BUILD)/DOS.iso

$(BUILD):
>mkdir -p $(BUILD)

# Compile Assembly
$(BUILD)/boot.o: src/boot.asm | $(BUILD)
>$(NASM) -f elf32 src/boot.asm -o $@

# Compile Kernel
$(BUILD)/kernel.o: src/kernel.c src/vga/vga.h | $(BUILD)
>$(CC) $(CFLAGS) -c src/kernel.c -o $@

# Compile VGA Driver
$(BUILD)/vga.o: src/vga/vga.c src/vga/vga.h | $(BUILD)
>$(CC) $(CFLAGS) -c src/vga/vga.c -o $@

# Link Kernel
$(BUILD)/kernel.elf: $(BUILD)/boot.o $(BUILD)/kernel.o $(BUILD)/vga.o linker.ld
>$(CC) -T linker.ld -ffreestanding -nostdlib -no-pie -Wl,-z,max-page-size=0x1000 -o $@ $(BUILD)/boot.o $(BUILD)/kernel.o $(BUILD)/vga.o -lgcc
>grub-file --is-x86-multiboot $@

# Create Bootable ISO
$(BUILD)/DOS.iso: $(BUILD)/kernel.elf iso/boot/grub/grub.cfg
>cp $(BUILD)/kernel.elf iso/boot/kernel.elf
>grub-mkrescue -o $@ iso

# Run in QEMU
run: $(BUILD)/DOS.iso
>qemu-system-i386 -cdrom $(BUILD)/DOS.iso -m 128M

# Clean Build Files
clean:
>rm -rf $(BUILD)
>rm -f iso/boot/kernel.elf

.PHONY: all run clean
