#!/usr/bin/env bash
# .opencode/vela-lsp.sh — Wrapper for the Vela LSP server.
# Ensures velac2 is built before launching the LSP. If the binary is
# missing (e.g., after bazel clean), it rebuilds automatically.
set -euo pipefail

WORKSPACE_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VELAC2="$WORKSPACE_ROOT/bazel-bin/bootstrap/stage2/velac2"

if [ ! -x "$VELAC2" ]; then
    echo "vela-lsp: velac2 not found, building..." >&2
    cd "$WORKSPACE_ROOT" && bazel build //bootstrap/stage2:velac2 >&2 2>&1
fi

exec "$VELAC2" lsp
