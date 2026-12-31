CC = cc
CFLAGS = -std=c11 -Wall -Wextra -pedantic
PROGRAMS = show_file list_dir change_dir
OBJECTS = $(addsuffix .o,$(PROGRAMS))

.PHONY: all clean distclean
all: $(PROGRAMS)

# 编译：源文件生成目标文件
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# 链接：每个目标文件分别生成可执行文件
$(PROGRAMS): %: %.o
	$(CC) $(LDFLAGS) $< -o $@

clean:
	rm -f $(OBJECTS)

distclean: clean
	rm -f $(PROGRAMS)
