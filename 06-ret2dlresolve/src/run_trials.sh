#!/usr/bin/env bash
set -u
cd "$(dirname "$0")/.." || exit 1
for i in 1 2 3; do
  echo
  echo "===== trial $i ====="
  set +e
  ../../.venv/bin/python src/exploit_ret2dlresolve.py --binary work/pwn200_partial_relro_32
  echo "trial $i script rc=$?"
done
