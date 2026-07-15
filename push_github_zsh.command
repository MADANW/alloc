#!/bin/zsh -l
# Runs as a zsh login shell → sources .zprofile + .zshrc → full PATH
cd ~/projects/custom-allocator

echo "==> Shell PATH:"
echo "$PATH" | tr ':' '\n' | head -20
echo ""

echo "==> Searching for gh..."
GH=$(command -v gh 2>/dev/null)
if [ -z "$GH" ]; then
    GH=$(whence -p gh 2>/dev/null)
fi
if [ -z "$GH" ]; then
    echo "gh not found in PATH."
    echo ""
    echo "To finish setup, run these commands in your terminal:"
    echo "  brew install gh"
    echo "  gh auth login"
    echo "  cd ~/projects/custom-allocator"
    echo "  gh repo create MADANW/custom-allocator --public --source=. --remote=origin --push"
    read -rp "Press Enter to close..."
    exit 1
fi

echo "Found gh at: $GH"
"$GH" --version

echo ""
echo "==> Checking auth..."
"$GH" auth status || { echo "Run: gh auth login"; read -rp "Press Enter..."; exit 1; }

echo ""
echo "==> Creating repo and pushing..."
"$GH" repo create MADANW/custom-allocator --public --source=. --remote=origin --push

echo ""
echo "========================================"
echo " Done!  https://github.com/MADANW/custom-allocator"
echo "========================================"
read -rp "Press Enter to close..."
