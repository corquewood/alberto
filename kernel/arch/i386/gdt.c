#include <kernel/gdt.h>


extern void gdt_flush(addr_t);

struct gdt_entry gdt_entries[5];
struct gdt_ptr gdt_ptr;


void gdt_init()
{
        gdt_ptr.limit = (sizeof(struct gdt_entry) * 5) - 1;
        gdt_ptr.base  = (unsigned int)&gdt_entries;

        gdt_setdesc(0, 0, 0, 0, 0);  // NULL DESCRIPTOR
        gdt_setdesc(1, 0, 0xFFFFFFFF, 0x9A, 0xCF); // KERNEL CODE SEGMENT
        gdt_setdesc(2, 0, 0xFFFFFFFF, 0x92, 0xCF); // KERNEL DATA SEGMENT
        gdt_setdesc(3, 0, 0xFFFFFFFF, 0xFA, 0xCF); // USER CODE SEGMENT
        gdt_setdesc(4, 0, 0xFFFFFFFF, 0xF2, 0xCF); // USER DATA SEGMENT

        gdt_flush((unsigned int)&gdt_ptr);
}

void gdt_setdesc(uint32_t index, uint32_t base, uint32_t limit, uint8_t access, uint8_t gran)
{
        gdt_entries[index].base_low = (base & 0xFFFF);
        gdt_entries[index].base_middle = (base >> 16) & 0xFF;
        gdt_entries[index].base_top = (base >> 24) & 0xFF;

        gdt_entries[index].limit = (limit & 0xFFFF);
        gdt_entries[index].flags = (limit >> 16) & 0x0F;
        gdt_entries[index].flags |= (gran & 0xF0);
        gdt_entries[index].access = access;
}
