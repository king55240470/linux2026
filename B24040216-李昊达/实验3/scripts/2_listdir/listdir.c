/*
 * 实验三（2）显示当前目录下的所有文件名
 * 姓名：李昊达    学号后四位：0216
 *
 * 用法：./listdir [directory]
 * 思路：opendir 打开目录（默认当前目录 "."），循环 readdir 读取目录项，
 *       跳过 "." 与 ".." 两个特殊目录项后逐行打印文件名；最后 closedir。
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <dirent.h>
#include <errno.h>

int main(int argc, char *argv[])
{
    const char *path = ".";
    DIR *dir;
    struct dirent *entry;

    if (argc > 2) {
        fprintf(stderr, "Usage: %s [directory]\n", argv[0]);
        return EXIT_FAILURE;
    }
    if (argc == 2) {
        path = argv[1];
    }

    dir = opendir(path);
    if (dir == NULL) {
        perror("opendir");
        return EXIT_FAILURE;
    }

    errno = 0;
    while ((entry = readdir(dir)) != NULL) {
        if (strcmp(entry->d_name, ".") == 0 || strcmp(entry->d_name, "..") == 0) {
            continue;
        }
        printf("%s\n", entry->d_name);
    }
    if (errno != 0) {
        perror("readdir");
        closedir(dir);
        return EXIT_FAILURE;
    }

    if (closedir(dir) != 0) {
        perror("closedir");
        return EXIT_FAILURE;
    }

    return EXIT_SUCCESS;
}
