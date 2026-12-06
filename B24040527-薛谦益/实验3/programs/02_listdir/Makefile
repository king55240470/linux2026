# ---- listdir 的 Makefile：先编译出 .o，再链接成可执行文件 ----
CC      = gcc
CFLAGS  = -Wall -O2
TARGET  = listdir
OBJ     = listdir.o

$(TARGET): $(OBJ)                       # 第二步：链接，产出可执行文件
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJ)

$(OBJ): listdir.c                      # 第一步：只编译，产出中间文件 .o
	$(CC) $(CFLAGS) -c listdir.c

clean:                                  # 删除中间文件 .o 与可执行文件
	rm -f $(OBJ) $(TARGET)

.PHONY: clean
