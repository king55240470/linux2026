#!/bin/bash
set -e
unset var1 var2
var1="welcome to use local variable"
var2="I am global varible"
export var2
bash -c 'echo "$var1"; echo "$var2"'
echo "$var1"
echo "$var2"
