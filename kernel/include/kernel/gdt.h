#ifndef ARCH_I386_GDT_H
#define ARCH_I386_GDT_H


#include <stdint.h>


struct gdt_entry {
        uint16_t limit;
        uint16_t base_low;
        uint8_t  base_middle;
        uint8_t  access;
        uint8_t  flags;
        uint8_t  base_top;
} __attribute__((packed));

struct gdt_ptr {
        uint16_t limit;
        unsigned int base;
} __attribute__((packed));


void gdt_init();
void gdt_setdesc(uint32_t index, uint32_t base, uint32_t limit, uint8_t access, uint8_t gran);


#endif /* ARCH_I386_GDT_H */