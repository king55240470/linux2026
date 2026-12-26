#include <stdio.h>
#include <unistd.h>
#include <limits.h>

int main(int argc, char *argv[]) {
    char path[PATH_MAX];

    if (argc != 2) {
        fprintf(stderr, "Usage: %s <directory>\n", argv[0]);
        return 1;
    }
    if (getcwd(path, sizeof(path)) == NULL) {
        perror("getcwd");
        return 1;
    }
    printf("Before: %s\n", path);
    if (chdir(argv[1]) == -1) {
        perror("chdir");
        return 1;
    }
    if (getcwd(path, sizeof(path)) == NULL) {
        perror("getcwd");
        return 1;
    }
    printf("After:  %s\n", path);
    return 0;
}
