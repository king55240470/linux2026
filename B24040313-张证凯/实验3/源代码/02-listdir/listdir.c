#include <stdio.h>
#include <dirent.h>
#include <errno.h>

int main(void) {
    DIR *dir = opendir(".");
    if (dir == NULL) {
        perror("opendir");
        return 1;
    }

    struct dirent *entry;
    errno = 0;
    while ((entry = readdir(dir)) != NULL) {
        puts(entry->d_name);
    }
    int failed = errno;
    if (failed)
        perror("readdir");

    closedir(dir);
    return failed ? 1 : 0;
}
