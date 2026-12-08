#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
    if (argc != 2) {
        fprintf(stderr, "Usage: %s FILE\n", argv[0]);
        return EXIT_FAILURE;
    }

    FILE *input = fopen(argv[1], "rb");
    if (input == NULL) {
        perror(argv[1]);
        return EXIT_FAILURE;
    }

    unsigned char buffer[4096];
    size_t length;
    int status = EXIT_SUCCESS;
    while ((length = fread(buffer, 1, sizeof buffer, input)) != 0) {
        if (fwrite(buffer, 1, length, stdout) != length) {
            perror("stdout");
            status = EXIT_FAILURE;
            break;
        }
    }
    if (ferror(input)) {
        perror(argv[1]);
        status = EXIT_FAILURE;
    }
    if (fclose(input) == EOF) {
        perror(argv[1]);
        status = EXIT_FAILURE;
    }
    if (fflush(stdout) == EOF) {
        perror("stdout");
        status = EXIT_FAILURE;
    }
    return status;
}
