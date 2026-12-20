#!/bin/bash
# 把命令打到虚机里的 gnome-terminal：先清行，再输入，再回车
export DISPLAY=:0
WID=$(xdotool search --class gnome-terminal | head -1)
if [ -z "$WID" ]; then echo "no-terminal"; exit 1; fi
xdotool windowactivate --sync "$WID" 2>/dev/null
sleep 0.4
xdotool key --clearmodifiers ctrl+u
sleep 0.2
xdotool type --delay 30 "$1"
sleep 0.3
xdotool key Return
echo "typed: $1"