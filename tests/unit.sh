#!/usr/bin/env bash
# usage: unit.sh <i/n>; unit cases are tests/cases/*.sh split round-robin across shards
set -euo pipefail
shard="${1:-1/1}"; i="${shard%/*}"; n="${shard#*/}"
k=0; ran=0
for f in $(ls tests/cases/*.sh | sort); do
  k=$((k+1))
  if [ $(( (k-1) % n + 1 )) -eq "$i" ]; then echo "run $f"; bash "$f"; ran=$((ran+1)); fi
done
echo "shard $shard ran $ran cases"
