#!/usr/bin/env bash
set -euo pipefail
pkill -f "http.server 8081" || true
pkill -f "build_and_serve_web" || true
export PATH="/home/river/sdk/bin:/home/river/sdk/flutter/bin:$PATH"
cd /mnt/c/Users/river/apps-local/trivia-books
flutter build web --release
cd build/web
python3 -m http.server 8081
