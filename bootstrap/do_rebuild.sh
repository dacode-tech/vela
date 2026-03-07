#!/bin/bash
exec > /Users/mouse/RPM/vela/bootstrap/rebuild.log 2>&1

echo "=== Building velac0 ==="
cd /Users/mouse/RPM/vela/bootstrap/stage0
go build -o velac0 ./cmd/velac0/
echo "velac0 build exit: $?"
ls -la velac0

echo "=== Building velac1 ==="
cd /Users/mouse/RPM/vela/bootstrap/stage1
PATH="/Users/mouse/RPM/vela/bootstrap/stage0:$PATH:/opt/homebrew/opt/llvm/bin"
export PATH
bash build.sh 2>&1 | tail -5

echo "=== Testing velac1 ==="
timeout 3 ./velac1 2>&1
echo "velac1 exit: $?"

echo "=== DONE ==="
