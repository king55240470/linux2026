# 2. nginx（Web 服务器）

目标：搭建 nginx 服务器，允许从 Windows 浏览器远程访问。

## 步骤

```bash
# 1. 安装 nginx，一条命令即可
sudo apt install nginx -y

# 2. 查询虚拟机 IP 地址
ifconfig
```

在 Windows 浏览器的地址栏输入 `http://192.168.111.128`，看到 “Welcome to nginx!” 页面，说明 nginx 已启动并监听 80 端口。

```bash
# 3. 修改默认首页
sudo su root
# 将下面的内容写入 web 根目录的 index.html
cat > /var/www/html/index.html <<'EOF'
<html><body>hello, njupt</body></html>
EOF

# 4. 刷新浏览器
```

也可以使用 vi 编辑：`apt install vim -y`，然后 `vim /var/www/html/index.html`。

## 验证

- `systemctl status nginx` 显示 active (running)；
- 浏览器刷新后显示 `hello, njupt`；
- 在虚拟机内用 `wget -qO- http://localhost`（或安装 curl 后用 `curl http://localhost`）也可验证。
- 本机实际验证：Windows 访问 `http://192.168.111.128/` 返回 HTTP 200，页面包含 `hello, njupt`。

## 说明

- nginx 配置文件在 `/etc/nginx/`，默认站点配置为 `/etc/nginx/sites-available/default`，修改后执行 `sudo nginx -t` 检查语法并 `sudo systemctl reload nginx` 生效。
- 如 Windows 浏览器打不开，检查防火墙：`sudo ufw allow 80`。
