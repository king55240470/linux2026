/* catfile.c -- 用标准 I/O 库显示文本文件的内容 */
#include <stdio.h>

int main(int argc, char *argv[])
{
    FILE *fp;
    int ch;                              /* 必须是 int，才能容纳 EOF(-1) */
    long count = 0;

    if (argc != 2) {
        fprintf(stderr, "Usage: %s <filename>\n", argv[0]);
        return 1;
    }

    fp = fopen(argv[1], "r");            /* 以只读方式打开文本文件 */
    if (fp == NULL) {
        perror("fopen");                 /* 输出失败原因 */
        return 1;
    }

    while ((ch = fgetc(fp)) != EOF) {    /* 逐字符读，直到文件结束 */
        putchar(ch);                     /* 输出到标准输出 */
        count++;
    }

    fclose(fp);
    fprintf(stderr, "\n[%s] %ld bytes read\n", argv[1], count);
    return 0;
}
