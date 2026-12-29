#!/usr/bin/env bash
set -euo pipefail
export PATH="/home/river/sdk/bin:/home/river/sdk/flutter/bin:$PATH"
cd /mnt/c/Users/river/apps-local/trivia-books
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080
