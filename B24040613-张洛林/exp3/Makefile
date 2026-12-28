# Makefile -- 实验三 三个 C 程序的编译链接
# 每个程序都是: .c --(编译)--> .o --(链接)--> 可执行文件

CC      = gcc
CFLAGS  = -Wall -O2 -g
TARGETS = catfile listdir changedir
OBJS    = catfile.o listdir.o changedir.o

# 默认目标: 生成全部可执行文件
all: $(TARGETS)

# 链接规则: .o -> 可执行文件
catfile: catfile.o
	$(CC) $(CFLAGS) -o $@ $^

listdir: listdir.o
	$(CC) $(CFLAGS) -o $@ $^

changedir: changedir.o
	$(CC) $(CFLAGS) -o $@ $^

# 编译规则: .c -> .o (-c 只编译不链接)
%.o: %.c
	$(CC) $(CFLAGS) -c -o $@ $<

# 删除中间文件 .o, 保留可执行文件
clean:
	rm -f $(OBJS)

# 彻底清理: 连可执行文件一起删除
distclean: clean
	rm -f $(TARGETS)

.PHONY: all clean distclean
