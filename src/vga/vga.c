#include <stdint.h>

#define VGA_WIDTH 80
#define VGA_HEIGHT 25

#define VGA_MEMORY ((volatile uint16_t*)0xB8000)

static volatile uint16_t* const vga = VGA_MEMORY;

static uint8_t terminal_color = 0x0F; // default color white on black

static int line = 0;
static int column = 0;

static void terminal_scroll(void);
static void terminal_newline(void);


void terminal_putchar_at(char c, int row, int col)
{

    if (row < 0 || row >= VGA_HEIGHT || col < 0 || col >= VGA_WIDTH)
    {
        return;
    }

    
    uint16_t index = row * VGA_WIDTH + col; // Calculate the index

    uint16_t entry = ((uint8_t) c | (terminal_color << 8)); // Create the 16-bit VGA entry

    
    vga[index] = entry; // Write it to VGA_MEMORY[index]
}



void terminal_newline(void) {

    column = 0;
    if (line == VGA_HEIGHT - 1)
    {
        terminal_scroll();
    } 
    else
    {
        line++;
    }
}



void terminal_write(const char* str)
{

    int i = 0;

    while (str[i] != '\0')
    {

        if (str[i] == '\n')
        {
            terminal_newline();
            i++;
            continue;
        }

        if (column >= VGA_WIDTH)
        {
            terminal_newline();
        }

        terminal_putchar_at(str[i], line, column);
        i++;
        column++;
    }
}



void terminal_clear(void)
{

    for (int row = 0; row < VGA_HEIGHT; row++)
    {
        for (int col = 0; col < VGA_WIDTH; col++)
        {
            terminal_putchar_at(' ', row, col);
        }
    }

    line = 0;
    column = 0;
}



void terminal_set_color(uint8_t foreground, uint8_t background)
{
    terminal_color = ((background & 0x0F) << 4) | (foreground & 0x0F);
}



void terminal_scroll(void)
{

    for (int row = 1; row < VGA_HEIGHT; row++)
    {
        for (int col = 0; col < VGA_WIDTH; col++)
        {
            vga[(row - 1) * VGA_WIDTH + col] = vga[row * VGA_WIDTH + col];
        }
    }

    for (int col = 0; col < VGA_WIDTH; col++)
    {
        terminal_putchar_at(' ', VGA_HEIGHT - 1, col);
    }

}