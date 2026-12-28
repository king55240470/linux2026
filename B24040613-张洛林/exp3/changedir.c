/* changedir.c -- 改变当前进程的工作目录 */
#include <stdio.h>
#include <unistd.h>
#include <limits.h>

int main(int argc, char *argv[])
{
    char cwd[PATH_MAX];

    if (argc != 2) {
        fprintf(stderr, "Usage: %s <directory>\n", argv[0]);
        return 1;
    }

    if (getcwd(cwd, sizeof(cwd)) != NULL)
        printf("Before chdir: %s\n", cwd);

    if (chdir(argv[1]) != 0) {           /* 失败返回 -1 */
        perror("chdir");
        return 1;
    }

    if (getcwd(cwd, sizeof(cwd)) != NULL)
        printf("After  chdir: %s\n", cwd);

    return 0;
}
