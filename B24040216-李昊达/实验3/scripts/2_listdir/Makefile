# 实验三（2）显示当前目录下所有文件名 —— Makefile
# 姓名：李昊达    学号后四位：0216
#
# 构建过程：listdir.c --(gcc -c)--> listdir.o --(gcc)--> listdir
# 目标：
#   make / make all   生成可执行文件 listdir
#   make cleanobj     只删除中间文件 listdir.o
#   make clean        删除中间文件 listdir.o 与可执行文件 listdir

CC      = gcc
CFLAGS  = -Wall -Wextra -g -O2
TARGET  = listdir
OBJS    = listdir.o

.PHONY: all clean cleanobj

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

listdir.o: listdir.c
	$(CC) $(CFLAGS) -c -o $@ $<

cleanobj:
	rm -f $(OBJS)

clean: cleanobj
	rm -f $(TARGET)
