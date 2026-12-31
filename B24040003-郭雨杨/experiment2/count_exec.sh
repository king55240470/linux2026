#!/bin/bash
# 包含隐藏文件，空目录中没有匹配项时跳过循环。
shopt -s dotglob nullglob
count=0
for file in ./*; do
    if [ -f "$file" ] && [ -x "$file" ]; then
        count=$((count + 1))
    fi
done
echo "Total of $count files executable"
