#include "../include/stdio.h"
#include "../include/stdlib.h"


__attribute((__noreturn__))
void abort(void)
{
        #if defined(__is_libk)
                printf("kernel: panic: abort()\n");
                __asm__ volatile("hlt");
        #else
                /* TODO(cork): raise SIGABRT or sum shit (syscall) */
                printf("abort()\n");
        #endif

        while (1){}
        __builtin_unreachable();
}