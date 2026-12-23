# 实验三 C 程序设计实验

- 班级学号：B24040516　姓名：李鑫帮
- 环境：Ubuntu 22.04 LTS，GCC 11.4，GNU Make

## 一、实验目的

进一步巩固 C 语言基本语法，掌握标准 I/O、目录操作和进程工作目录等系统调用，以及使用 make 和 Makefile 完成“先编译 .o、再链接可执行文件”的构建流程。

## 二、程序说明

### （1）显示文本文件内容 — `filecat.c`

使用 `fopen` 以只读方式打开命令行参数指定的文件，用 `fgetc` 逐字节读入并 `putchar` 输出，最后关闭文件；打不开时用 `perror` 输出原因并返回非 0。

### （2）显示当前目录所有文件名 — `listdir.c`

使用 `opendir(".")` 打开当前目录，`readdir` 逐个读取目录项并用 `printf("%s\n", entry->d_name)` 输出，最后 `closedir`。

### （3）改变当前进程工作目录 — `chdir.c`

使用 `chdir(argv[1])` 切换当前进程的工作目录，再用 `getcwd` 获取并打印当前工作目录，验证切换成功。缓冲区使用固定长度的 `char cwd[4096]`（在 `-std=c99` 严格模式下不依赖 `PATH_MAX`）。

## 三、Makefile

`Makefile` 为三个程序分别定义了目标，并包含模式规则与 `clean`：

```make
CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -O2

all: filecat listdir chdir

filecat: filecat.o
	$(CC) $(CFLAGS) -o $@ $<

listdir: listdir.o
	$(CC) $(CFLAGS) -o $@ $<

chdir: chdir.o
	$(CC) $(CFLAGS) -o $@ $<

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f *.o filecat listdir chdir

.PHONY: all clean
```

`make` 先生成各 `.o` 文件，再链接为可执行文件；`make clean` 删除中间文件 `.o` 和可执行文件。

## 四、运行结果

```
$ make
gcc -Wall -Wextra -std=c99 -O2 -c filecat.c -o filecat.o
gcc -Wall -Wextra -std=c99 -O2 -o filecat filecat.o
gcc -Wall -Wextra -std=c99 -O2 -c listdir.c -o listdir.o
gcc -Wall -Wextra -std=c99 -O2 -o listdir listdir.o
gcc -Wall -Wextra -std=c99 -O2 -c chdir.c -o chdir.o
gcc -Wall -Wextra -std=c99 -O2 -o chdir chdir.o

$ ./filecat ../实验一/exp1.sh | head -3
#!/bin/bash
# ...
set -u

$ ./listdir | head -5
output.txt
chdir.c
Makefile
filecat
.

$ ./chdir /tmp/dsh_test
Current working directory: /tmp/dsh_test
```

![实验三运行结果](images/exp3_run.png)

## 五、实验小结

通过本实验掌握了 C 语言文件 I/O、目录操作与工作目录切换，以及 Makefile 的基本写法：目标依赖、模式规则、`.PHONY` 和 clean 目标。编译过程中遇到 `PATH_MAX` 在 `-std=c99` 下未定义的问题，改用固定长度缓冲区解决；同时使用 `-Wall -Wextra` 检查并消除了警告。
