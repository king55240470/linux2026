# 实验三 Makefile
# 先由 .c 生成 .o，再由 .o 链接生成可执行文件；make clean 删除中间文件 .o

CC      = gcc
CFLAGS  = -Wall -Wextra -g -O2
TARGETS = mycat myls mychdir
OBJS    = mycat.o myls.o mychdir.o

all: $(TARGETS)

mycat: mycat.o
	$(CC) $(CFLAGS) -o $@ $^

myls: myls.o
	$(CC) $(CFLAGS) -o $@ $^

mychdir: mychdir.o
	$(CC) $(CFLAGS) -o $@ $^

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS)

distclean: clean
	rm -f $(TARGETS)

.PHONY: all clean distclean
