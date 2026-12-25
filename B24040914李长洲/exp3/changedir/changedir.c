#include <limits.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

#ifndef PATH_MAX
#define PATH_MAX 4096
#endif

int main(int argc, char *argv[])
{
    char before[PATH_MAX];
    char after[PATH_MAX];

    if (argc != 2) {
        fprintf(stderr, "Usage: %s directory\n", argv[0]);
        return EXIT_FAILURE;
    }
    if (getcwd(before, sizeof before) == NULL) {
        perror("getcwd before chdir");
        return EXIT_FAILURE;
    }
    printf("Before chdir: %s\n", before);

    if (chdir(argv[1]) != 0) {
        perror("chdir");
        return EXIT_FAILURE;
    }
    if (getcwd(after, sizeof after) == NULL) {
        perror("getcwd after chdir");
        return EXIT_FAILURE;
    }
    printf("After chdir:  %s\n", after);
    return EXIT_SUCCESS;
}
