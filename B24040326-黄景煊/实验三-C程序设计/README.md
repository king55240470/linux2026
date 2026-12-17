# 实验三 C 程序设计

> 学号：B24040326　姓名：黄景煊

## 任务清单

| 目录 | 源文件 | 功能 |
|------|--------|------|
| `task1_mycat` | `mycat.c` | 采用标准 I/O 库显示文本文件内容（简易 cat） |
| `task2_listfiles` | `listfiles.c` | 显示当前目录下的所有文件名 |
| `task3_chdir` | `changedir.c` | 改变当前进程的工作目录 |

每个目录下都配有 `Makefile`，**先编译产生 `.o` 中间文件，再链接产生可执行文件**，并提供 `clean` 目标删除中间文件 `.o`。

## 编译与运行

```bash
# 以任务 1 为例，其余两个任务操作相同
cd task1_mycat

make            # 先产生 mycat.o，再链接产生可执行文件 mycat
./mycat test.txt

make clean      # 删除中间文件 mycat.o
```

任务 2、任务 3 的运行方式：

```bash
cd task2_listfiles && make && ./listfiles

cd task3_chdir && make && ./changedir /tmp
```
