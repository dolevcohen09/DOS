# DOS — Dolev Operating System

A simple hobby operating system project for the **x86 (32-bit)** architecture, written in C and NASM Assembly.

The goal is to learn low-level programming, computer architecture, and how operating systems work from scratch.

---

## 🧠 Features (Work In Progress)

- Bootable via GRUB (Multiboot) ✅
- VGA Text Mode Driver ✅
- Global Descriptor Table (GDT) ✅
- Interrupt Descriptor Table (IDT) ✅
- CPU Exception Handling ✅
- PIC Remapping & Hardware IRQs 🚧
- PIT Timer Driver ⏳
- Keyboard Driver ⏳
- Paging & Virtual Memory ⏳
- Dynamic Memory Allocator ⏳
- Process Management & Scheduling ⏳
- File System ⏳
- Simple Kernel Shell ⏳

---

## 🛠️ Build Requirements

- GCC Cross-Compiler (`i686-elf-gcc`)
- NASM
- GNU Make
- QEMU
- GRUB tools (`grub-mkrescue`, `grub-file`)
- `xorriso`

---

## 🏗️ Build and Run

**Build the operating system:**

```bash
make
```

**Run in QEMU:**

```bash
make run
```

**Clean build files:**

```bash
make clean
```

*An educational project focused on building an operating system from the ground up.*
