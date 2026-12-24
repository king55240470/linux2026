# 实验三 (3)：先编译生成 .o，再由 .o 链接生成可执行文件
CC      = gcc
CFLAGS  = -Wall -Wextra
TARGET  = change_dir
OBJS    = change_dir.o

all: $(TARGET)

# 第二步：链接 .o 生成可执行文件
$(TARGET): $(OBJS)
	$(CC) $(OBJS) -o $(TARGET)

# 第一步：编译 .c 生成 .o
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# 删除中间文件 .o
clean:
	rm -f $(OBJS)

.PHONY: all clean
