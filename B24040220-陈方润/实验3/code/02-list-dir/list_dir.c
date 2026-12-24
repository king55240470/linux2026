/* 实验三 (2)：显示当前目录下的所有文件名 */
#include <stdio.h>
#include <dirent.h>

int main(void)
{
    DIR *dp;
    struct dirent *entry;

    if ((dp = opendir(".")) == NULL) {
        perror("opendir");
        return 1;
    }

    while ((entry = readdir(dp)) != NULL) {
        printf("%s\n", entry->d_name);
    }

    closedir(dp);
    return 0;
}
