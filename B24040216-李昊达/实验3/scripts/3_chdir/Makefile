# 实验三（3）改变当前进程的工作目录 —— Makefile
# 姓名：李昊达    学号后四位：0216
#
# 构建过程：changedir.c --(gcc -c)--> changedir.o --(gcc)--> changedir
# 目标：
#   make / make all   生成可执行文件 changedir
#   make cleanobj     只删除中间文件 changedir.o
#   make clean        删除中间文件 changedir.o 与可执行文件 changedir

CC      = gcc
CFLAGS  = -Wall -Wextra -g -O2
TARGET  = changedir
OBJS    = changedir.o

.PHONY: all clean cleanobj

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

changedir.o: changedir.c
	$(CC) $(CFLAGS) -c -o $@ $<

cleanobj:
	rm -f $(OBJS)

clean: cleanobj
	rm -f $(TARGET)
