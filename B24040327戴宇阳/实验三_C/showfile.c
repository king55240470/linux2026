/*
 * 实验三 (1)  采用标准 I/O 库显示文本文件的内容
 * 用法：./showfile <文件名>
 */
#include <stdio.h>

int main(int argc, char *argv[])
{
    FILE *fp;
    int ch;

    if (argc != 2) {
        fprintf(stderr, "用法：%s <文件名>\n", argv[0]);
        return 1;
    }

    fp = fopen(argv[1], "r");
    if (fp == NULL) {
        perror("fopen");
        return 1;
    }

    while ((ch = fgetc(fp)) != EOF)      /* 逐字符读入并输出 */
        putchar(ch);

    fclose(fp);
    return 0;
}
