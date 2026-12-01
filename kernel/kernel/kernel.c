#include <stdio.h>
#include <kernel/gdt.h>
#include <kernel/tty.h>

void kernel_main(void)
{
        gdt_init();
        terminal_init();
        terminal_writestring("hello makefiles\nthis is alberto");
        /* printf("hello makefiles\n"); */
}
