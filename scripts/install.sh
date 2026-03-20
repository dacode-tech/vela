#!/bin/sh
# install.sh — Install the Vela compiler
#
# Usage:
#   ./scripts/install.sh                  # install to /usr/local/bin
#   ./scripts/install.sh /opt/vela/bin    # install to custom prefix
#   DESTDIR=/staging ./scripts/install.sh # staged install for packaging
#
# Prerequisites:
#   bazel build //bootstrap/stage2:vela

set -eu

INSTALL_DIR="${1:-/usr/local/bin}"
DESTDIR="${DESTDIR:-}"
TARGET_DIR="${DESTDIR}${INSTALL_DIR}"

# Resolve workspace root from script location
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
WORKSPACE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

# Find the built binary
BINARY="${WORKSPACE_ROOT}/bazel-bin/bootstrap/stage2/vela_bin"
if [ ! -f "$BINARY" ]; then
    echo "Error: $BINARY not found."
    echo "Run: cd $WORKSPACE_ROOT && bazel build //bootstrap/stage2:vela"
    exit 1
fi

# Verify the binary works
if ! "$BINARY" --version > /dev/null 2>&1; then
    echo "Error: $BINARY --version failed"
    exit 1
fi

VERSION=$("$BINARY" --version 2>&1)
echo "Installing: $VERSION"

# Create target directory
mkdir -p "$TARGET_DIR"

# Install
cp "$BINARY" "${TARGET_DIR}/vela"
chmod 755 "${TARGET_DIR}/vela"

echo "Installed to ${TARGET_DIR}/vela"

# Verify installation
if command -v "${TARGET_DIR}/vela" > /dev/null 2>&1; then
    echo "Verification: $(${TARGET_DIR}/vela --version 2>&1)"
fi
