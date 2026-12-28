#!/bin/bash
cd "$(dirname "$0")"
make clean >/dev/null 2>&1
echo "== make =="; make
echo "== filecat =="; ./filecat ../实验一/exp1.sh | head -3
echo "== listdir =="; ./listdir | head -5
echo "== chdir =="; mkdir -p /tmp/dsh_test; ./chdir /tmp/dsh_test
