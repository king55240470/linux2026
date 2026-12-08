#!/usr/bin/env bash
set -euo pipefail

hour=$(date +%H)
case "$hour" in
    0[1-9]|1[01]) printf 'Good morning!\n' ;;
    1[2-7])       printf 'Good afternoon!\n' ;;
    00|1[89]|2[0-3]) printf 'Good evening!\n' ;;
    *) printf 'Invalid system hour: %s\n' "$hour" >&2; exit 1 ;;
esac
