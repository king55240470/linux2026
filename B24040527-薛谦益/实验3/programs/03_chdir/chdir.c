/* chdir.c —— 改变当前进程的工作目录
 * 用法：./chdir <目录>
 * 思路：getcwd 记录切换前的目录 → chdir 切换 → getcwd 读回新目录加以验证
 */
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <limits.h>

int main(int argc, char *argv[])
{
    char before[PATH_MAX];
    char after[PATH_MAX];

    if (argc != 2) {
        fprintf(stderr, "用法: %s <目录>\n", argv[0]);
        return 1;
    }

    if (getcwd(before, sizeof before) == NULL) {
        perror("getcwd");
        return 1;
    }
    printf("切换前的工作目录: %s\n", before);

    if (chdir(argv[1]) != 0) {          /* 失败时目录不变 */
        perror("chdir");
        return 1;
    }

    if (getcwd(after, sizeof after) == NULL) {
        perror("getcwd");
        return 1;
    }
    printf("切换后的工作目录: %s\n", after);

    fflush(stdout);                     /* 先刷出缓冲区，保证输出顺序 */
    if (system("pwd") == -1) {          /* 子进程继承新目录，pwd 应一致 */
        perror("system");
        return 1;
    }
    return 0;
}
