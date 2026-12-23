/* 实验三(3)：改变当前进程的工作目录 */
#include <stdio.h>
#include <unistd.h>
#include <limits.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <directory>\n", argv[0]);
        return 1;
    }
    if (chdir(argv[1]) != 0) {
        perror("chdir");
        return 1;
    }
    char cwd[4096];
    if (getcwd(cwd, sizeof(cwd)) != NULL) {
        printf("Current working directory: %s\n", cwd);
    }
    return 0;
}
