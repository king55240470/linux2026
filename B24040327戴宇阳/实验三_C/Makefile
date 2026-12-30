# 实验三  C 程序设计 —— Makefile
# 要求：先由 .c 生成 .o，再由 .o 链接生成可执行文件，并提供删除中间文件的 clean 目标

CC      = gcc
CFLAGS  = -Wall -g
TARGETS = showfile listdir chdir

all: $(TARGETS)

# 链接：由 .o 生成可执行文件
showfile: showfile.o
	$(CC) $(CFLAGS) -o $@ $<

listdir: listdir.o
	$(CC) $(CFLAGS) -o $@ $<

chdir: chdir.o
	$(CC) $(CFLAGS) -o $@ $<

# 编译：由 .c 生成 .o
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# 删除中间文件（.o）和可执行文件
clean:
	rm -f *.o $(TARGETS)

.PHONY: all clean
