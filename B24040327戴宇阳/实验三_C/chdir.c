/*
 * 实验三 (3)  改变当前进程的工作目录
 * 用法：./chdir <目录名>
 *
 * 注意：chdir 只改变调用它的进程的工作目录，进程退出后父进程（shell）
 *       的当前目录不受影响。
 */
#include <stdio.h>
#include <unistd.h>

int main(int argc, char *argv[])
{
    char buf[1024];

    if (argc != 2) {
        fprintf(stderr, "用法：%s <目录名>\n", argv[0]);
        return 1;
    }

    if (chdir(argv[1]) != 0) {
        perror("chdir");
        return 1;
    }

    if (getcwd(buf, sizeof(buf)) != NULL)
        printf("当前工作目录已改为：%s\n", buf);
    else
        perror("getcwd");

    return 0;
}
