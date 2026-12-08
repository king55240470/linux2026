#define _GNU_SOURCE

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main(int argc, char *argv[])
{
    if (argc != 2) {
        fprintf(stderr, "Usage: %s DIRECTORY\n", argv[0]);
        return EXIT_FAILURE;
    }

    char *before = getcwd(NULL, 0);
    if (before == NULL) {
        perror("getcwd");
        return EXIT_FAILURE;
    }
    if (chdir(argv[1]) == -1) {
        perror(argv[1]);
        free(before);
        return EXIT_FAILURE;
    }
    char *after = getcwd(NULL, 0);
    if (after == NULL) {
        perror("getcwd");
        free(before);
        return EXIT_FAILURE;
    }

    int written = printf("Before: %s\nAfter: %s\n", before, after);
    free(after);
    free(before);
    if (written < 0 || fflush(stdout) == EOF) {
        perror("stdout");
        return EXIT_FAILURE;
    }
    return EXIT_SUCCESS;
}
