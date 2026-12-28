/*
 * 实验三 (1)：采用标准 I/O 库显示文本文件的内容
 * 学号: B24040611  姓名: 汗巴尔·哈尔恒
 * 编译: make    运行: ./cat <文件名>    清理: make clean
 */
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
    if (argc != 2) {
        fprintf(stderr, "用法: %s <文件名>\n", argv[0]);
        return 1;
    }

    FILE *fp = fopen(argv[1], "r");
    if (fp == NULL) {
        perror("fopen");
        return 1;
    }

    int ch;
    while ((ch = fgetc(fp)) != EOF) {
        putchar(ch);
    }

    fclose(fp);
    return 0;
}
