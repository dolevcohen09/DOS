#include "gdt.h"
#include <stdint.h>

static struct gdt_entry gdt[3];
static struct gdt_ptr gdt_descriptor;

extern void gdt_load(const struct gdt_ptr* ptr);


static void gdt_set_entry(int index, uint32_t base, uint32_t limit, uint8_t access, uint8_t flags)
{
    gdt[index].limit_low = (limit & 0xFFFF);
    gdt[index].base_low = (base & 0xFFFF);
    gdt[index].base_middle = (base >> 16) & 0xFF;
    gdt[index].access = access;
    gdt[index].granularity = ((limit >> 16) & 0x0F) | (flags & 0xF0);
    gdt[index].base_high = (base >> 24) & 0xFF;
}


void gdt_init(void)
{
    gdt_descriptor.limit = sizeof(gdt) - 1;
    gdt_descriptor.base = (uint32_t)&gdt[0];

    // descriptor 0 is Null Descriptor not need gdt_set_entry

    gdt_set_entry(1, 0, 0xFFFFF, 0x9A, 0xC0); // descriptor 1 - kernel code
    gdt_set_entry(2, 0, 0xFFFFF, 0x92, 0xC0); // descriptor 2 - kernel data


    gdt_load(&gdt_descriptor); // Replaces the GDT table address function from asm
}
