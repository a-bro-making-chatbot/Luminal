#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$ROOT/src/luminal"
BIN_DIR="${HOME}/.local/bin"
TARGET="$BIN_DIR/luminal"

if [[ ! -f "$SOURCE" ]]; then
  printf 'Error: cannot find %s\n' "$SOURCE" >&2
  exit 1
fi

mkdir -p "$BIN_DIR"
if [[ -e "$TARGET" ]]; then
  printf 'An existing installation was found at %s\n' "$TARGET"
  printf 'Replace it? [y/N] '
  IFS= read -r answer
  case "$answer" in y|Y|yes|YES) ;; *) printf 'Installation cancelled.\n'; exit 0 ;; esac
fi
install -m 755 "$SOURCE" "$TARGET"

PROFILE="${HOME}/.bashrc"
if [[ -f "$HOME/.zshrc" && "${SHELL##*/}" == "zsh" ]]; then PROFILE="$HOME/.zshrc"; fi
mkdir -p "$(dirname -- "$PROFILE")"
if ! grep -Fq 'export PATH="$HOME/.local/bin:$PATH"' "$PROFILE" 2>/dev/null; then
  printf '\n# Luminal\nexport PATH="$HOME/.local/bin:$PATH"\n' >> "$PROFILE"
fi

printf '\nLuminal installed to %s\n' "$TARGET"
printf 'Restart your terminal, or run: source %s\n' "$PROFILE"
printf 'Then start Luminal with: luminal\n'
