#!/bin/bash
set -e

echo "=== Step 1: Building velac0 ==="
cd /Users/mouse/RPM/vela/bootstrap/stage0
go build -o velac0 ./cmd/velac0/
echo "velac0 built OK"

echo "=== Step 2: Building velac1 ==="
cd /Users/mouse/RPM/vela/bootstrap/stage1
PATH="/Users/mouse/RPM/vela/bootstrap/stage0:$PATH:/opt/homebrew/opt/llvm/bin"
export PATH
bash build.sh 2>&1 | grep -E '(Error|error|Linking|Built|Success|warning:)' | head -20

echo "=== Step 3: Testing velac1 ==="
timeout 3 ./velac1 2>&1 || true
echo "EXIT CODE: $?"
echo "=== DONE ==="
