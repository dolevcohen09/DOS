#include "vga/vga.h"
#include "gdt/gdt.h"
#include "idt/idt.h"


void kernel_main(void)
{

    gdt_init();
    idt_init();

    terminal_clear();

    terminal_set_color(15, 0);
    terminal_write("DOS - Dolev Operating System\n");

    __asm__ volatile ("ud2");

    int x = 10 / 0;

    terminal_write("Testing VGA Scrolling...\n\n");

    for (int i = 0; i < 35; i++)
    {
        terminal_write("This is a scrolling test line.\n");
    }

    terminal_set_color(10, 0);
    terminal_write("\nScrolling test completed successfully!\n");

}