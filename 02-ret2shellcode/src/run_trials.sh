#!/usr/bin/env bash
# 复现 ret2shellcode 的 3 次运行时定位利用（ASLR 保持开启）。
# 依赖：src/exploit_ret2shellcode_live.py、work/ret2shellcode。
set -u
cd "$(dirname "$0")/.." || exit 1

PY="$(cd ../.. && pwd)/.venv/bin/python"
for i in 1 2 3; do
    echo
    echo "===== trial $i ====="
    "$PY" ./src/exploit_ret2shellcode_live.py
    echo "trial $i script rc=$?"
done
