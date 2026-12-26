#include <stdio.h>
int main(int argc, char **argv) {
    if (argc != 2) {
        fputs("Usage: ./show FILE\n", stderr);
        return 2;
    }
    FILE *in = fopen(argv[1], "r");
    if (!in) { perror(argv[1]); return 1; }
    int ch;
    while ((ch = fgetc(in)) != EOF) {
        if (putchar(ch) == EOF) {
            perror("stdout");
            fclose(in);
            return 1;
        }
    }
    int error = ferror(in);
    if (fclose(in) || fflush(stdout) || error) {
        fputs("I/O error\n", stderr);
        return 1;
    }
    return 0;
}
