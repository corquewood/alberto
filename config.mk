TARGET ?= i686-elf
ARCH   ?= i386
KERNEL := alberto


CC   = $(TARGET)-gcc
AS   = $(TARGET)-as
AR   = $(TARGET)-ar
QEMU = qemu-system-$(ARCH)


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
