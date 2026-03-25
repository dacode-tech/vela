#!/usr/bin/env bash
# Build the Vela VS Code extension VSIX.
# Usage: ./package_vsix.sh [--install]
set -euo pipefail

cd "$(dirname "$0")"

if [ ! -d node_modules ]; then
    echo "Installing dependencies..."
    npm install --prefer-offline 2>/dev/null || npm install
fi

echo "Bundling with esbuild..."
npx esbuild src/extension.ts \
    --bundle \
    --outfile=out/extension.js \
    --external:vscode \
    --format=cjs \
    --platform=node \
    --minify \
    --sourcemap

echo "Packaging VSIX..."
npx @vscode/vsce package --skip-license 2>&1

VSIX=$(ls -t *.vsix 2>/dev/null | head -1)
if [ -z "$VSIX" ]; then
    echo "ERROR: No .vsix file produced" >&2
    exit 1
fi
echo "Built: $VSIX"

if [ "${1:-}" = "--install" ]; then
    CODE="${VSCODE_PATH:-/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code}"
    if [ -x "$CODE" ]; then
        "$CODE" --install-extension "$VSIX"
        echo "Installed in VS Code"
    else
        echo "VS Code CLI not found. Install manually: code --install-extension $VSIX"
    fi
fi
