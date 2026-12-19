#include <stdio.h>
#include <stdlib.h>

/**
 * Display the contents of a text file using the C standard I/O library.
 * Uses argv[1] if provided, otherwise falls back to "sample.txt".
 */
int main(int argc, char *argv[]) {
    if (argc > 2) {
        fprintf(stderr, "Usage: %s [filepath]\n", argv[0]);
        return EXIT_FAILURE;
    }

    const char *path = (argc == 2) ? argv[1] : "sample.txt";
    FILE *fp = fopen(path, "r");
    if (fp == NULL) {
        perror(path);
        return EXIT_FAILURE;
    }

    int ch;
    while ((ch = fgetc(fp)) != EOF) {
        if (putchar(ch) == EOF) {
            perror("putchar");
            fclose(fp);
            return EXIT_FAILURE;
        }
    }

    if (ferror(fp)) {
        perror(path);
        fclose(fp);
        return EXIT_FAILURE;
    }

    if (fclose(fp) != 0) {
        perror(path);
        return EXIT_FAILURE;
    }

    return EXIT_SUCCESS;
}
