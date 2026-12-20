/* prog3.c：改变当前进程的工作目录并显示前后路径 */
#include <stdio.h>
#include <unistd.h>
#include <limits.h>

int main(int argc, char *argv[])
{
    char cwd[PATH_MAX];
    const char *target = (argc > 1) ? argv[1] : "/tmp";

    if (getcwd(cwd, sizeof(cwd)) != NULL) {
        printf("改变前的工作目录: %s\n", cwd);
    }

    if (chdir(target) != 0) {
        perror("chdir");
        return 1;
    }

    if (getcwd(cwd, sizeof(cwd)) != NULL) {
        printf("chdir(\"%s\") 之后的工作目录: %s\n", target, cwd);
    }
    return 0;
}