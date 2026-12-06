#!/bin/sh
echo  "Enter the first integer:"
read first
echo  "Enter the second integer:"
read second
if [ "$first" -gt "$second" ]
    then
       echo "$first is greater than $second"
    elif [ "$first" -lt "$second" ]
then
    echo "$FIRST is less than $second"
else
    echo "$FIRST is equal to $second"
fi
