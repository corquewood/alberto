include ../config.mk


KERNEL_OBJS := \
arch/$(ARCH)/crti.o	 \
arch/$(ARCH)/boot.o	 \
$(KERNEL_DIR)/kernel.o   \
arch/$(ARCH)/gdt.o	 \
arch/$(ARCH)/gdt_flush.o \
arch/$(ARCH)/tty.o	 \
arch/$(ARCH)/crtn.o 	 \


.PHONY: clean
.SUFFIXES: .o .c .s


all: $(KERNEL_OBJS)

%.o: %.c
	$(CC) -MD -c $< -o $@ -std=gnu11 $(CFLAGS) -isystem include -isystem ../$(LIBC_DIR)/include

%.o: %.s
	$(CC) -MD -c $< -o $@ $(CFLAGS)

clean:
	rm -f $(KERNEL_OBJS) 	   *.o */*.o */*/*.o
	rm -f $(KERNEL_OBJS:.o=.d) *.d */*.d */*/*.d