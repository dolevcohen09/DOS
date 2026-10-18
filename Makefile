
.RECIPEPREFIX := >

CC = i686-elf-gcc
NASM = nasm

BUILD = build

CFLAGS = -ffreestanding -fno-pie -fno-stack-protector -O0 -Wall -Wextra

OBJS = $(BUILD)/boot.o \
       $(BUILD)/kernel.o \
       $(BUILD)/vga.o \
       $(BUILD)/gdt.o \
       $(BUILD)/gdt_asm.o \
       $(BUILD)/idt.o \
       $(BUILD)/idt_asm.o

all: $(BUILD)/DOS.iso

$(BUILD):
>mkdir -p $(BUILD)

# Compile Boot Assembly
$(BUILD)/boot.o: src/boot.asm | $(BUILD)
>$(NASM) -f elf32 src/boot.asm -o $@

# Compile Kernel
$(BUILD)/kernel.o: src/kernel.c src/vga/vga.h src/gdt/gdt.h src/idt/idt.h | $(BUILD)
>$(CC) $(CFLAGS) -c src/kernel.c -o $@

# Compile VGA Driver
$(BUILD)/vga.o: src/vga/vga.c src/vga/vga.h | $(BUILD)
>$(CC) $(CFLAGS) -c src/vga/vga.c -o $@

# Compile GDT (C)
$(BUILD)/gdt.o: src/gdt/gdt.c src/gdt/gdt.h | $(BUILD)
>$(CC) $(CFLAGS) -c src/gdt/gdt.c -o $@

# Assemble GDT (Assembly)
$(BUILD)/gdt_asm.o: src/gdt/gdt.asm | $(BUILD)
>$(NASM) -f elf32 src/gdt/gdt.asm -o $@

# Compile IDT (C)
$(BUILD)/idt.o: src/idt/idt.c src/idt/idt.h src/vga/vga.h | $(BUILD)
>$(CC) $(CFLAGS) -c src/idt/idt.c -o $@

# Assemble IDT (Assembly)
$(BUILD)/idt_asm.o: src/idt/idt.asm | $(BUILD)
>$(NASM) -f elf32 src/idt/idt.asm -o $@

# Link Kernel
$(BUILD)/kernel.elf: $(OBJS) linker.ld
>$(CC) -T linker.ld -ffreestanding -nostdlib -no-pie -Wl,-z,max-page-size=0x1000 -o $@ $(OBJS) -lgcc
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
