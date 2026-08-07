#include "../../libc/include/stdio.h"
#include "../include/kernel/tty.h"


void kernel_main(void)
{
        terminal_init();
        terminal_writestring("hello makefiles\nthis is alberto");
        /* printf("hello makefiles\n"); */
        /* TODO(cork): fix ur bullshit ass printf, putchar is likely the culprit */
}
