include config.mk


CFLAGS += -nostdlib -lgcc

KERNEL_OBJS := \
$(KERNEL_DIR)/arch/$(ARCH)/crti.o	\
$(KERNEL_DIR)/arch/$(ARCH)/boot.o	\
$(KERNEL_DIR)/$(KERNEL_DIR)/kernel.o 	\
$(KERNEL_DIR)/arch/$(ARCH)/gdt.o	\
$(KERNEL_DIR)/arch/$(ARCH)/gdt_flush.o   \
$(KERNEL_DIR)/arch/$(ARCH)/tty.o	\
$(KERNEL_DIR)/arch/$(ARCH)/crtn.o	\


.PHONY: all kernel libc install run   \
	clean clean-kernel clean-libc \


all: kernel libc $(KERNEL).elf

$(KERNEL).elf: $(KARCH_DIR)/linker.ld
	$(CC) -T $(KARCH_DIR)/linker.ld -o $(KERNEL).elf $(KERNEL_OBJS) $(LIBK) $(CFLAGS)
	@if grub-file --is-x86-multiboot $(KERNEL).elf; then \
		echo "$(KERNEL).elf: multiboot compliant"; \
	else \
		echo "$(KERNEL).elf: NOT multiboot compliant"; \
	fi

kernel: kernel/Makefile
	$(MAKE) -C kernel

libc: libc/Makefile
	$(MAKE) -C libc

install: $(KERNEL).elf
	@mkdir -p isodir/boot/grub

	cp $(KERNEL).elf isodir/boot/$(KERNEL).elf
	cp grub.cfg isodir/boot/grub/grub.cfg

	$(GRUBMKR) -o $(KERNEL).iso isodir

run: install
	$(QEMU) -cdrom $(KERNEL).iso

clean:
	$(MAKE) -C kernel clean
	$(MAKE) -C libc clean

	rm -rf isodir
	rm -f  alberto.elf
	rm -f  alberto.iso

clean-kernel:
	$(MAKE) -C kernel clean

clean-libc:
	$(MAKE) -C libc clean
