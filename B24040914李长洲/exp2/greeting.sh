#!/bin/bash
# Experiment 2: greet according to the current system hour.
# An optional two-digit hour may be supplied for repeatable boundary tests.

if (( $# > 1 )); then
    echo "Usage: $0 [HH]" >&2
    exit 2
fi

if (( $# == 1 )); then
    hour=$1
else
    hour=$(date +%H)
fi

if [[ ! $hour =~ ^[0-9]{1,2}$ ]] || (( 10#$hour > 23 )); then
    echo "Error: hour must be between 00 and 23." >&2
    exit 2
fi
hour=$(printf '%02d' "$((10#$hour))")

# Same time bands as the laboratory handout:
# 01-11 morning, 12-17 afternoon, 18-23 and 00 evening.
case "$hour" in
    0[1-9]|1[01]) echo "Good morning !!" ;;
    1[234567])    echo "Good afternoon !!" ;;
    *)             echo "Good evening !!" ;;
esac
