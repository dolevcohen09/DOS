[BITS 32]

section .text

global idt_load


; Exception WITHOUT CPU-pushed error code
%macro ISR_NOERR 1
    global isr%1

isr%1:
    push dword 0       ; Dummy error code
    push dword %1      ; Vector number
    jmp isr_common
%endmacro


; Exception WITH CPU-pushed error code
%macro ISR_ERR 1
    global isr%1

isr%1:
    push dword %1      ; Vector number
    jmp isr_common
%endmacro



; Exceptions without error code
ISR_NOERR 0
ISR_NOERR 1
ISR_NOERR 2
ISR_NOERR 3
ISR_NOERR 4
ISR_NOERR 5
ISR_NOERR 6
ISR_NOERR 7

; Exception with error code
ISR_ERR 8

; Exceptions without error code
ISR_NOERR 9

; Exceptions with error code
ISR_ERR 10
ISR_ERR 11
ISR_ERR 12
ISR_ERR 13
ISR_ERR 14

; Exception without error code
ISR_NOERR 15
ISR_NOERR 16

; Exception with error code
ISR_ERR 17

; Exceptions without error code
ISR_NOERR 18
ISR_NOERR 19
ISR_NOERR 20

; Exception with error code
ISR_ERR 21

; Exceptions without error code
ISR_NOERR 22
ISR_NOERR 23
ISR_NOERR 24
ISR_NOERR 25
ISR_NOERR 26
ISR_NOERR 27
ISR_NOERR 28

; Exceptions with error code
ISR_ERR 29
ISR_ERR 30

; Exception without error code
ISR_NOERR 31



; handler
extern exception_handler


isr_common:
    pushad                  ; Save general-purpose registers

    ; save data segment registers
    push ds
    push es
    push fs
    push gs

    ; switch to kernel data segment
    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax

    mov eax, [esp + 48]     ; interrupt number -vector is at ESP + 48
    mov ebx, [esp + 52]     ; error code
    push ebx
    push eax
    call exception_handler
    add esp, 8              ; remove C function arguments

    ; pop data segment registers
    pop gs
    pop fs
    pop es
    pop ds

    popad                   ; restore general purpose registers
    add esp, 8              ; remove vector and error code
    iretd                   ; Restore EIP, CS and EFLAGS



idt_load:
    mov eax, [esp + 4] ; Get the pointer passed from C
    lidt [eax]
    ret