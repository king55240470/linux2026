/*
 * mycat.c —— 用标准 I/O 库显示文本文件的内容
 *
 * 用法: ./mycat <文件名>
 * 实现: 用 fopen 打开文件, 用 fgets/fputs 逐行读写, 用 ferror/fclose
 *       检查读写错误, 全部使用 C 标准 I/O 库函数。
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>

#define BUF_SIZE 1024

int main(int argc, char *argv[])
{
    FILE *fp;
    char buf[BUF_SIZE];

    if (argc != 2) {
        fprintf(stderr, "用法: %s <文件名>\n", argv[0]);
        return EXIT_FAILURE;
    }

    fp = fopen(argv[1], "r");
    if (fp == NULL) {
        fprintf(stderr, "打开文件 %s 失败: %s\n", argv[1], strerror(errno));
        return EXIT_FAILURE;
    }

    /* 逐行读取并原样输出, 直到文件结束 */
    while (fgets(buf, sizeof(buf), fp) != NULL) {
        fputs(buf, stdout);
    }

    if (ferror(fp)) {                      /* 读取出错 */
        fprintf(stderr, "读取文件 %s 出错: %s\n", argv[1], strerror(errno));
        fclose(fp);
        return EXIT_FAILURE;
    }

    if (fclose(fp) == EOF) {               /* 关闭失败 */
        fprintf(stderr, "关闭文件 %s 出错\n", argv[1]);
        return EXIT_FAILURE;
    }

    return EXIT_SUCCESS;
}
