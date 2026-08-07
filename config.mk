TARGET ?= i686-elf
ARCH   ?= i386
KERNEL := alberto


CC   = $(TARGET)-gcc
AS   = $(TARGET)-as
AR   = $(TARGET)-ar
QEMU = qemu-system-$(ARCH)
GRUBMKR = grub-mkrescue


CFLAGS  ?= -m32 -O2 -g -ffreestanding -Wall -Wextra
LDFLAGS ?=
LIBS	?=


KARCH_DIR   := kernel/arch/$(ARCH)
KERNEL_DIR  := kernel
LIBC_DIR    := libc
SYSROOT_DIR := sysroot


BUILD_DIR        := build
BUILD_KERNEL_DIR := $(BUILD_DIR)/$(KERNEL_DIR)
BUILD_KARCH_DIR  := $(BUILD_DIR)/$(KARCH_DIR)
BUILD_LIBC_DIR   := $(BUILD_DIR)/$(LIBC_DIR)


# you added boot.o
ROOT_KERNEL_OBJS := \
$(KERNEL_DIR)/arch/$(ARCH)/crti.o	\
$(KERNEL_DIR)/arch/$(ARCH)/boot.o	\
$(KERNEL_DIR)/$(KERNEL_DIR)/kernel.o    \
$(KERNEL_DIR)/arch/$(ARCH)/tty.o	\
$(KERNEL_DIR)/arch/$(ARCH)/crtn.o	\


ROOT_LIBK_OBJS := \
$(LIBC_DIR)/stdio/printf.o	\
$(LIBC_DIR)/stdio/putchar.o	\
$(LIBC_DIR)/stdio/puts.o	\
$(LIBC_DIR)/stdlib/abort.o	\
$(LIBC_DIR)/string/memcmp.o	\
$(LIBC_DIR)/string/memcpy.o	\
$(LIBC_DIR)/string/memmove.o	\
$(LIBC_DIR)/string/memset.o	\
$(LIBC_DIR)/string/strlen.o	\


LIBK := $(LIBC_DIR)/libk.a
