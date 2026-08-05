include ../config.mk


LIBS += -nostdlib -lgcc


KERNEL_OBJS := \
arch/$(ARCH)/crti.o     \
$(KERNEL_DIR)/kernel.o  \
arch/$(ARCH)/tty.o	\
arch/$(ARCH)/crtn.o	\


.PHONY: clean
.SUFFIXES: .o .c .s


all: $(KERNEL_OBJS)

.c.o:
	$(CC) -MD -c $< -o $@ -std=gnu11 $(CFLAGS)

.s.o:
	$(CC) -MD -c $< -o $@ $(CFLAGS)

clean:
	rm -f $(KERNEL_OBJS) 	   *.o */*.o */*/*.o
	rm -f $(KERNEL_OBJS:.o=.d) *.d */*.d */*/*.d