#!/usr/bin/env bash
set -Eeuo pipefail

REPO_RAW="https://raw.githubusercontent.com/saga-180/shh_linux_Kali/main"
if [[ -n "${PREFIX:-}" && -d "$PREFIX/bin" ]]; then
  TARGET_DIR="$PREFIX/bin"
else
  TARGET_DIR="$HOME/.local/bin"
fi

mkdir -p "$TARGET_DIR"
tmp="$(mktemp "${TMPDIR:-/tmp}/linux-kali.XXXXXX")"
trap 'rm -f "$tmp"' EXIT

url="$REPO_RAW/linux"
if command -v curl >/dev/null 2>&1; then
  curl -fsSL --proto '=https' --tlsv1.2 "$url" -o "$tmp"
elif command -v wget >/dev/null 2>&1; then
  wget -q --https-only "$url" -O "$tmp"
else
  echo "Install curl or wget, then run this installer again." >&2
  exit 1
fi

bash -n "$tmp"
install -m 755 "$tmp" "$TARGET_DIR/linux"

echo "Installed successfully: $TARGET_DIR/linux"
if [[ "$TARGET_DIR" == "$HOME/.local/bin" && ":$PATH:" != *":$TARGET_DIR:"* ]]; then
  echo "Add $TARGET_DIR to PATH to run 'linux' from any directory."
fi
echo "Run: linux"
