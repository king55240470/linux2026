# Linux 实验报告

## 一、基本信息

| 项目 | 内容 |
| --- | --- |
| 实验名称 | Experiment 3：C 程序设计实验 |
| 学号 | B24040627 |
| 实验日期 | 2026/12/2 |
| 实验环境 | Ubuntu 26.04.1 LTS |
| 指导教师 | 王磊 |

---

## 二、实验目的

1. 进一步巩固 C 程序设计语言基本语法；
2. 加深对所学知识的理解；
3. 掌握 Linux 下 C 程序"编译 → 链接"的分步过程，以及用 `make` 工具自动化构建的方法。

---

## 三、实验要求

- 编写 C 程序，采用标准 I/O 库显示文本文件的内容；
- 编写 C 程序，显示当前目录下的所有文件名；
- 编写 C 程序，改变当前进程的工作目录；
- 三个程序的编译与链接均用 `make` 工具实现，要求先生成 `.o` 目标文件，再生成可执行文件；
- `makefile` 中需具备删除中间文件（`.o`）的功能。

---

## 四、实验步骤与结果

### 4.0 实验准备

在用户主目录下建立实验目录，三个程序各占一个 `.c` 源文件，共用同一个 `Makefile`：

```text
~/exp3
├── cat_text.c        # 任务 1：显示文本文件内容
├── list_dir.c        # 任务 2：显示当前目录下所有文件名
├── chdir_demo.c      # 任务 3：改变当前进程的工作目录
└── Makefile          # 统一的编译、链接与清理规则
```

**结果**：

![image-20261202164303896](C:/Users/agdz/AppData/Roaming/Typora/typora-user-images/image-20261202164303896.png)

---

### 4.1 显示文本文件的内容（cat_text）

#### （1）设计思路

程序通过命令行参数接收文件名，用 `fopen` 以只读方式打开，再用 `fgets` / `fputs` 循环把文件内容按行送到标准输出，最后 `fclose` 关闭文件。若参数个数不对或打开失败，用 `perror` 输出错误原因并以非 0 状态退出。

#### （2）源程序 `cat_text.c`

```c
#include <stdio.h>
#include <stdlib.h>

#define BUFSIZE 512

int main(int argc, char *argv[])
{
    FILE *fp;
    char buf[BUFSIZE];

    if (argc != 2) {
        fprintf(stderr, "用法: %s <文件名>\n", argv[0]);
        return EXIT_FAILURE;
    }

    if ((fp = fopen(argv[1], "r")) == NULL) {
        perror("fopen");
        return EXIT_FAILURE;
    }

    while (fgets(buf, BUFSIZE, fp) != NULL)
        fputs(buf, stdout);

    if (ferror(fp)) {
        perror("fgets");
        fclose(fp);
        return EXIT_FAILURE;
    }

    fclose(fp);
    return EXIT_SUCCESS;
}
```

#### （3）Makefile 中对应的规则

先由 `cat_text.c` 生成 `cat_text.o`，再由 `cat_text.o` 链接成可执行文件 `cat_text`（完整 Makefile 见 4.4）：

```make
cat_text: cat_text.o
	$(CC) $(CFLAGS) -o $@ $^

%.o: %.c
	$(CC) $(CFLAGS) -c -o $@ $<
```

#### （4）编译与运行

```bash
make cat_text                   
./cat_text /etc/hostname        
```

`make` 的输出依次体现了"先编译成 `.o`、再链接成可执行文件"两步：

```text
gcc -Wall -O2 -c -o cat_text.o cat_text.c
gcc -Wall -O2 -o cat_text cat_text.o
```

#### （5）运行结果

![image-20261202164559869](C:/Users/agdz/AppData/Roaming/Typora/typora-user-images/image-20261202164559869.png)

---

### 4.2 显示当前目录下的所有文件名（list_dir）

#### （1）设计思路

用 `opendir(".")` 打开当前目录，`readdir` 循环取出每个目录项 `struct dirent`，其中 `d_name` 即为文件名。为让输出更有信息量，再用 `stat` 取得文件状态，用 `S_ISDIR` 判断是目录还是普通文件，并显示文件大小；同时跳过 `.` 与 `..` 两个特殊目录项，最后 `closedir` 关闭目录流。

#### （2）源程序 `list_dir.c`

```c
#include <stdio.h>
#include <stdlib.h>
#include <dirent.h>
#include <sys/stat.h>

int main(void)
{
    DIR *dp;
    struct dirent *entry;
    struct stat st;
    int count = 0;

    if ((dp = opendir(".")) == NULL) {
        perror("opendir");
        return EXIT_FAILURE;
    }

    printf("类型  大小(字节)  文件名\n");

    while ((entry = readdir(dp)) != NULL) {
        if (entry->d_name[0] == '.' &&
            (entry->d_name[1] == '\0' ||
             (entry->d_name[1] == '.' && entry->d_name[2] == '\0')))
            continue;

        if (stat(entry->d_name, &st) == -1)
            continue;

        printf("%c     %10ld  %s\n",
               S_ISDIR(st.st_mode) ? 'd' : '-',
               (long)st.st_size,
               entry->d_name);
        count++;
    }

    closedir(dp);
    printf("-- 共 %d 个目录项 --\n", count);
    return EXIT_SUCCESS;
}
```

#### （3）Makefile 中对应的规则

```make
list_dir: list_dir.o
	$(CC) $(CFLAGS) -o $@ $^

%.o: %.c
	$(CC) $(CFLAGS) -c -o $@ $<
```

#### （4）编译与运行

```bash
make list_dir         
./list_dir           
```

```text
gcc -Wall -O2 -c -o list_dir.o list_dir.c
gcc -Wall -O2 -o list_dir list_dir.o
```

#### （5）运行结果

![image-20261202164646818](C:/Users/agdz/AppData/Roaming/Typora/typora-user-images/image-20261202164646818.png)

---

### 4.3 改变当前进程的工作目录（chdir_demo）

#### （1）设计思路

用 `getcwd` 先取得并打印切换前的工作目录，调用 `chdir` 把当前进程的工作目录改为命令行参数指定的路径，再次用 `getcwd` 打印切换后的目录以便对比。`chdir` 只影响本进程（及其子进程），不会改变父 shell 的当前目录，这一点可由运行结束后 `pwd` 仍然不变来验证。

#### （2）源程序 `chdir_demo.c`

```c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <limits.h>

int main(int argc, char *argv[])
{
    char cwd[PATH_MAX];

    if (argc != 2) {
        fprintf(stderr, "用法: %s <目录路径>\n", argv[0]);
        return EXIT_FAILURE;
    }

    if (getcwd(cwd, sizeof(cwd)) != NULL)
        printf("切换前工作目录: %s\n", cwd);

    if (chdir(argv[1]) == -1) {
        perror("chdir");
        return EXIT_FAILURE;
    }

    if (getcwd(cwd, sizeof(cwd)) == NULL) {
        perror("getcwd");
        return EXIT_FAILURE;
    }
    printf("切换后工作目录: %s\n", cwd);

    return EXIT_SUCCESS;
}
```

#### （3）Makefile 中对应的规则

```make
chdir_demo: chdir_demo.o
	$(CC) $(CFLAGS) -o $@ $^

%.o: %.c
	$(CC) $(CFLAGS) -c -o $@ $<
```

#### （4）编译与运行

```bash
make chdir_demo          
./chdir_demo /tmp       
pwd                     
```

```text
gcc -Wall -O2 -c -o chdir_demo.o chdir_demo.c
gcc -Wall -O2 -o chdir_demo chdir_demo.o
```

#### （5）运行结果

![image-20261202164747955](C:/Users/agdz/AppData/Roaming/Typora/typora-user-images/image-20261202164747955.png)

---

### 4.4 Makefile 的设计

#### （1）完整的 Makefile

```make
# Makefile --- 实验三 C 程序设计实验
# 先由 .c 生成 .o，再由 .o 链接成可执行文件

CC      = gcc
CFLAGS  = -Wall -O2
TARGETS = cat_text list_dir chdir_demo

all: $(TARGETS)

# 1. 显示文本文件内容
cat_text: cat_text.o
	$(CC) $(CFLAGS) -o $@ $^

# 2. 显示当前目录下的所有文件名
list_dir: list_dir.o
	$(CC) $(CFLAGS) -o $@ $^

# 3. 改变当前进程的工作目录
chdir_demo: chdir_demo.o
	$(CC) $(CFLAGS) -o $@ $^

# 模式规则: 由 .c 编译生成 .o（只编译不链接）
%.o: %.c
	$(CC) $(CFLAGS) -c -o $@ $<

# 删除中间文件 .o 与可执行文件
clean:
	rm -f *.o $(TARGETS)

# 只删除中间文件 .o
clean-obj:
	rm -f *.o

.PHONY: all clean clean-obj
```

#### （2）规则说明

| 部分 | 作用 |
| --- | --- |
| `CC`、`CFLAGS` | 宏定义（变量），集中管理编译器与编译选项，修改时只需改一处 |
| `all: $(TARGETS)` | 默认目标，执行 `make` 即构建全部三个程序 |
| `cat_text: cat_text.o` | 目标 : 依赖，用 `$(CC) -o $@ $^` 把 `.o` 链接成可执行文件 |
| `%.o: %.c` | 模式规则，用 `-c` 只编译不链接，实现"先生成 `.o`"的要求 |
| `$@` / `$^` / `$<` | 自动变量，分别为目标名、全部依赖、第一个依赖 |
| `clean` | 删除中间文件 `.o` 和可执行文件，满足"删除中间文件"的要求 |
| `clean-obj` | 只删除 `.o`，保留可执行文件 |
| `.PHONY` | 声明伪目标，避免与同名文件冲突 |

#### （3）构建全部程序

```bash
make clean           # 先清掉已有目标，保证能完整看到构建过程
make                 # 等价于 make all
```

```text
gcc -Wall -O2 -c -o cat_text.o cat_text.c
gcc -Wall -O2 -o cat_text cat_text.o
gcc -Wall -O2 -c -o list_dir.o list_dir.c
gcc -Wall -O2 -o list_dir list_dir.o
gcc -Wall -O2 -c -o chdir_demo.o chdir_demo.c
gcc -Wall -O2 -o chdir_demo chdir_demo.o
```

#### （4）删除中间文件

```bash
ls                   # 可以看到 *.o、可执行文件
make clean           # 删除 *.o 和可执行文件
ls                   # 只剩 .c 源文件和 Makefile
make clean-obj       # 仅删除中间文件 *.o
```

#### （5）运行结果

![image-20261202165045941](C:/Users/agdz/AppData/Roaming/Typora/typora-user-images/image-20261202165045941.png)

![image-20261202165130667](C:/Users/agdz/AppData/Roaming/Typora/typora-user-images/image-20261202165130667.png)

---

## 五、实验总结

- 三个程序分别用到了标准 I/O（`fopen`/`fgets`/`fputs`/`fclose`）、目录操作（`opendir`/`readdir`/`closedir`）、进程环境（`chdir`/`getcwd`）三组系统调用与库函数，加深了对"库函数最终都落到系统调用"这一层次关系的理解。
- `make` 的核心是"目标 : 依赖"加命令行，靠文件时间戳判断是否需要重建；把 `.c → .o → 可执行文件` 拆成两条规则，正是题目要求的分步编译与链接过程，也便于大型工程中只重编译改动过的模块。
- 执行 `make` 时若提示"对 all 无需做任何事"，说明目标文件已是最新，属于正常现象而非报错；调试或重新演示构建过程时用 `make clean` 或 `make -B` 强制重建。
- Makefile 的命令行必须用 Tab 缩进；用 `$@`、`$^`、`$<` 等自动变量可以让规则更简洁通用。
- `chdir` 只改变当前进程的工作目录，不会影响父 shell，这与 `cd` 内建命令的效果不同——`cd` 是在 shell 进程内部完成的。
- `perror` 能自动把 `errno` 翻译成可读的错误说明，配合非 0 退出码，是命令行程序汇报错误的规范做法。

---
