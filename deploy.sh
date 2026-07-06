#!/usr/bin/env bash
#
# deploy.sh — publish the Command Center to GitHub Pages in one command.
#
# What it does:
#   1. Initializes a git repo here (if not already one)
#   2. Creates a NEW public GitHub repo under your account
#   3. Pushes these files to it
#   4. Turns on GitHub Pages (built by the included Actions workflow)
#   5. Prints your live URL
#
# Prerequisites (one-time):
#   - git            → https://git-scm.com/downloads
#   - GitHub CLI     → https://cli.github.com   (then run: gh auth login)
#
# Usage:
#   ./deploy.sh                 # repo name defaults to "command-center"
#   ./deploy.sh my-repo-name    # or pass your own name
#
set -euo pipefail

REPO_NAME="${1:-command-center}"

echo "==> Checking GitHub login..."
gh auth status >/dev/null 2>&1 || { echo "Not logged in. Run: gh auth login"; exit 1; }

echo "==> Preparing git repo..."
git init -q
git add -A
git commit -qm "Command Center — initial deploy" || echo "   (nothing new to commit)"
git branch -M main

echo "==> Creating GitHub repo '$REPO_NAME' and pushing..."
gh repo create "$REPO_NAME" --public --source=. --remote=origin --push

echo "==> Enabling GitHub Pages (via Actions)..."
# Set Pages build type to the workflow we ship in .github/workflows/deploy.yml
gh api -X POST "repos/{owner}/{repo}/pages" -f build_type=workflow >/dev/null 2>&1 \
  || gh api -X PUT "repos/{owner}/{repo}/pages" -f build_type=workflow >/dev/null 2>&1 \
  || echo "   (Pages may already be enabled — check Settings → Pages)"

echo ""
echo "==> Done. The Actions tab will show the deploy finishing in ~1 minute."
OWNER="$(gh api user --jq .login)"
echo "==> Your live URL will be:"
echo "    https://${OWNER}.github.io/${REPO_NAME}/"
echo ""
echo "To update later: edit index.html, then run  ./update.sh  (or just git push)."
