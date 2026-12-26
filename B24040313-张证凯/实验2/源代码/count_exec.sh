#!/bin/bash
count=0
for i in *
do
    if test -f "$i" && test -x "$i"
    then
        count=`expr $count + 1`
    fi
done
echo "Total of $count files executable"
