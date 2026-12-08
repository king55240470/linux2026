#!/usr/bin/env bash
set -euo pipefail

unset var1 var2
var1='welcome to use local variable'
var2='I am a global variable'
export var2

bash -c 'printf "child var1=<%s>\nchild var2=<%s>\n" "$var1" "$var2"'
printf 'parent var1=<%s>\nparent var2=<%s>\n' "$var1" "$var2"
