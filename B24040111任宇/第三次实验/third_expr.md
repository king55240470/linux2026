# 这是我的第三次实验
---
## [实验文档](./实验三.pdf)

这次的实验是 Linux 下的 C 程序设计与 `make` 构建练习，包含三个子实验（每个子实验均要求先编译生成 `.o` 目标文件，再链接生成可执行文件，并在 `Makefile` 中支持删除 `.o` 中间文件）：
1. 采用标准 I/O 库显示文本文件的内容（对应 `workspace/exp1`）。
2. 显示当前目录下的所有文件名（对应 `workspace/exp2`）。
3. 改变当前进程的工作目录（对应 `workspace/exp3`；由于子进程调用 `chdir()` 不会改变父 Shell 的当前目录，程序内通过 `getcwd()` 在切换前后分别输出工作目录以验证效果）。

---
具体代码为：

### 子实验一：标准 I/O 读取文本文件（`workspace/exp1`）

`show_file.c`：

```c
#include <stdio.h>
#include <stdlib.h>

/**
 * Display the contents of a text file using the C standard I/O library.
 * Uses argv[1] if provided, otherwise falls back to "sample.txt".
 */
int main(int argc, char *argv[]) {
    if (argc > 2) {
        fprintf(stderr, "Usage: %s [filepath]\n", argv[0]);
        return EXIT_FAILURE;
    }

    const char *path = (argc == 2) ? argv[1] : "sample.txt";
    FILE *fp = fopen(path, "r");
    if (fp == NULL) {
        perror(path);
        return EXIT_FAILURE;
    }

    int ch;
    while ((ch = fgetc(fp)) != EOF) {
        if (putchar(ch) == EOF) {
            perror("putchar");
            fclose(fp);
            return EXIT_FAILURE;
        }
    }

    if (ferror(fp)) {
        perror(path);
        fclose(fp);
        return EXIT_FAILURE;
    }

    if (fclose(fp) != 0) {
        perror(path);
        return EXIT_FAILURE;
    }

    return EXIT_SUCCESS;
}
```

测试文本 `sample.txt`：

```text
Linux 实验三：C 程序设计实验
Sub-experiment 1: Standard I/O File Reader
Hello, NJUPT!
```

`Makefile`：

```makefile
CC := gcc
CFLAGS := -Wall -Wextra -g

TARGET := show_file
OBJS := show_file.o

.PHONY: all clean distclean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(TARGET)

show_file.o: show_file.c
	$(CC) $(CFLAGS) -c show_file.c -o show_file.o

clean:
	rm -f $(OBJS)

distclean:
	rm -f $(OBJS) $(TARGET)
```

编译、运行与清理命令：

```bash
cd workspace/exp1
make
ls -l
./show_file sample.txt
make clean
ls -l
```

### 子实验二：显示当前目录下的所有文件名（`workspace/exp2`）

`list_dir.c`：

```c
#include <dirent.h>
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>

/**
 * List all entry names in the current working directory.
 */
int main(void) {
    DIR *dir = opendir(".");
    if (dir == NULL) {
        perror("opendir");
        return EXIT_FAILURE;
    }

    struct dirent *entry;
    while (1) {
        errno = 0;
        entry = readdir(dir);
        if (entry == NULL) {
            if (errno != 0) {
                perror("readdir");
                closedir(dir);
                return EXIT_FAILURE;
            }
            break;
        }
        printf("%s\n", entry->d_name);
    }

    if (closedir(dir) != 0) {
        perror("closedir");
        return EXIT_FAILURE;
    }

    return EXIT_SUCCESS;
}
```

`Makefile`：

```makefile
CC := gcc
CFLAGS := -Wall -Wextra -g

TARGET := list_dir
OBJS := list_dir.o

.PHONY: all clean distclean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(TARGET)

list_dir.o: list_dir.c
	$(CC) $(CFLAGS) -c list_dir.c -o list_dir.o

clean:
	rm -f $(OBJS)

distclean:
	rm -f $(OBJS) $(TARGET)
```

编译、运行与清理命令：

```bash
cd workspace/exp2
make
ls -l
./list_dir
make clean
ls -l
```

### 子实验三：改变当前进程的工作目录（`workspace/exp3`）

`change_dir.c`：

```c
#include <limits.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

#ifndef PATH_MAX
#define PATH_MAX 4096
#endif

/**
 * Change the working directory of the current process and verify via getcwd().
 * Uses argv[1] if provided, otherwise defaults to "..".
 */
int main(int argc, char *argv[]) {
    if (argc > 2) {
        fprintf(stderr, "Usage: %s [target_dir]\n", argv[0]);
        return EXIT_FAILURE;
    }

    char cwd[PATH_MAX];
    if (getcwd(cwd, sizeof(cwd)) == NULL) {
        perror("getcwd");
        return EXIT_FAILURE;
    }
    printf("Before chdir: %s\n", cwd);

    const char *target = (argc == 2) ? argv[1] : "..";
    if (chdir(target) != 0) {
        perror(target);
        return EXIT_FAILURE;
    }

    if (getcwd(cwd, sizeof(cwd)) == NULL) {
        perror("getcwd");
        return EXIT_FAILURE;
    }
    printf("After chdir: %s\n", cwd);

    return EXIT_SUCCESS;
}
```

`Makefile`：

```makefile
CC := gcc
CFLAGS := -Wall -Wextra -g

TARGET := change_dir
OBJS := change_dir.o

.PHONY: all clean distclean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(TARGET)

change_dir.o: change_dir.c
	$(CC) $(CFLAGS) -c change_dir.c -o change_dir.o

clean:
	rm -f $(OBJS)

distclean:
	rm -f $(OBJS) $(TARGET)
```

编译、运行与清理命令：

```bash
cd workspace/exp3
make
ls -l
./change_dir
make clean
ls -l
```

---
效果图为：

子实验一：`make` 先生成 `show_file.o` 再链接成 `show_file`，运行输出 `sample.txt` 文本内容，随后 `make clean` 删除 `show_file.o`。

![子实验一](./pic1.png)

子实验二：`make` 先生成 `list_dir.o` 再链接成 `list_dir`，运行输出当前目录下所有文件名（含 `.` 和 `..`），随后 `make clean` 删除 `list_dir.o`。

![子实验二](./pic2.png)

子实验三：`make` 先生成 `change_dir.o` 再链接成 `change_dir`，运行打印 `chdir` 前后的进程工作目录对比，随后 `make clean` 删除 `change_dir.o`。

![子实验三](./pic3.png)
