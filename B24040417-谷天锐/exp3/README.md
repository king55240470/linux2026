# 实验三　C 程序设计与 Make

谷天锐 · B24040417

## 1. 编译与链接

在本目录执行 `make`。[Makefile](Makefile) 的默认目标构建三个可执行文件。每个目标先由 GCC 带 `-c` 生成同名目标文件，随后链接。以文本显示程序为例，实际命令如下。

```sh
gcc -std=c11 -Wall -Wextra -Wpedantic -O2 -c show.c -o show.o
gcc show.o -o show
```

完整的编译、运行和清理记录见 [results.txt](results.txt)。

## 2. 标准 I/O 显示文本

[show.c](show.c) 用 fopen 打开文件，以 int 保存 fgetc 的结果，逐字符调用 putchar，直到 EOF。结束时检查 ferror，区分正常结束和读取错误。

```bash
printf 'B24040417 谷天锐\nhello world\n' > sample.txt
./show sample.txt
cmp <(./show sample.txt) sample.txt
```

输出两行文字，中文姓名完整显示。Bash 中的 cmp 逐字节比较成功。执行 `./show missing` 时，程序输出 No such file or directory 并返回非零状态。

## 3. 列出当前目录

[list.c](list.c) 用 opendir 打开当前目录，循环调用 readdir 读取目录项名称，最后用 closedir 释放目录流。

```bash
touch .hidden
./list | sort
```

实测结果包含 `.`、`..`、`.hidden`、Makefile、三个源文件、三个目标文件、三个可执行文件及 sample.txt。排序由外部 sort 完成，程序保留目录返回的原始顺序和隐藏项。

## 4. 改变当前进程的工作目录

[change.c](change.c) 在调用 chdir 前后各用一次 getcwd 获取绝对路径，退出前释放路径缓冲区。

```bash
mkdir sub
./change sub
pwd
```

| 观察点 | 本次输出 |
| --- | --- |
| 调用前 | /tmp/tmp.O2KWNWnVb0/exp3 |
| 调用后 | /tmp/tmp.O2KWNWnVb0/exp3/sub |
| 程序退出后，父 Shell 执行 pwd | /tmp/tmp.O2KWNWnVb0/exp3 |

子进程进入了 sub，父 Shell 仍在原目录。传入不存在的目录时，程序报告错误并返回非零状态。这也解释了为什么要改变当前 Shell 的目录，需要由 Shell 自身执行 cd。

## 5. 清理验证

运行 `make clean` 后，show.o、list.o、change.o 全部消失，三个可执行程序仍在目录中。额外提供的 `make distclean` 可同时移除构建产物。两种清理方式均保留源文件和 Makefile。
