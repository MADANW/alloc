#!/bin/bash
# Bootstrap git + GitHub for custom-allocator
set -e

# Ensure homebrew binaries are on PATH
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

cd "$(dirname "$0")"

echo "==> Cleaning any stale git state..."
rm -rf .git

echo "==> Initialising git repo..."
git init
git config user.email "adan.mohamed.w@gmail.com"
git config user.name "MADANW"

echo "==> Staging files..."
git add .

echo "==> Committing..."
git commit -m "feat: initial custom pool allocator with Valgrind test harness"

echo "==> Creating GitHub repo and pushing..."
gh repo create MADANW/custom-allocator --public --source=. --remote=origin --push

echo ""
echo "========================================"
echo " Done!  https://github.com/MADANW/custom-allocator"
echo "========================================"
read -rp "Press Enter to close this window..."
