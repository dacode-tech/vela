#!/bin/bash
# Vela build entrypoint — applies resource limits before running the command.
# Limits prevent runaway allocations from crashing the Docker host.
# Docker --memory flag handles physical RAM; ulimits protect against fork bombs
# and FD exhaustion.
set -euo pipefail

# Virtual memory limit (KB) — only set if explicitly requested.
# NOTE: Don't use VMEM limits with Bazel — the JVM needs large virtual address
# space for thread stacks + mmap. Docker --memory handles physical RAM limits.
if [ -n "${VELA_ULIMIT_VMEM:-}" ] && [ "$VELA_ULIMIT_VMEM" != "0" ]; then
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

# Disable per-process ulimit -v in Bazel rules when running inside Docker.
# Docker --memory flag provides memory protection; ulimit -v limits virtual
# address space which includes JVM/mmap overhead and is too restrictive.
export VELA_ULIMIT_VMEM=0

echo "[vela-builder] Resource limits:"
echo "  Virtual memory: $(ulimit -v) KB"
echo "  Max processes:  $(ulimit -u)"
echo "  Open files:     $(ulimit -n)"
echo ""

exec "$@"
