#!/usr/bin/env bash
#
# update.sh — push a new version of the dashboard after you replace index.html.
# GitHub Actions redeploys automatically on push (usually live in under a minute).
#
set -euo pipefail
git add -A
git commit -qm "Update Command Center — $(date '+%Y-%m-%d %H:%M')" || { echo "Nothing changed."; exit 0; }
git push -q
echo "Pushed. Watch the Actions tab; your URL refreshes in ~1 minute."
