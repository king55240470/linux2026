# Makefile：先编译成 .o，再链接成可执行文件；clean 删除中间文件
CC      = gcc
CFLAGS  = -Wall -O2
TARGETS = prog1 prog2 prog3
OBJS    = prog1.o prog2.o prog3.o

all: $(TARGETS)

prog1: prog1.o
	$(CC) $(CFLAGS) -o $@ $^

prog2: prog2.o
	$(CC) $(CFLAGS) -o $@ $^

prog3: prog3.o
	$(CC) $(CFLAGS) -o $@ $^

%.o: %.c
	$(CC) $(CFLAGS) -c -o $@ $<

clean:
	rm -f $(OBJS) $(TARGETS)

.PHONY: all clean