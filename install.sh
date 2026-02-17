#!/usr/bin/env bash
# Install claude-auto to ~/.local/bin

set -e

INSTALL_DIR="${HOME}/.local/bin"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$INSTALL_DIR"
cp "$SCRIPT_DIR/claude-auto" "$INSTALL_DIR/claude-auto"
chmod +x "$INSTALL_DIR/claude-auto"

# Check if ~/.local/bin is in PATH
if ! echo "$PATH" | tr ':' '\n' | grep -qx "$INSTALL_DIR"; then
  echo "Warning: $INSTALL_DIR is not in your PATH."
  echo "Add this to your shell profile (~/.zshrc or ~/.bashrc):"
  echo ""
  echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
  echo ""
fi

echo "Installed claude-auto to $INSTALL_DIR/claude-auto"
echo "Run 'claude-auto' to get started."
