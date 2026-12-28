/*
 * 实验三 (2)：显示当前目录下的所有文件名
 * 学号: B24040611  姓名: 汗巴尔·哈尔恒
 * 编译: make    运行: ./lsdir    清理: make clean
 */
#include <stdio.h>
#include <dirent.h>

int main(void)
{
    DIR *dir = opendir(".");
    if (dir == NULL) {
        perror("opendir");
        return 1;
    }

    struct dirent *entry;
    while ((entry = readdir(dir)) != NULL) {
        printf("%s\n", entry->d_name);
    }

    closedir(dir);
    return 0;
}
