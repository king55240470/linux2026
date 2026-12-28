/* listdir.c -- 显示当前目录下的所有文件名 */
#include <stdio.h>
#include <dirent.h>

int main(void)
{
    DIR *dir;
    struct dirent *entry;
    int n = 0;

    dir = opendir(".");                  /* 打开当前目录 "." */
    if (dir == NULL) {
        perror("opendir");
        return 1;
    }

    while ((entry = readdir(dir)) != NULL) {
        if (entry->d_name[0] == '.')     /* 跳过 "." ".." 以及隐藏文件 */
            continue;
        printf("%s\n", entry->d_name);
        n++;
    }

    closedir(dir);
    printf("--------\n%d entries in current directory\n", n);
    return 0;
}
