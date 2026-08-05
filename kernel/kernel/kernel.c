#include "../../libc/include/stdio.h"
#include "../include/kernel/tty.h"


void kernel_main(void)
{
        terminal_init();
        printf("hello makefiles\n");
}