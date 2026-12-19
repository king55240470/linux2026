#include <limits.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

#ifndef PATH_MAX
#define PATH_MAX 4096
#endif

/**
 * Change the working directory of the current process and verify via getcwd().
 * Uses argv[1] if provided, otherwise defaults to "..".
 */
int main(int argc, char *argv[]) {
    if (argc > 2) {
        fprintf(stderr, "Usage: %s [target_dir]\n", argv[0]);
        return EXIT_FAILURE;
    }

    char cwd[PATH_MAX];
    if (getcwd(cwd, sizeof(cwd)) == NULL) {
        perror("getcwd");
        return EXIT_FAILURE;
    }
    printf("Before chdir: %s\n", cwd);

    const char *target = (argc == 2) ? argv[1] : "..";
    if (chdir(target) != 0) {
        perror(target);
        return EXIT_FAILURE;
    }

    if (getcwd(cwd, sizeof(cwd)) == NULL) {
        perror("getcwd");
        return EXIT_FAILURE;
    }
    printf("After chdir: %s\n", cwd);

    return EXIT_SUCCESS;
}
