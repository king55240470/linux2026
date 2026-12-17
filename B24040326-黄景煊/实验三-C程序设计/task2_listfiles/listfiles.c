/*
 * 实验三 任务(2)
 * 显示当前目录下的所有文件名
 * 用法：./listfiles
 */
#include <stdio.h>
#include <stdlib.h>
#include <dirent.h>

int main(void)
{
    DIR *dir;
    struct dirent *entry;

    /* 打开当前目录 "." */
    if ((dir = opendir(".")) == NULL) {
        perror("opendir");
        exit(1);
    }

    /* 逐条读取目录项，输出文件名 */
    while ((entry = readdir(dir)) != NULL) {
        printf("%s\n", entry->d_name);
    }

    closedir(dir);
    return 0;
}
