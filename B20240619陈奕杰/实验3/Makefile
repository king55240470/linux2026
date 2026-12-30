CC = gcc
CFLAGS = -std=c11 -Wall -Wextra
PROGRAMS = showfile listdir changedir

.PHONY: all clean
all: $(PROGRAMS)

# 链接：每个可执行文件依赖同名的 .o 文件
$(PROGRAMS): %: %.o
	$(CC) $< -o $@

# 编译：-c 只生成目标文件，不进行链接
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# 仅删除本实验的中间文件，保留可执行文件
clean:
	rm -f showfile.o listdir.o changedir.o
