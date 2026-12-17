/*
 * 实验三 任务(1)
 * 采用标准 I/O 库显示文本文件的内容（实现一个简易 cat）
 * 用法：./mycat <文本文件名>
 */
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
    FILE *fp;
    int ch;

    if (argc != 2) {
        fprintf(stderr, "Usage: %s <filename>\n", argv[0]);
        exit(1);
    }

    /* 以只读方式打开文本文件 */
    if ((fp = fopen(argv[1], "r")) == NULL) {
        perror("fopen");
        exit(1);
    }

    /* 逐个字符读取，直到文件结束 EOF，再输出到标准输出 */
    while ((ch = fgetc(fp)) != EOF) {
        fputc(ch, stdout);
    }

    fclose(fp);
    return 0;
}
