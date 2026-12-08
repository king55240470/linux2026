#define _POSIX_C_SOURCE 200809L

#include <dirent.h>
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(void)
{
    DIR *directory = opendir(".");
    if (directory == NULL) {
        perror(".");
        return EXIT_FAILURE;
    }

    int status = EXIT_SUCCESS;
    for (;;) {
        errno = 0;
        struct dirent *entry = readdir(directory);
        if (entry == NULL) {
            if (errno != 0) {
                perror("readdir");
                status = EXIT_FAILURE;
            }
            break;
        }
        if (strcmp(entry->d_name, ".") != 0 && strcmp(entry->d_name, "..") != 0) {
            if (puts(entry->d_name) == EOF) {
                perror("stdout");
                status = EXIT_FAILURE;
                break;
            }
        }
    }
    if (closedir(directory) == -1) {
        perror("closedir");
        status = EXIT_FAILURE;
    }
    if (fflush(stdout) == EOF) {
        perror("stdout");
        status = EXIT_FAILURE;
    }
    return status;
}
