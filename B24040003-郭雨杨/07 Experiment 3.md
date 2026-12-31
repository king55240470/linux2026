# 实验三：C 程序设计

姓名：郭雨杨　学号：B24040003　GitHub：jenmax-116

实验日期：2026 年 12 月 30 日　环境：macOS 26.6.2（Apple Silicon），Apple Clang 21.0.0，GNU Make 3.81

本实验分别编写程序显示文本、列出目录项、修改进程工作目录。以下命令在 [experiment3](experiment3/) 的临时副本中按顺序运行，`$` 表示命令提示符。[查看 PDF 版](output/pdf/B24040003-郭雨杨-实验三-C程序设计.pdf)

## 一、用 Makefile 分步编译和链接

三个程序各自包含一个 `main` 函数。[Makefile](experiment3/Makefile) 将每个源文件独立编译成同名 `.o` 文件，再分别链接成三个可执行文件。直接运行 `make` 可构建全部程序，也可用 `make show_file` 单独构建一个程序。

```makefile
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
```

规则中的 `$<` 表示第一个依赖文件，`$@` 表示当前目标。例如，编译器用 `-c` 生成 `show_file.o`，链接后得到 `show_file`。规则下的命令行以 Tab 开头。

```console
$ make
cc -std=c11 -Wall -Wextra -pedantic -c show_file.c -o show_file.o
cc  show_file.o -o show_file
cc -std=c11 -Wall -Wextra -pedantic -c list_dir.c -o list_dir.o
cc  list_dir.o -o list_dir
cc -std=c11 -Wall -Wextra -pedantic -c change_dir.c -o change_dir.o
cc  change_dir.o -o change_dir
$ ls *.o
change_dir.o
list_dir.o
show_file.o
$ ls show_file list_dir change_dir
change_dir
list_dir
show_file
```

编译和链接过程中没有警告。两次 `ls` 分别列出了三个目标文件和三个可执行文件。

---

## 二、用标准 I/O 库显示文本文件

[show_file.c](experiment3/show_file.c) 用 `fopen` 以只读方式打开文件，循环调用 `fgetc` 和 `putchar`。读取结束后调用 `ferror` 检查是否发生读取错误，最后用 `fclose` 关闭文件。

```c
int ch;
while ((ch = fgetc(fp)) != EOF) {
    if (putchar(ch) == EOF) {
        perror("putchar");
        fclose(fp);
        return 1;
    }
}
```

用 `int` 保存 `fgetc` 的返回值，可以区分有效的字节值和表示文件结束或读取出错的 `EOF`。测试文件名含有空格，第二行含中文且末尾没有换行。

```console
$ printf 'Hello, Linux!\n第二行没有换行符' > "test file.txt"
$ ./show_file "test file.txt" && echo
Hello, Linux!
第二行没有换行符
$ ./show_file "test file.txt" > result.txt
$ cmp "test file.txt" result.txt && echo "Same content"
Same content
$ ./show_file missing.txt
missing.txt: No such file or directory
```

第一次显示后用 `echo` 让终端换行。第二次将程序输出直接重定向到文件，`cmp` 逐字节比较通过，说明程序没有多加换行。输入不存在的路径时，程序报告了文件名和错误原因。

## 三、显示当前目录下的所有文件名

[list_dir.c](experiment3/list_dir.c) 用 `opendir(".")` 打开当前目录，反复调用 `readdir` 并逐行输出 `d_name`，最后调用 `closedir`。为避免文件系统返回顺序影响对比，将两组结果分别排序。

```console
$ mkdir demo
$ touch demo/a.txt demo/.hidden "demo/b c.txt"
$ mkdir demo/subdir
$ (cd demo && ../list_dir | LC_ALL=C sort)
.
..
.hidden
a.txt
b c.txt
subdir
$ (cd demo && ls -a1 | LC_ALL=C sort)
.
..
.hidden
a.txt
b c.txt
subdir
```

两组输出一致，均包含 `.`、`..`、隐藏文件、两个普通文本文件和子目录。带空格的 `b c.txt` 占一行。读取目录时先将 `errno` 清零，以便在 `readdir` 返回空指针时区分正常结束和读取出错。

---

## 四、改变当前进程的工作目录

[change_dir.c](experiment3/change_dir.c) 先用 `getcwd` 取得当前目录，再用 `chdir` 进入参数指定的目录，最后再次调用 `getcwd`。程序运行前后分别在 Shell 中执行 `pwd` 作为对照。

```c
if (chdir(argv[1]) == -1) {
    perror(argv[1]);
    return 1;
}
if (getcwd(path, sizeof path) == NULL) {
    perror("getcwd");
    return 1;
}
printf("After: %s\n", path);
```

```console
$ pwd
/private/tmp/linux-ym4o8myn/experiment3
$ ./change_dir demo
Before: /private/tmp/linux-ym4o8myn/experiment3
After: /private/tmp/linux-ym4o8myn/experiment3/demo
$ pwd
/private/tmp/linux-ym4o8myn/experiment3
```

程序内的路径从 `experiment3` 变为 `experiment3/demo`，两次 `pwd` 却相同。Shell 启动程序时，子进程继承父进程的工作目录。此后 `chdir` 只改变调用进程的目录，所以程序退出后，Shell 仍在原目录中。

## 五、清理中间文件

执行 `make clean` 后，先查找残留的目标文件，再列出可执行文件并重新读取测试文本。

```console
$ make clean
rm -f show_file.o list_dir.o change_dir.o
$ find . -name '*.o' -print
$ ls show_file list_dir change_dir
change_dir
list_dir
show_file
$ ./show_file "test file.txt" && echo
Hello, Linux!
第二行没有换行符
```

`find` 没有输出，三个程序都还在，`show_file` 仍可正常显示原文。因此只需要清除编译中间文件时，使用 `make clean` 即可。

```console
$ make distclean
rm -f show_file.o list_dir.o change_dir.o
rm -f show_file list_dir change_dir
```

如果还要删除可执行文件，可以运行额外提供的 `make distclean`。这两个目标都保留源文件和 Makefile。

## 六、实验总结

用 `cmp` 检查输出是否逐字节一致，用 `ls -a1` 核对目录项，再用两次 `pwd` 区分 Shell 和子进程的工作目录。分步构建后还可以单独删除目标文件，直接验证可执行文件是否仍能运行。
