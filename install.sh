#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-$HOME/.local/bin}"

mkdir -p "$TARGET_DIR"
cp "$SCRIPT_DIR/bin/mac-dock-profiles" "$TARGET_DIR/mac-dock-profiles"
chmod +x "$TARGET_DIR/mac-dock-profiles"

echo "Installed mac-dock-profiles to $TARGET_DIR/mac-dock-profiles"
if [[ ":$PATH:" != *":$TARGET_DIR:"* ]]; then
  echo "Add this to your ~/.zshrc:"
  echo "  export PATH=\"$TARGET_DIR:\$PATH\""
fi
