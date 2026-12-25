#define _DEFAULT_SOURCE
#include <dirent.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(void)
{
    struct dirent **entries;
    int count;
    int i;

    /* alphasort makes the output stable; NULL accepts every entry name. */
    count = scandir(".", &entries, NULL, alphasort);
    if (count < 0) {
        perror("scandir");
        return EXIT_FAILURE;
    }

    for (i = 0; i < count; ++i) {
        /* "." and ".." are directory links, not names of files to display. */
        if (strcmp(entries[i]->d_name, ".") != 0 &&
            strcmp(entries[i]->d_name, "..") != 0) {
            printf("%s\n", entries[i]->d_name);
        }
        free(entries[i]);
    }
    free(entries);
    return EXIT_SUCCESS;
}
