#include "vga/vga.h"
#include "gdt/gdt.h"


void kernel_main(void)
{

    gdt_init();

    terminal_clear();

    terminal_set_color(15, 0);
    terminal_write("DOS - Dolev Operating System\n");
    terminal_write("Testing VGA Scrolling...\n\n");

    for (int i = 0; i < 35; i++)
    {
        terminal_write("This is a scrolling test line.\n");
    }

    terminal_set_color(10, 0);
    terminal_write("\nScrolling test completed successfully!\n");

}