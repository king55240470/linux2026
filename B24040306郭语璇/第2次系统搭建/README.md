# 第 2 次系统搭建：nginx（web 服务器）

## 步骤

1. 安装

   ```bash
   sudo apt-get install -y nginx
   ```

2. 启动并查看状态

   ```bash
   sudo systemctl enable --now nginx
   systemctl status nginx --no-pager
   ```

3. 查 IP 并从浏览器访问

   ```bash
   ip -4 addr show eth0 | grep inet
   curl -s http://localhost | head -4
   ```

   默认页面是 `Welcome to nginx!`，web 根目录 `/var/www/html`。

4. 添加自己的首页

   ```bash
   sudo su root
   cd /var/www/html
   echo '<html><body>hello, njupt</body></html>' > index.html
   curl -s http://localhost
   ```

   nginx 的默认索引顺序里 `index.html` 排在 `index.nginx-debian.html` 之前，
   所以新建 index.html 后访问到的就是自己的页面。

## 截图

| 文件 | 内容 |
|---|---|
| 图2-1_安装nginx.png | apt 安装过程 |
| 图2-2_服务运行状态.png | active (running)，master + 16 个 worker |
| 图2-3_默认页面访问验证.png | eth0 地址与 curl 取到的默认页面 |
| 图2-4_修改首页并验证.png | 写入 index.html 后 curl 返回 hello, njupt |

## 说明
PPT 里步骤 3 是在 Windows 浏览器里输入虚拟机 IP 访问，这里用 `curl` 在终端里取回
同样的响应，便于截图保存；从 Windows 侧用浏览器打开 `http://172.31.193.149`
效果相同。

## 补充：开机自启
实验时的 `systemctl enable --now nginx` 已经改回 `sudo systemctl disable nginx`，
不再随系统启动。需要访问页面时 `sudo systemctl start nginx` 起来，用完
`sudo systemctl stop nginx` 关掉。
