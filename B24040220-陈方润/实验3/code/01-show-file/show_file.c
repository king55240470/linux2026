/* 实验三 (1)：使用标准 I/O 库显示文本文件的内容 */
#include <stdio.h>

int main(int argc, char *argv[])
{
    FILE *fp;
    int ch;
    const char *path = (argc > 1) ? argv[1] : "sample.txt";

    if ((fp = fopen(path, "r")) == NULL) {
        perror("fopen");
        return 1;
    }

    while ((ch = fgetc(fp)) != EOF) {
        putchar(ch);
    }

    if (ferror(fp)) {
        perror("fgetc");
        fclose(fp);
        return 1;
    }

    fclose(fp);
    return 0;
}
