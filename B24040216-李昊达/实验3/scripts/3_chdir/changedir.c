/*
 * 实验三（3）改变当前进程的工作目录
 * 姓名：李昊达    学号后四位：0216
 *
 * 用法：./changedir <directory>
 * 思路：getcwd 记录改变前的工作目录 → chdir 切换 → 再次 getcwd 验证。
 * 说明：chdir 只改变调用进程（本程序）的当前工作目录，
 *       程序退出后父 shell 的当前目录不受影响。
 */
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

#define PATH_BUF_SIZE 4096

int main(int argc, char *argv[])
{
    char old_path[PATH_BUF_SIZE];
    char new_path[PATH_BUF_SIZE];

    if (argc != 2) {
        fprintf(stderr, "Usage: %s <directory>\n", argv[0]);
        return EXIT_FAILURE;
    }

    if (getcwd(old_path, sizeof(old_path)) == NULL) {
        perror("getcwd");
        return EXIT_FAILURE;
    }
    printf("Current working directory: %s\n", old_path);

    if (chdir(argv[1]) != 0) {
        perror("chdir");
        return EXIT_FAILURE;
    }

    if (getcwd(new_path, sizeof(new_path)) == NULL) {
        perror("getcwd");
        return EXIT_FAILURE;
    }
    printf("New working directory:     %s\n", new_path);

    return EXIT_SUCCESS;
}
