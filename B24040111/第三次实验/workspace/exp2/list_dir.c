#include <dirent.h>
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>

/**
 * List all entry names in the current working directory.
 */
int main(void) {
    DIR *dir = opendir(".");
    if (dir == NULL) {
        perror("opendir");
        return EXIT_FAILURE;
    }

    struct dirent *entry;
    while (1) {
        errno = 0;
        entry = readdir(dir);
        if (entry == NULL) {
            if (errno != 0) {
                perror("readdir");
                closedir(dir);
                return EXIT_FAILURE;
            }
            break;
        }
        printf("%s\n", entry->d_name);
    }

    if (closedir(dir) != 0) {
        perror("closedir");
        return EXIT_FAILURE;
    }

    return EXIT_SUCCESS;
}
