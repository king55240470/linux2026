#!/usr/bin/env bash
set -euo pipefail

work=$(mktemp -d)
trap 'rm -f -- "$work/alpha.txt" "$work/beta.txt"; rmdir -- "$work"' EXIT
cd "$work"
touch alpha.txt beta.txt

var3='*'
printf 'echo * => '; echo *
printf 'echo "*" => '; echo "*"
printf 'echo $var3 => '; echo $var3
printf 'echo "$var3" => '; echo "$var3"
printf "echo '\$var3' => "; echo '$var3'

var4=`ls -l`
printf 'command substitution (ls -l)\n%s\n' "$var4"
var5=ls
printf 'command from var5 => %s\n' "`$var5`"
