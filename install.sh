#!/usr/bin/env bash
set -Eeuo pipefail
REPO_RAW="https://raw.githubusercontent.com/saga-180/shh_linux_Kali/main"
CURRENT_LINUX="$(command -v linux 2>/dev/null || true)"
if [[ -n "$CURRENT_LINUX" && -f "$CURRENT_LINUX" && -w "$(dirname "$CURRENT_LINUX")" ]]; then
  TARGET_DIR="$(dirname "$CURRENT_LINUX")"
elif [[ -n "${PREFIX:-}" && -d "$PREFIX/bin" ]]; then
  TARGET_DIR="$PREFIX/bin"
else
  TARGET_DIR="$HOME/.local/bin"
fi
command -v bash >/dev/null 2>&1 || { echo "Bash is required." >&2; exit 1; }
if command -v curl >/dev/null 2>&1; then FETCH=(curl -fsSL --proto '=https' --tlsv1.2)
elif command -v wget >/dev/null 2>&1; then FETCH=(wget -q --https-only -O)
else echo "Install curl or wget first." >&2; exit 1; fi
mkdir -p "$TARGET_DIR"
tmp="$(mktemp "$TARGET_DIR/.linux.new.XXXXXX")"
backup=""
cleanup() { rm -f "$tmp"; }
trap cleanup EXIT
if [[ "${FETCH[0]}" == "curl" ]]; then "${FETCH[@]}" "$REPO_RAW/linux" -o "$tmp"
else "${FETCH[@]}" "$tmp" "$REPO_RAW/linux"; fi
bash -n "$tmp"
chmod 755 "$tmp"
if [[ -e "$TARGET_DIR/linux" ]]; then backup="$TARGET_DIR/linux.backup.$(date +%Y%m%d-%H%M%S)"; cp -p "$TARGET_DIR/linux" "$backup"; fi
mv -f "$tmp" "$TARGET_DIR/linux"
trap - EXIT
echo "Installed: $TARGET_DIR/linux"
bash "$TARGET_DIR/linux" --diagnose
if [[ -n "$backup" ]]; then echo "Previous version backed up to: $backup"; fi
