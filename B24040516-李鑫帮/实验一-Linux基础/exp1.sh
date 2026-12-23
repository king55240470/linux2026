#!/bin/bash
# 实验一 Linux 基本命令（在 ~/linux2026/实验一 下执行，便于保留证据）
set -u
cd ~/linux2026/实验一 || exit 1

echo "==================== (1) Directory Operation ===================="
echo '$ pwd'
pwd
echo '$ cd ~'
cd ~
echo '$ mkdir 0516'
mkdir -p 0516
echo '$ cd 0516'
cd 0516
echo '$ mkdir cs'
mkdir cs
echo '$ ls'
ls
echo '$ rmdir cs'
rmdir cs
echo '$ ls'
ls
echo

echo "==================== (2) File operation ===================="
echo '$ cd ~'
cd ~
echo '$ touch lixinbang.txt'
touch lixinbang.txt
echo '$ ls'
ls
echo '$ echo "hello world" > 0516.txt'
echo "hello world" > 0516.txt
echo '$ cat 0516.txt'
cat 0516.txt
echo '$ cp lixinbang.txt 0516_copy.txt'
cp lixinbang.txt 0516_copy.txt
echo '$ mv lixinbang.txt 0516_newname.txt'
mv lixinbang.txt 0516_newname.txt
echo '$ ls'
ls
echo

echo "==================== (3) User Management ===================="
echo "Note: user management needs root; it is performed on the personal Ubuntu VM (see report)."
echo '$ whoami'
whoami
echo '$ id'
id
echo

echo "==================== (4) Permission management ===================="
echo '$ touch demo'
touch demo
echo '$ chmod 777 demo'
chmod 777 demo
echo '$ ls -l demo'
ls -l demo
echo '$ chmod a-x demo'
chmod a-x demo
echo '$ ls -l demo'
ls -l demo
echo '$ chmod go-w demo'
chmod go-w demo
echo '$ ls -l demo'
ls -l demo
echo '$ chmod g+w demo'
chmod g+w demo
echo '$ ls -l demo'
ls -l demo
echo '$ chmod a= demo'
chmod a= demo
echo '$ ls -l demo'
ls -l demo
echo '$ chmod +t demo'
chmod +t demo
echo '$ ls -l demo'
ls -l demo
echo '$ chmod u+s demo'
chmod u+s demo
echo '$ ls -l demo'
ls -l demo
echo '$ chmod u+rx demo'
chmod u+rx demo
echo '$ ls -l demo'
ls -l demo
echo '$ chmod g+rws demo'
chmod g+rws demo
echo '$ ls -l demo'
ls -l demo
echo

echo "==================== (5) Other management ===================="
echo '$ mkdir others'
mkdir -p others
echo '$ touch others/a others/b'
touch others/a others/b
echo '$ tar -czvf backup.tar.gz others'
tar -czvf backup.tar.gz others
echo '$ ls -l'
ls -l
echo '$ rm -rf others'
rm -rf others
echo '$ tar -xzvf backup.tar.gz'
tar -xzvf backup.tar.gz
echo '$ ls -l'
ls -l
echo
cat > textfile <<'EOF'
no, I study in njupt.
this line ends with 00
this line ends with .00
I am 25 years old.
He is 15. It is 16.00
wy is the short of my name.
EOF
echo '$ grep "^n" textfile'
grep '^n' textfile
echo '$ grep "\\.00$" textfile'
grep '\.00$' textfile
echo '$ grep "5\\.." textfile'
grep '5\..' textfile
echo '$ grep "^[wy]" textfile'
grep '^[wy]' textfile
