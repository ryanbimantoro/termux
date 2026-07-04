#!/data/data/com.termux/files/usr/bin/bash

set -e

FONT="assets/fonts/JetBrainsMonoNerdFont-Regular.ttf"
TARGET="$HOME/.termux/font.ttf"

echo "==> Installing JetBrains Mono Nerd Font..."

mkdir -p "$HOME/.termux"

cp "$FONT" "$TARGET"

echo

echo "Font installed successfully."

echo

echo "Restart Termux to apply the new font."

echo

echo "Run: exit"
