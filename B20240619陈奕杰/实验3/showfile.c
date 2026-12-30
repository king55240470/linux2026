#include <stdio.h>

int main(int argc, char *argv[])
{
    if (argc != 2) {
        fprintf(stderr, "Usage: %s FILE\n", argv[0]);
        return 1;
    }

    FILE *fp = fopen(argv[1], "r");
    if (fp == NULL) {
        perror(argv[1]);
        return 1;
    }

    // 用 int 保存返回值，才能区分字符和文件结束标志 EOF。
    int ch;
    while ((ch = fgetc(fp)) != EOF) {
        if (putchar(ch) == EOF) {
            perror("putchar");
            fclose(fp);
            return 1;
        }
    }

    if (ferror(fp)) {
        perror("fgetc");
        fclose(fp);
        return 1;
    }
    fclose(fp);
    return 0;
}
