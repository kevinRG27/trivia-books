#!/usr/bin/env bash
set -euo pipefail
cd /mnt/c/Users/river/apps-local/trivia-books
git status
echo '--- remotes ---'
git remote -v
echo '--- identity ---'
git config --get user.name || true
git config --get user.email || true
echo '--- credential ---'
git config --get credential.helper || true
ls -la ~/.git-credentials 2>/dev/null || true
