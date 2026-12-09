# Experiment 3: C 程序设计

| 项目 | 内容 |
|------|------|
| 姓名 | 卞晨蕾 |
| 学号 | B24040401 |
| 日期 | 2026-12-02 |

---

## 1. Objective

进一步巩固 C 程序设计语言基本语法，加深对所学知识的理解，掌握标准 I/O 文件读写、目录遍历与进程工作目录操作的编程方法，并学会用 make 工具组织编译与链接过程。

## 2. Requirement

- 会用标准 I/O 库读写文本文件
- 会遍历目录、读取目录项
- 会改变当前进程的工作目录
- 掌握 makefile 的编写：先产生 .o 文件，再产生可执行文件，并具备删除中间文件（.o）的功能

**实验环境：** Ubuntu 24.04（VMware 虚拟机），gcc，GNU make

---

## 3. Experiment Step

三个程序分别放在 `~/ex3/mycat`、`~/ex3/myls`、`~/ex3/mycd` 三个目录中，每个目录由「源文件 + Makefile」构成，Makefile 结构统一：

```makefile
CC      = gcc
CFLAGS  = -Wall -O2
TARGET  = 程序名
OBJ     = 程序名.o

$(TARGET): $(OBJ)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJ)

程序名.o: 程序名.c
	$(CC) $(CFLAGS) -c 程序名.c

clean:
	rm -f $(OBJ)

.PHONY: clean
```

其中 `$(TARGET): $(OBJ)` 完成链接，`程序名.o: 程序名.c` 完成只编译不链接，因此 `make` 会先产生 .o 再产生可执行文件；`clean` 只删除中间文件 .o，保留可执行文件。

### (1) 用标准 I/O 库显示文本文件内容

编写 `mycat.c`，以命令行参数给出文件名，用 `fopen` 打开、`fread` 分块读取、`fwrite` 输出到标准输出，并处理参数个数错误与文件打开失败：

```c
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
    FILE *fp;
    char buf[1024];
    size_t n;

    if (argc != 2) {
        fprintf(stderr, "用法: %s <文件名>\n", argv[0]);
        return 1;
    }

    fp = fopen(argv[1], "r");
    if (fp == NULL) {
        perror("fopen");
        return 1;
    }

    while ((n = fread(buf, 1, sizeof(buf), fp)) > 0) {
        fwrite(buf, 1, n, stdout);
    }

    fclose(fp);
    return 0;
}
```

编译与运行：

```bash
$ cd ~/ex3/mycat
$ gedit mycat.c
$ gedit Makefile
$ make mycat.o      # 只编译，产生 mycat.o
$ ls
Makefile  mycat.c  mycat.o
$ make              # 链接，产生可执行文件 mycat
$ ls
Makefile  mycat  mycat.c  mycat.o
$ echo "hello njupt, this is experiment 3" > test.txt
$ ./mycat test.txt
hello njupt, this is experiment 3
$ make clean        # 删除中间文件
$ ls
Makefile  mycat  mycat.c  test.txt
```

可以看到 `make mycat.o` 只生成中间文件 .o，`make` 才链接出可执行文件；`make clean` 执行后 mycat.o 被删除，而可执行文件 mycat 保留。

实验截图：

![mycat.c 源程序](截图/联想截图_20261202163028.png)

![mycat 的 Makefile](截图/联想截图_20261202163119.png)

![mycat 编译、运行与清理过程](截图/联想截图_20261202163226.png)

### (2) 显示当前目录下的所有文件名

编写 `myls.c`，用 `opendir(".")` 打开当前目录，`readdir` 循环读取目录项，跳过 `.` 与 `..` 两个特殊目录后逐个打印文件名，最后 `closedir` 关闭目录流：

```c
#include <stdio.h>
#include <dirent.h>

int main(void)
{
    DIR *dir;
    struct dirent *entry;

    dir = opendir(".");
    if (dir == NULL) {
        perror("opendir");
        return 1;
    }

    while ((entry = readdir(dir)) != NULL) {
        /* 跳过 . 和 .. */
        if (entry->d_name[0] == '.' &&
            (entry->d_name[1] == '\0' ||
             (entry->d_name[1] == '.' && entry->d_name[2] == '\0')))
            continue;

        printf("%s\n", entry->d_name);
    }

    closedir(dir);
    return 0;
}
```

编译与运行：

```bash
$ cd ~/ex3/myls
$ gedit myls.c
$ gedit Makefile
$ make myls.o
$ ls
Makefile  myls.c  myls.o
$ make
$ ls
Makefile  myls  myls.c  myls.o
$ ./myls
myls.c
myls
myls.o
Makefile
$ make clean
$ ls
Makefile  myls  myls.c
```

`./myls` 的输出与该目录下的 `ls` 内容一致，但不包含 `.` 和 `..`，说明程序是对目录流逐项读取并做了过滤，而不是调用外部命令。

实验截图：

![myls.c 源程序](截图/联想截图_20261202163813.png)

![myls 的 Makefile](截图/联想截图_20261202163838.png)

![myls 编译、运行与清理过程](截图/联想截图_20261202163938.png)

### (3) 改变当前进程的工作目录

编写 `mycd.c`，先用 `getcwd` 打印切换前的目录，再调用 `chdir` 切换，然后再次 `getcwd` 打印切换后的目录；若目标目录不存在，`chdir` 返回 -1 并由 `perror` 输出错误原因：

```c
#include <stdio.h>
#include <unistd.h>

int main(int argc, char *argv[])
{
    char buf[1024];

    if (argc != 2) {
        fprintf(stderr, "用法: %s <目标目录>\n", argv[0]);
        return 1;
    }

    if (getcwd(buf, sizeof(buf)) != NULL)
        printf("切换前的工作目录: %s\n", buf);

    if (chdir(argv[1]) != 0) {
        perror("chdir");
        return 1;
    }

    if (getcwd(buf, sizeof(buf)) != NULL)
        printf("切换后的工作目录: %s\n", buf);
    else
        perror("getcwd");

    return 0;
}
```

编译与运行：

```bash
$ cd ~/ex3/mycd
$ gedit mycd.c
$ gedit Makefile
$ make mycd.o
$ ls
Makefile  mycd.c  mycd.o
$ make
$ ls
Makefile  mycd  mycd.c  mycd.o
$ ./mycd /tmp
切换前的工作目录: /home/angeristy/ex3/mycd
切换后的工作目录: /tmp
$ ./mycd /nonexist
切换前的工作目录: /home/angeristy/ex3/mycd
chdir: No such file or directory
$ make clean
$ ls
Makefile  mycd  mycd.c
```

可以看出：目录切换成功后程序打印出的路径确实变为 `/tmp`；目标目录不存在时 `chdir` 失败并给出系统错误信息。需要说明的是，`chdir` 修改的只是**该进程自身**的当前工作目录，进程退出后 shell 的工作目录并不改变，这也正是 `cd` 必须实现为 shell 内建命令、而不能做成外部可执行程序的原因。

实验截图：

![mycd.c 源程序](截图/联想截图_20261202164134.png)

![mycd 的 Makefile](截图/联想截图_20261202164200.png)

![mycd 编译、运行与清理过程](截图/联想截图_20261202164300.png)

---

## 4. 实验总结

1. 标准 I/O 库用 `fopen`／`fread`／`fwrite`／`fclose` 完成文件读写，按块读取可以处理任意大小的文件，不必预先知道文件长度。
2. 目录遍历依靠 `opendir`／`readdir`／`closedir` 三个函数，读出的目录项中始终包含 `.` 和 `..`，需要自行过滤；`struct dirent` 的 `d_name` 字段即文件名。
3. `chdir` 改变的是进程自己的工作目录，用 `getcwd` 可以读出当前目录；进程结束后该修改随之消失，这就是 `cd` 必须是 shell 内建命令的原因。
4. make 工具的价值在于按依赖关系增量编译：`make mycat.o` 只编译不链接，`make` 才链接出可执行文件，修改源文件后再次 make 只会重编受影响的部分。`clean` 目标配合 `.PHONY` 声明，可用来删除中间文件 .o，保持目录整洁。
5. 实践中的易错点：Makefile 中命令行必须以 **Tab** 开头，用空格会报 `missing separator`；链接时若提示缺少 `main`，通常是 `-c` 与 `-o` 参数用错，需要区分「编译」与「链接」两个阶段。
