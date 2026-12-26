#!/usr/bin/env bash
# 在自己的临时目录中复核，保留历史结果，不探测运行中的服务。
set -euo pipefail
cd -- "$(dirname -- "$0")"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
export LC_ALL=C
echo '[1/7] Files, permissions, archive and grep'
bash 03-正式实验/01-基础操作/verify.sh
echo '[2/7] Shell'
python3 03-正式实验/02-Shell/tests/test_scripts.py > "$work/tests.json"
python3 - "$work/tests.json" 03-正式实验/02-Shell/results/test-results.json <<'PY'
import json, sys
def load(path):
    with open(path) as f:
        return json.load(f)
actual, recorded = map(load, sys.argv[1:])
if actual != recorded or actual['passed'] != 80:
    raise SystemExit("Shell checks differ from saved results")
print("PASS 80/80, matches saved results")
PY
echo '[3/7] C and Make'
bash 03-正式实验/03-C/run_demo.sh
echo '[4/7] Service checker, offline'
python3 02-服务实验/test_selftest.py
echo '[5/7] pthread counter'
cc -std=c11 -Wall -Wextra -pthread 04-系统编程拓展/counter_checked.c -o "$work/counter"
"$work/counter"
echo '[6/7] Missing samples, synthetic data'
python3 05-服务器实践/replay.py
echo '[7/7] Recorded benchmarks'
python3 05-服务器实践/compare.py
echo 'PASS all offline tasks'
