/*
 * mychdir.c —— 改变当前进程的工作目录
 * 用法：./mychdir <directory>
 */
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <limits.h>

int main(int argc, char *argv[])
{
    char buf[PATH_MAX];

    if (argc != 2) {
        fprintf(stderr, "Usage: %s <directory>\n", argv[0]);
        return EXIT_FAILURE;
    }

    if (getcwd(buf, sizeof(buf)) != NULL)
        printf("current directory: %s\n", buf);

    if (chdir(argv[1]) != 0) {
        perror("chdir");
        return EXIT_FAILURE;
    }

    if (getcwd(buf, sizeof(buf)) != NULL)
        printf("changed directory: %s\n", buf);

    return EXIT_SUCCESS;
}
