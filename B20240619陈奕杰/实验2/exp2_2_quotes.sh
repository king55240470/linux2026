#!/bin/bash
# 实验二  2. 引号的作用
# 用法：在 Linux 里执行  bash exp2_2_quotes.sh
# 说明：为了输出稳定，脚本会临时建一个只含 3 个文件的目录来演示；
#       你自己做实验时也可以直接在主目录里敲同样的命令，输出取决于目录内容。

demo_dir=$(mktemp -d)
cd "$demo_dir" || exit 1
touch a.txt b.txt c.txt

echo "演示目录：$PWD"
echo "目录内容：$(ls)"

echo
echo '=== 1) echo *    （* 被 shell 展开成所有文件名）==='
echo *

echo
echo '=== 2) echo "*"   （双引号让 * 变回普通字符）==='
echo "*"

echo
echo '=== 3) var3="*"; echo $var3   （变量展开后 * 又会被当成通配符）==='
var3="*"
echo $var3

echo
echo '=== 4) echo "$var3"   （双引号阻止二次展开）==='
echo "$var3"

echo
echo "=== 5) echo '\$var3'   （单引号：一个字符都不解释）==="
echo '$var3'

echo
echo '=== 6) var4=`ls -l`; echo "$var4"   （反引号：命令替换，把命令输出存进变量）==='
var4=`ls -l`
echo "$var4"

echo
echo '=== 7) var5=ls; echo "`$var5`"   （双引号里的反引号照样执行）==='
var5=ls
echo "`$var5`"

cd /
rm -rf "$demo_dir"
echo
echo "演示结束，临时目录已删除。"
