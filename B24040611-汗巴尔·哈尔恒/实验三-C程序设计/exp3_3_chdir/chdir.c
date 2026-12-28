/*
 * 实验三 (3)：改变当前进程的工作目录
 * 学号: B24040611  姓名: 汗巴尔·哈尔恒
 * 编译: make    运行: ./chdir <目录>    清理: make clean
 */
#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
    if (argc != 2) {
        fprintf(stderr, "用法: %s <目录>\n", argv[0]);
        return 1;
    }

    char cwd[1024];
    if (getcwd(cwd, sizeof(cwd)) != NULL)
        printf("切换前工作目录: %s\n", cwd);

    if (chdir(argv[1]) != 0) {
        perror("chdir");
        return 1;
    }

    if (getcwd(cwd, sizeof(cwd)) != NULL)
        printf("切换后工作目录: %s\n", cwd);

    return 0;
}
