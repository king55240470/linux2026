## #我的第三次作业

这次的作业主要是：1.练习文件权限管理2.搭建一个nginx服务器

```bash
[renyxin@RYPC ~]$ ls -l ddd.txt
-rw-r--r-- 1 renyxin renyxin 4  9月16日 16:57 ddd.txt
[renyxin@RYPC ~]$ chmod 777 ddd.txt
[renyxin@RYPC ~]$ ls -l ddd.txt
-rwxrwxrwx 1 renyxin renyxin 4  9月16日 16:57 ddd.txt
[renyxin@RYPC ~]$ chmod u+s ddd.txt
[renyxin@RYPC ~]$ ls -l ddd.txt
-rwsrwxrwx 1 renyxin renyxin 4  9月16日 16:57 ddd.txt
[renyxin@RYPC ~]$ chmod a= ddd.txt
[renyxin@RYPC ~]$ ls -l ddd.txt
---------- 1 renyxin renyxin 4  9月16日 16:57 ddd.txt
[renyxin@RYPC ~]$ chmod 4777 ddd.txt
[renyxin@RYPC ~]$ ls -l ddd.txt
-rwsrwxrwx 1 renyxin renyxin 4  9月16日 16:57 ddd.txt
[renyxin@RYPC ~]$ chmod u-t ddd.txt
[renyxin@RYPC ~]$ ls -l ddd.txt
-rwsrwxrwx 1 renyxin renyxin 4  9月16日 16:57 ddd.txt
[renyxin@RYPC ~]$
```

```bash
sudo pacman -S nginx
sudo systemctl start nginx
cd /usr/share/nginx/html
sudo nano index.html
```

效果图为：
![alt text](./pic.png)
