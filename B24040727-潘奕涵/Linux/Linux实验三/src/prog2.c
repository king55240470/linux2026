/* prog2.c：显示当前目录下的所有文件名 */
#include <stdio.h>
#include <dirent.h>

int main(void)
{
    DIR *dir;
    struct dirent *entry;
    int count = 0;

    dir = opendir(".");
    if (dir == NULL) {
        perror("opendir");
        return 1;
    }

    while ((entry = readdir(dir)) != NULL) {
        printf("%s\n", entry->d_name);
        count++;
    }
    closedir(dir);

    printf("---- 共 %d 个目录项 ----\n", count);
    return 0;
}