# 实验三（1）显示文本文件内容 —— Makefile
# 姓名：李昊达    学号后四位：0216
#
# 构建过程：showfile.c --(gcc -c)--> showfile.o --(gcc)--> showfile
# 目标：
#   make / make all   生成可执行文件 showfile
#   make cleanobj     只删除中间文件 showfile.o
#   make clean        删除中间文件 showfile.o 与可执行文件 showfile

CC      = gcc
CFLAGS  = -Wall -Wextra -g -O2
TARGET  = showfile
OBJS    = showfile.o

.PHONY: all clean cleanobj

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

showfile.o: showfile.c
	$(CC) $(CFLAGS) -c -o $@ $<

cleanobj:
	rm -f $(OBJS)

clean: cleanobj
	rm -f $(TARGET)
