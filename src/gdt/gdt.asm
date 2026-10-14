BITS 32

section .text

global gdt_load

gdt_load:
    mov eax, [esp + 4] ; Get the pointer passed from C
    lgdt [eax] ; Load our GDT into GDTR
    
    ; Reload data segment registers
    mov ax, 0x10

    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax

    ; Reload CS using a far jump
    jmp 0x08:.flush_cs

.flush_cs:
    ret

