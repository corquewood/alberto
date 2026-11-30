include ../config.mk


LIBK_OBJS := \
stdio/printf.o	 \
stdio/putchar.o	 \
stdio/puts.o	 \
stdlib/abort.o	 \
string/memcmp.o	 \
string/memcpy.o	 \
string/memmove.o \
string/memset.o	 \
string/strlen.o	 \


.PHONY: clean
.SUFFIXES: .o .c


all: libk.a

libk.a: $(LIBK_OBJS)
	$(AR) rcs $@ $(LIBK_OBJS)

%.o: %.c
	$(CC) -MD -c $< -o $@ -std=gnu11 -isystem $(LIBC_DIR)/include $(CFLAGS) 

clean:
	rm -f libk.a
	rm -f $(LIBK_OBJS) *.o */*.o */*/*.o
	rm -f $(LIBK_OBJS:.o=.d) *.d */*.d */*/*.d