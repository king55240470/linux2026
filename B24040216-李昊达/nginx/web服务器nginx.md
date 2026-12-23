# Nginx Web 服务器配置与验证

> 姓名：李昊达　学号：B24040216　环境：Ubuntu 24.04 LTS（主机名 ubuntu，用户 lhd）/ nginx 1.24.0 (Ubuntu) / curl 8.5.0

## 一、任务目标

在 Ubuntu 虚拟机中安装 Nginx，部署包含姓名与学号的个人主页，通过虚拟主机配置让站点监听 8080 端口，并验证默认页面、虚拟主机、自定义 404、隐藏文件访问控制与 gzip 压缩。

## 二、安装与启动

```bash
sudo apt update
sudo apt install -y nginx
nginx -v
systemctl is-active nginx
ss -tln | grep ':80 ' | head -n 1
curl -sI http://127.0.0.1
```

- `dpkg -l nginx` 显示版本 `1.24.0-2ubuntu7.23`，`nginx -v` 输出 `nginx version: nginx/1.24.0 (Ubuntu)`；
- `systemctl is-active nginx` 返回 `active`；
- `ss -tln` 显示 `LISTEN 0 511 0.0.0.0:80`；
- `curl -sI http://127.0.0.1` 返回 `HTTP/1.1 200 OK`，响应头含 `Server: nginx/1.24.0 (Ubuntu)`。

## 三、准备站点文件

创建站点目录并归属普通用户 `lhd`：

```bash
sudo mkdir -p /var/www/lihaoda
sudo chown -R lhd:lhd /var/www/lihaoda
```

`/var/www/lihaoda/index.html` 核心内容（节选）：

```html
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="utf-8">
  <title>李昊达的 Linux 课程主页</title>
  <style>
    body { font-family: "Noto Sans CJK SC", sans-serif; background: #f5f7fb; color: #22304a; margin: 0; }
    .wrap { max-width: 720px; margin: 72px auto; background: #fff; border-radius: 12px; padding: 40px 48px; }
    h1 { color: #1f4fa3; font-size: 26px; margin-top: 0; }
  </style>
</head>
<body>
  <div class="wrap">
    <h1>Linux 操作系统课程主页</h1>
    <p>姓名：<strong>李昊达</strong>　学号：<strong>B24040216</strong></p>
    <p>本页面由 Ubuntu 24.04 LTS 上的 Nginx 提供，监听 8080 端口。</p>
    <p>实验模块：MySQL / Nginx / OpenSSH / Redis</p>
  </div>
</body>
</html>
```

同目录另建 `404.html`（标题“404 - 页面不存在”，正文含姓名学号与返回首页链接）。

## 四、虚拟主机配置

新建 `/etc/nginx/sites-available/lihaoda.conf`：

```nginx
server {
    listen 8080;
    listen [::]:8080;
    server_name localhost;

    root /var/www/lihaoda;
    index index.html;

    access_log /var/log/nginx/lihaoda.access.log;
    error_log  /var/log/nginx/lihaoda.error.log;

    gzip on;
    gzip_types text/plain text/css application/json application/javascript;

    location / {
        try_files $uri $uri/ =404;
    }

    location ~ /\. {
        deny all;
    }

    error_page 404 /404.html;
}
```

启用站点并检查、重载：

```bash
sudo ln -s /etc/nginx/sites-available/lihaoda.conf /etc/nginx/sites-enabled/lihaoda.conf
sudo nginx -t
sudo systemctl reload nginx
ss -tln | grep ':8080 ' | head -n 1
```

- `nginx -t` 输出 `syntax is ok` 与 `test is successful`；
- `ss -tln` 出现 `LISTEN 0 511 0.0.0.0:8080`；
- `grep` 检查配置文件可见 `listen 8080;`、`root /var/www/lihaoda;`、`gzip on;`、`deny all;`、`error_page 404 /404.html;` 等关键行。

## 五、访问验证

| 检查项 | 命令 | 实际结果 |
| --- | --- | --- |
| 个人主页内容 | `curl -s http://127.0.0.1:8080/ \| grep -E '姓名\|B24040216'` | 输出 `<p>姓名：<strong>李昊达</strong>　学号：<strong>B24040216</strong></p>` |
| 首页状态码 | `curl -o /dev/null -s -w 'index   -> %{http_code}\n' http://127.0.0.1:8080/` | `200` |
| 不存在的页面 | `curl -o /dev/null -s -w '404     -> %{http_code}\n' http://127.0.0.1:8080/not-exist` | `404` |
| 隐藏文件禁止访问 | `curl -o /dev/null -s -w 'dotfile -> %{http_code}\n' http://127.0.0.1:8080/.bashrc` | `403` |
| gzip 压缩 | `curl -sI -H 'Accept-Encoding: gzip' http://127.0.0.1:8080/ \| grep -i 'content-encoding'` | `Content-Encoding: gzip` |
| 访问日志 | `tail -n 3 /var/log/nginx/lihaoda.access.log` | 可见 `/`、`/not-exist`、`/.bashrc` 的 GET 请求日志 |

访问日志示例（curl 8.5.0）：

```text
127.0.0.1 - - [23/Dec/2026:19:00:49 +0800] "GET /not-exist HTTP/1.1" 404 221 "-" "curl/8.5.0"
127.0.0.1 - - [23/Dec/2026:19:00:49 +0800] "GET /.bashrc HTTP/1.1" 403 162 "-" "curl/8.5.0"
127.0.0.1 - - [23/Dec/2026:19:00:49 +0800] "HEAD / HTTP/1.1" 200 0 "-" "curl/8.5.0"
```

## 六、运行截图

![安装与默认页面](images/01-安装与默认页面.png)

![虚拟主机配置与检查](images/02-虚拟主机配置与检查.png)

![访问验证](images/03-访问验证.png)

> 以上截图均在 Ubuntu 24.04 LTS 虚拟机桌面中实际执行命令后截取；同目录的 `selftest.sh` 可在虚拟机里一键复测。
