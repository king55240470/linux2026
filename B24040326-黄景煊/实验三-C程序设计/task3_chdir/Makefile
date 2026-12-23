# 实验三 任务(3) 的 Makefile
# 先编译产生 .o 中间文件，再链接产生可执行文件；clean 可删除 .o 文件
CC = gcc
CFLAGS = -Wall -g
OBJS = changedir.o
TARGET = changedir

# 链接：由 .o 文件生成可执行文件
$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJS)

# 编译：由 .c 文件生成 .o 中间文件
changedir.o: changedir.c
	$(CC) $(CFLAGS) -c changedir.c

# 删除中间文件 .o
clean:
	rm -f $(OBJS)

.PHONY: clean
