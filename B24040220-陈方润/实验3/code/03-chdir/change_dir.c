/* 实验三 (3)：改变当前进程的工作目录 */
#include <stdio.h>
#include <unistd.h>
#include <limits.h>

int main(int argc, char *argv[])
{
    char cwd[PATH_MAX];
    const char *target = (argc > 1) ? argv[1] : "/tmp";

    if (getcwd(cwd, sizeof(cwd)) == NULL) {
        perror("getcwd before");
        return 1;
    }
    printf("before chdir: %s\n", cwd);

    if (chdir(target) != 0) {
        perror("chdir");
        return 1;
    }

    if (getcwd(cwd, sizeof(cwd)) == NULL) {
        perror("getcwd after");
        return 1;
    }
    printf("after  chdir: %s\n", cwd);

    return 0;
}
