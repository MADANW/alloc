#!/bin/bash
# Push custom-allocator to GitHub
export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:$PATH"

cd ~/projects/custom-allocator

echo "==> gh version check:"
which gh && gh --version || { echo "ERROR: gh CLI not found"; read -rp "Press Enter..."; exit 1; }

echo ""
echo "==> gh auth status:"
gh auth status || { echo "ERROR: gh not authenticated. Run: gh auth login"; read -rp "Press Enter..."; exit 1; }

echo ""
echo "==> Creating GitHub repo and pushing..."
gh repo create MADANW/custom-allocator --public --source=. --remote=origin --push

echo ""
echo "========================================"
echo " Done!  https://github.com/MADANW/custom-allocator"
echo "========================================"
read -rp "Press Enter to close..."
