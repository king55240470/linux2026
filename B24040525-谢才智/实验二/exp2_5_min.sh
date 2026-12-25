#!/bin/bash
# 实验二 3-3：从若干数中寻找最小值

smallest=10000

for i in 8 2 18 0 -3 87
do
    if test $i -lt $smallest
    then
        smallest=$i
    fi
done

echo $smallest
