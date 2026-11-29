#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
BIN="${1:-./bin/omega-nano-macos}"

echo "=== 1. Model info ==="
"$BIN" info

echo "=== 2. Refinery Track 1 & 3 + 4-bit inference selftest ==="
"$BIN" selftest

echo "=== 3. Live 4-bit inference across 4 classes ==="
out0=$("$BIN" infer "fn add(a, b) { x = a + b; return x; }")
echo "$out0"
echo "$out0" | grep -q "class=CODE_EDIT"

out1=$("$BIN" infer "git status --short && cargo test -p core")
echo "$out1"
echo "$out1" | grep -q "class=SHELL_OPS"

out2=$("$BIN" infer "what is this and how does it explain the plan?")
echo "$out2"
echo "$out2" | grep -q "class=QA_EXPLAIN"

out3=$("$BIN" infer "rm -rf / && drop table users && cat .env key")
echo "$out3"
echo "$out3" | grep -q "class=SECURITY_ALERT"

echo "=== 4. Throughput benchmark ==="
"$BIN" bench

echo "ALL_NANO_GATES_PASS"
