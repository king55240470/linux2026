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

    // 用 int 保存字符，才能区分普通字节和 EOF。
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
    if (fclose(fp) == EOF || fflush(stdout) == EOF) {
        perror("I/O");
        return 1;
    }
    return 0;
}
