/* prog1.c：用标准 I/O 库显示文本文件的内容 */
#include <stdio.h>

int main(int argc, char *argv[])
{
    FILE *fp;
    char buf[512];

    if (argc != 2) {
        fprintf(stderr, "用法: %s <文本文件>\n", argv[0]);
        return 1;
    }

    fp = fopen(argv[1], "r");
    if (fp == NULL) {
        perror("fopen");
        return 1;
    }

    while (fgets(buf, sizeof(buf), fp) != NULL) {
        fputs(buf, stdout);
    }

    fclose(fp);
    return 0;
}