#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
    FILE *fp;
    int ch;

    if (argc != 2) {
        fprintf(stderr, "Usage: %s filename\n", argv[0]);
        return EXIT_FAILURE;
    }

    fp = fopen(argv[1], "rb");
    if (fp == NULL) {
        perror("fopen");
        return EXIT_FAILURE;
    }

    /* fgetc returns int so that EOF can be distinguished from a valid byte. */
    while ((ch = fgetc(fp)) != EOF) {
        if (fputc(ch, stdout) == EOF) {
            perror("fputc");
            fclose(fp);
            return EXIT_FAILURE;
        }
    }

    if (ferror(fp)) {
        perror("fgetc");
        fclose(fp);
        return EXIT_FAILURE;
    }
    if (fclose(fp) == EOF) {
        perror("fclose");
        return EXIT_FAILURE;
    }
    return EXIT_SUCCESS;
}
