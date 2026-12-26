#!/bin/bash
set -eu
echo *
echo "*"
var3="*"
echo $var3
echo "$var3"
echo '$var3'
var4=`ls -l`
echo "$var4"
var5=ls
echo "`$var5`"
