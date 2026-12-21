#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-$HOME/.local/bin}"
rm -f "$TARGET_DIR/mac-dock-profiles"
echo "Removed $TARGET_DIR/mac-dock-profiles"
echo "Saved profiles and backups remain in ~/.config/mac-dock-profiles (delete manually if desired)."
