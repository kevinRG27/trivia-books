#!/usr/bin/env bash
set -euo pipefail
export PATH="/home/river/sdk/bin:/home/river/sdk/flutter/bin:$PATH"
cd /mnt/c/Users/river/apps-local/trivia-books
flutter pub get
flutter analyze
flutter test
