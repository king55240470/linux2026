/*
 * 实验三 任务(3)
 * 改变当前进程的工作目录
 * 用法：./changedir <目标目录>
 */
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

#define BUF_SIZE 1024

int main(int argc, char *argv[])
{
    char buf[BUF_SIZE];

    if (argc != 2) {
        fprintf(stderr, "Usage: %s <directory>\n", argv[0]);
        exit(1);
    }

    /* 打印改变前的工作目录 */
    if (getcwd(buf, sizeof(buf)) != NULL) {
        printf("Before chdir, current working directory: %s\n", buf);
    }

    /* 调用 chdir 改变当前进程的工作目录 */
    if (chdir(argv[1]) == -1) {
        perror("chdir");
        exit(1);
    }

    /* 打印改变后的工作目录进行验证 */
    if (getcwd(buf, sizeof(buf)) != NULL) {
        printf("After chdir, current working directory: %s\n", buf);
    }

    return 0;
}
