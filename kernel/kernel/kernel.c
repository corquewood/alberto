#include <stdio.h>
#include <kernel/tty.h>

void kernel_main(void)
{
        terminal_init();
        terminal_writestring("hello makefiles\nthis is alberto");
        /* printf("hello makefiles\n"); */
}
