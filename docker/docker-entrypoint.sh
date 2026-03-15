#!/bin/bash
# Vela build entrypoint — applies resource limits before running the command.
# Limits prevent runaway allocations from crashing the Docker host.
set -euo pipefail

# Apply ulimits (soft limits — processes can lower but not raise)
# Virtual memory limit (KB) — prevents infinite allocation
if [ -n "${VELA_ULIMIT_VMEM:-}" ]; then
    ulimit -v "$VELA_ULIMIT_VMEM" 2>/dev/null || true
fi

# Max user processes — prevents fork bombs
if [ -n "${VELA_ULIMIT_NPROC:-}" ]; then
    ulimit -u "$VELA_ULIMIT_NPROC" 2>/dev/null || true
fi

# Open file descriptors — Bazel needs many
if [ -n "${VELA_ULIMIT_NOFILE:-}" ]; then
    ulimit -n "$VELA_ULIMIT_NOFILE" 2>/dev/null || true
fi

echo "[vela-builder] Resource limits:"
echo "  Virtual memory: $(ulimit -v) KB"
echo "  Max processes:  $(ulimit -u)"
echo "  Open files:     $(ulimit -n)"
echo ""

exec "$@"
