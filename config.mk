CC   ?= i686-elf-gcc
AS   ?= i686-elf-as
QEMU ?= qemu-system-i386


CFLAGS  ?= -O2 -g -ffreestanding -Wall -Wextra
LDFLAGS ?=
LIBS	?=


ARCH   ?= i386
TARGET ?= i686-elf
KERNEL := alberto


ARCH_DIR    := kernel/arch
SYSROOT_DIR := sysroot
BUILD_DIR   := build
