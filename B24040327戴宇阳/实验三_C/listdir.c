/*
 * 实验三 (2)  显示当前目录下的所有文件名
 * 用法：./listdir
 */
#include <stdio.h>
#include <string.h>
#include <dirent.h>

int main(void)
{
    DIR *dir;
    struct dirent *entry;

    dir = opendir(".");
    if (dir == NULL) {
        perror("opendir");
        return 1;
    }

    while ((entry = readdir(dir)) != NULL) {
        if (strcmp(entry->d_name, ".") == 0 ||
            strcmp(entry->d_name, "..") == 0)
            continue;                    /* 跳过 . 和 .. */
        printf("%s\n", entry->d_name);
    }

    closedir(dir);
    return 0;
}
