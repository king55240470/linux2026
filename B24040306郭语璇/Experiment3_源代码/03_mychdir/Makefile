# Makefile —— 编译 mychdir.c
# 要求: 先由 .c 生成 .o, 再由 .o 链接成可执行文件; clean 删除中间文件

CC      = gcc
CFLAGS  = -Wall -Wextra -g
TARGET  = mychdir
OBJS    = mychdir.o

all: $(TARGET)

# 链接: 由 .o 生成可执行文件
$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJS)

# 编译: 由 .c 生成 .o
$(OBJS): mychdir.c
	$(CC) $(CFLAGS) -c mychdir.c -o $(OBJS)

# 删除中间文件(.o)与可执行文件
clean:
	rm -f $(OBJS) $(TARGET)

# 只删除中间文件(.o), 保留可执行文件
clean-obj:
	rm -f $(OBJS)

.PHONY: all clean clean-obj
