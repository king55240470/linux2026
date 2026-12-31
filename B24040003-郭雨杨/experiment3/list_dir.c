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

    int status = 0;
    for (;;) {
        // readdir 到达目录末尾和读取失败都会返回 NULL，用 errno 区分。
        errno = 0;
        struct dirent *entry = readdir(dir);
        if (entry == NULL) {
            if (errno != 0) {
                perror("readdir");
                status = 1;
            }
            break;
        }
        if (puts(entry->d_name) == EOF) {
            perror("puts");
            status = 1;
            break;
        }
    }

    if (closedir(dir) == -1) {
        perror("closedir");
        return 1;
    }
    if (fflush(stdout) == EOF) {
        perror("fflush");
        return 1;
    }
    return status;
}
