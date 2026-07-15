#!/bin/bash
# Find gh and push custom-allocator to GitHub
cd ~/projects/custom-allocator

# Load the user's shell environment to pick up full PATH
[ -f ~/.zshrc ] && source ~/.zshrc 2>/dev/null
[ -f ~/.zprofile ] && source ~/.zprofile 2>/dev/null
[ -f ~/.bash_profile ] && source ~/.bash_profile 2>/dev/null

# Also search common install locations
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:/usr/local/sbin:$HOME/.local/bin:$HOME/bin:/opt/local/bin:$PATH"

echo "==> Looking for gh CLI..."
GH_BIN=$(command -v gh 2>/dev/null)
if [ -z "$GH_BIN" ]; then
    # Broader search
    GH_BIN=$(find /opt/homebrew /usr/local /opt/local "$HOME/.local" "$HOME/bin" /Applications \
              -name "gh" -type f -perm +111 2>/dev/null | head -1)
fi

if [ -z "$GH_BIN" ]; then
    echo ""
    echo "ERROR: gh CLI not found on this system."
    echo "Install it with:  brew install gh"
    echo "Then re-run this script."
    read -rp "Press Enter to close..."
    exit 1
fi

echo "Found: $GH_BIN"
"$GH_BIN" --version

echo ""
echo "==> Checking auth..."
"$GH_BIN" auth status || { echo "Run: gh auth login"; read -rp "Press Enter..."; exit 1; }

echo ""
echo "==> Creating repo and pushing..."
"$GH_BIN" repo create MADANW/custom-allocator --public --source=. --remote=origin --push

echo ""
echo "========================================"
echo " Done!  https://github.com/MADANW/custom-allocator"
echo "========================================"
read -rp "Press Enter to close..."
