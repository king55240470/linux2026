/*
 * 实验三（1）用标准 I/O 库显示文本文件的内容
 * 姓名：李昊达    学号后四位：0216
 *
 * 用法：./showfile <filename>
 * 思路：fopen 以只读方式打开文件，循环 fread 读入缓冲区，
 *       再用 fwrite 原样写到标准输出 stdout，最后检查 ferror 并 fclose。
 */
#include <stdio.h>
#include <stdlib.h>

#define BUF_SIZE 4096

int main(int argc, char *argv[])
{
    FILE *fp;
    char buf[BUF_SIZE];
    size_t n;

    if (argc != 2) {
        fprintf(stderr, "Usage: %s <filename>\n", argv[0]);
        return EXIT_FAILURE;
    }

    fp = fopen(argv[1], "r");
    if (fp == NULL) {
        perror("fopen");
        return EXIT_FAILURE;
    }

    while ((n = fread(buf, 1, sizeof(buf), fp)) > 0) {
        if (fwrite(buf, 1, n, stdout) != n) {
            perror("fwrite");
            fclose(fp);
            return EXIT_FAILURE;
        }
    }

    if (ferror(fp)) {
        perror("fread");
        fclose(fp);
        return EXIT_FAILURE;
    }

    if (fclose(fp) != 0) {
        perror("fclose");
        return EXIT_FAILURE;
    }

    return EXIT_SUCCESS;
}
