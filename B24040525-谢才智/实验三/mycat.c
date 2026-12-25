/*
 * mycat.c —— 使用标准 I/O 库显示文本文件的内容
 * 用法：./mycat <filename>
 */
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
    FILE *fp;
    int ch;

    if (argc != 2) {
        fprintf(stderr, "Usage: %s <filename>\n", argv[0]);
        return EXIT_FAILURE;
    }

    fp = fopen(argv[1], "r");
    if (fp == NULL) {
        perror("fopen");
        return EXIT_FAILURE;
    }

    while ((ch = fgetc(fp)) != EOF) {
        if (fputc(ch, stdout) == EOF) {
            perror("fputc");
            fclose(fp);
            return EXIT_FAILURE;
        }
    }

    if (ferror(fp)) {
        perror("fgetc");
        fclose(fp);
        return EXIT_FAILURE;
    }

    fclose(fp);
    return EXIT_SUCCESS;
}
