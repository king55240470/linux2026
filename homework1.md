# Linux第一次课程作业完成清单
## 虚拟机环境搭建
[x]安装VMware Workstation，新建虚拟机，安装Ubuntu
[x]在Ubuntu中安装openssh‑server服务
[x]执行sudo systemctl enable --now ssh开启ssh服务；systemctl status ssh查看状态为active(running)
[x]使用ip a查看网卡信息，虚拟机IP地址：192.168.75.128（网卡ens33）
## SSH远程连接测试
[x]Windows端打开老师下发的putty.exe
[x]填写IP：192.168.75.128，端口22，选择SSH协议
[x]首次连接出现PuTTY Security Alert密钥弹窗，点击Accept保存主机密钥
[x]使用用户名fiona登录虚拟机，远程连接成功
## VSCode准备工作
[x]Windows系统安装VS Code编辑器
[x]在扩展中安装Markdown Preview Enhanced插件
[x]使用Markdown语法编写本次作业清单文档
## Github仓库准备
[x] Fork老师的linux2026课程仓库
[x] Windows安装GitBash，将fork后的仓库克隆到本地