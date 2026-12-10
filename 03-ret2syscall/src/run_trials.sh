#!/usr/bin/env bash
# 复现 ret2syscall 的 3 次利用。
set -u
cd "$(dirname "$0")/.." || exit 1

for i in 1 2 3; do
    echo
    echo "===== trial $i ====="
    set +e
    ./src/exploit_ret2syscall.py
    rc=$?
    echo "trial $i script rc=$rc"
done
