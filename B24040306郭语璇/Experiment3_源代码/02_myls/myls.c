/*
 * myls.c —— 显示当前目录下的所有文件名
 *
 * 用法: ./myls [-l]
 *       -l 同时显示文件类型与大小
 * 实现: 用 opendir 打开当前目录 ".", 用 readdir 逐个读取目录项,
 *       用 qsort 对文件名排序, 用 stat 获取文件的详细属性。
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <dirent.h>
#include <sys/stat.h>

/* 供 qsort 使用的字符串比较函数 */
static int name_cmp(const void *a, const void *b)
{
    return strcmp(*(char *const *)a, *(char *const *)b);
}

int main(int argc, char *argv[])
{
    DIR *dir;
    struct dirent *entry;
    char **names = NULL;
    size_t count = 0, cap = 0;
    int long_fmt = 0;
    size_t i;

    for (i = 1; i < (size_t)argc; i++) {
        if (strcmp(argv[i], "-l") == 0) {
            long_fmt = 1;
        } else {
            fprintf(stderr, "用法: %s [-l]\n", argv[0]);
            return EXIT_FAILURE;
        }
    }

    dir = opendir(".");
    if (dir == NULL) {
        fprintf(stderr, "打开当前目录失败: %s\n", strerror(errno));
        return EXIT_FAILURE;
    }

    while ((entry = readdir(dir)) != NULL) {
        /* 跳过 "." 和 ".." 这两个特殊目录项 */
        if (strcmp(entry->d_name, ".") == 0 || strcmp(entry->d_name, "..") == 0)
            continue;

        if (count == cap) {                       /* 动态数组扩容 */
            size_t new_cap = (cap == 0) ? 32 : cap * 2;
            char **tmp = realloc(names, new_cap * sizeof(*tmp));
            if (tmp == NULL) {
                fprintf(stderr, "内存分配失败: %s\n", strerror(errno));
                free(names);
                closedir(dir);
                return EXIT_FAILURE;
            }
            names = tmp;
            cap = new_cap;
        }

        names[count] = strdup(entry->d_name);
        if (names[count] == NULL) {
            fprintf(stderr, "内存分配失败: %s\n", strerror(errno));
            free(names);
            closedir(dir);
            return EXIT_FAILURE;
        }
        count++;
    }

    if (closedir(dir) == -1) {
        fprintf(stderr, "关闭目录失败: %s\n", strerror(errno));
    }

    qsort(names, count, sizeof(*names), name_cmp);   /* 按文件名排序 */

    printf("当前目录共 %zu 个文件(不含 . 和 ..):\n", count);
    for (i = 0; i < count; i++) {
        if (long_fmt) {
            struct stat st;
            if (stat(names[i], &st) == 0) {
                printf("%-10s %8lld  %s\n",
                       S_ISDIR(st.st_mode) ? "目录" : "普通文件",
                       (long long)st.st_size, names[i]);
            } else {
                printf("%-10s %8s  %s\n", "未知", "-", names[i]);
            }
        } else {
            printf("%s\n", names[i]);
        }
        free(names[i]);
    }
    free(names);

    return EXIT_SUCCESS;
}
