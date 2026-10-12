#ifndef VGA_H
#define VGA_H
#include <stdint.h>

void terminal_putchar_at(char c, int row, int col);

void terminal_write(const char* str);

void terminal_clear(void);

void terminal_set_color(uint8_t foreground, uint8_t background);

void terminal_scroll(void);

void terminal_newline(void);

#endif