/*
 * mychdir.c —— 改变当前进程的工作目录
 *
 * 用法: ./mychdir <目标目录>
 * 实现: 用 getcwd 显示切换前的目录, 用 chdir 改变进程的工作目录,
 *       再次用 getcwd 显示切换后的目录, 并列出新目录内容加以验证。
 *       注意: chdir 只影响本进程, 不会改变父 shell 的当前目录。
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <unistd.h>
#include <limits.h>

/* 打印当前工作目录, 失败返回 -1 */
static int show_cwd(const char *tag)
{
    char cwd[PATH_MAX];

    if (getcwd(cwd, sizeof(cwd)) == NULL) {
        fprintf(stderr, "getcwd 失败: %s\n", strerror(errno));
        return -1;
    }
    printf("%s: %s\n", tag, cwd);
    fflush(stdout);            /* 保证输出顺序与出错信息一致 */
    return 0;
}

int main(int argc, char *argv[])
{
    if (argc != 2) {
        fprintf(stderr, "用法: %s <目标目录>\n", argv[0]);
        return EXIT_FAILURE;
    }

    if (show_cwd("切换前的工作目录") != 0)
        return EXIT_FAILURE;

    if (chdir(argv[1]) != 0) {
        fprintf(stderr, "切换到目录 %s 失败: %s\n", argv[1], strerror(errno));
        return EXIT_FAILURE;
    }

    if (show_cwd("切换后的工作目录") != 0)
        return EXIT_FAILURE;

    printf("切换后的目录内容:\n");
    fflush(stdout);
    if (system("ls") == -1) {
        fprintf(stderr, "执行 ls 失败: %s\n", strerror(errno));
        return EXIT_FAILURE;
    }

    return EXIT_SUCCESS;
}
