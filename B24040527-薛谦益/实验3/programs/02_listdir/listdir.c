/* listdir.c —— 显示当前目录下的所有文件名
 * 用法：./listdir [目录]      （省略参数时用当前目录 "."）
 * 思路：opendir 打开目录流 → readdir 逐个取目录项 → printf 输出 d_name
 */
#include <stdio.h>
#include <string.h>
#include <dirent.h>

int main(int argc, char *argv[])
{
    const char *path = (argc > 1) ? argv[1] : ".";
    DIR *dp;
    struct dirent *ep;
    int n = 0;

    dp = opendir(path);                 /* 打开目录流，失败返回 NULL */
    if (dp == NULL) {
        perror("opendir");
        return 1;
    }

    while ((ep = readdir(dp)) != NULL) {
        if (strcmp(ep->d_name, ".") == 0 || strcmp(ep->d_name, "..") == 0)
            continue;                   /* 跳过 . 与 .. 两个特殊目录项 */
        printf("%s\n", ep->d_name);
        n++;
    }

    closedir(dp);                       /* 关闭目录流 */
    printf("—— 共 %d 个文件名 ——\n", n);
    return 0;
}
