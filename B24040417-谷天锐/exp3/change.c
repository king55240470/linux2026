#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

static int location(const char *label) {
    char *path = getcwd(NULL, 0);
    if (!path) { perror("getcwd"); return 1; }
    printf("%s: %s\n", label, path);
    free(path);
    return 0;
}
int main(int argc, char **argv) {
    if (argc != 2) {
        fputs("Usage: ./change DIRECTORY\n", stderr);
        return 2;
    }
    if (location("before")) return 1;
    if (chdir(argv[1])) { perror(argv[1]); return 1; }
    return location("after");
}
