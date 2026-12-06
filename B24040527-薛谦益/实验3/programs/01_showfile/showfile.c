/* showfile.c —— 用标准 I/O 库显示文本文件的内容
 * 用法：./showfile <文件名>
 * 思路：fopen 打开文件 → fgets 逐行读入缓冲区 → fputs 原样写到标准输出
 */
#include <stdio.h>

#define BUFSZ 256                       /* 一次最多读 255 个字符 */

int main(int argc, char *argv[])
{
    FILE *fp;
    char line[BUFSZ];

    if (argc != 2) {                    /* 参数个数校验 */
        fprintf(stderr, "用法: %s <文件名>\n", argv[0]);
        return 1;
    }

    fp = fopen(argv[1], "r");           /* 以只读文本方式打开 */
    if (fp == NULL) {
        perror("fopen");                /* 打开失败：打印原因 */
        return 1;
    }

    while (fgets(line, BUFSZ, fp) != NULL)
        fputs(line, stdout);            /* 读到一行就原样输出一行 */

    if (ferror(fp)) {                   /* 区分“读到文件尾”与“读出错” */
        perror("fgets");
        fclose(fp);
        return 1;
    }

    fclose(fp);                         /* 释放文件流 */
    return 0;
}
