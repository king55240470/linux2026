#!/usr/bin/env bash
# 仅在新建的临时目录中复核，无需 root，不创建系统用户或组。
set -euo pipefail
export LC_ALL=C
umask 077
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
cd "$work"
mkdir -p 0224/cs
rmdir 0224/cs
test ! -e 0224/cs
touch Q24010224.txt
printf 'hello world\n' > 0224.txt
cp Q24010224.txt 0224_copy.txt
mv Q24010224.txt 0224_newname.txt
cmp 0224_copy.txt 0224_newname.txt
test ! -e Q24010224.txt
test "$(cat 0224.txt)" = 'hello world'
echo 'PASS directory and files'

# 第一列是文件类型，后九列是权限。仅对临时空文件操作。
touch demo
while read -r mode expected; do
    chmod "$mode" demo
    actual=$(ls -ld demo | cut -c1-10)
    printf '%-8s %s\n' "$mode" "$actual"
    test "$actual" = "$expected"
done <<'MODES'
777 -rwxrwxrwx
a-x -rw-rw-rw-
go-w -rw-r--r--
g+w -rw-rw-r--
a= ----------
+t ---------T
u+s ---S-----T
u+rx -r-s-----T
g+rws -r-srwS--T
MODES
echo 'PASS nine permission states'

mkdir others restored
printf 'one\n' > others/file1.txt
printf 'two\n' > others/file2.txt
tar -czf backup.tar.gz others
tar -xzf backup.tar.gz -C restored
diff -r others restored/others
echo 'PASS archive round trip'

cat > textfile <<'DATA'
no, I study in njupt.
this line ends with 00
this line ends with .00
I am 25 years old.
He is 15. It is 16.00
wy is the short of my name.
DATA
lines() { grep -n "$1" textfile | cut -d: -f1 | paste -sd, -; }
test "$(lines '^n')" = 1
test "$(lines '\.00$')" = 3,5
test "$(lines '5\..')" = 5
test "$(lines '^[wy]')" = 6
echo 'PASS four grep expressions'
