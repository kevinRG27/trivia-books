#!/usr/bin/env bash
set -euo pipefail
ROOT=/mnt/c/Users/river/apps-local/trivia-books
SRC=/mnt/c/Users/river/.cursor/projects/c-Users-river-apps-local/assets/trivia-books-icon-1024.jpg
mkdir -p "$ROOT/assets/icon"
cp "$SRC" "$ROOT/assets/icon/app_icon_source.jpg"
python3 "$ROOT/tool/generate_icons.py"
ls -l "$ROOT/assets/icon"
