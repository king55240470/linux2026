#include <dirent.h>
#include <errno.h>
#include <stdio.h>

int main(void) {
    DIR *dir = opendir(".");
    if (!dir) { perror("opendir"); return 1; }
    for (;;) {
        errno = 0;
        struct dirent *entry = readdir(dir);
        if (!entry) {
            if (errno) { perror("readdir"); closedir(dir); return 1; }
            break;
        }
        if (puts(entry->d_name) == EOF) {
            perror("stdout"); closedir(dir); return 1;
        }
    }
    if (closedir(dir)) { perror("closedir"); return 1; }
    return fflush(stdout) == EOF;
}
