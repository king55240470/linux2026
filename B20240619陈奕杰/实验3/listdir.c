#include <dirent.h>
#include <errno.h>
#include <stdio.h>

int main(void)
{
    DIR *dir = opendir(".");
    if (dir == NULL) {
        perror("opendir");
        return 1;
    }

    // readdir 到达目录末尾和读取失败时都会返回 NULL。
    struct dirent *entry;
    for (;;) {
        errno = 0;
        entry = readdir(dir);
        if (entry == NULL) {
            break;
        }
        puts(entry->d_name);
    }

    if (errno != 0) {
        perror("readdir");
        closedir(dir);
        return 1;
    }
    closedir(dir);
    return 0;
}
