#!/bin/bash
cd "$(dirname "$0")"
echo "== greeting =="; bash greeting.sh
echo "== min =="; bash min.sh
echo "== prime 7 =="; bash prime.sh 7
echo "== prime 9 =="; bash prime.sh 9
echo "== compare =="; printf "5\n3\n" | bash compare.sh
echo "== count_exec =="; bash count_exec.sh
