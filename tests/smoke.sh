#!/bin/sh
set -eu

BIN="./mrglances"

echo "[1/4] Testing --version..."
"$BIN" --version | grep -q "mrglances"

echo "[2/4] Testing --help..."
"$BIN" --help | grep -q "Usage: mrglances"

echo "[3/4] Testing --disk..."
"$BIN" --disk | grep -q "DISK /"

echo "[4/4] Testing --json..."
"$BIN" --json | grep -q '"host":'

echo "All smoke tests passed!"
