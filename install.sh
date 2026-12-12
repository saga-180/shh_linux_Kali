#!/usr/bin/env bash
set -Eeuo pipefail
ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
if [[ -n "${PREFIX:-}" && -d "$PREFIX/bin" ]]; then TARGET_DIR="$PREFIX/bin"; else TARGET_DIR="$HOME/.local/bin"; fi
mkdir -p "$TARGET_DIR"
install -m 755 "$ROOT_DIR/linux" "$TARGET_DIR/linux"
echo "Installed command: linux"
if [[ ":$PATH:" != *":$TARGET_DIR:"* ]]; then
  echo "Add this directory to PATH: $TARGET_DIR"
  if [[ -z "${PREFIX:-}" ]]; then
    echo "For Bash add to ~/.bashrc: export PATH=\"$TARGET_DIR:\$PATH\""
    echo "For Zsh add the same line to ~/.zshrc."
  fi
fi
echo "Run: linux"
