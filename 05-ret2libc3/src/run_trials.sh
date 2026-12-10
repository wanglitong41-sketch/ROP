#!/usr/bin/env bash
# 复现 ret2libc3 的 3 次两阶段利用（每次 ASLR 不同）。
set -u
cd "$(dirname "$0")/.." || exit 1

for i in 1 2 3; do
    echo
    echo "===== trial $i ====="
    set +e
    ./src/exploit_ret2libc3.py
    rc=$?
    echo "trial $i script rc=$rc"
done
