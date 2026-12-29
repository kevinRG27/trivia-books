#!/usr/bin/env bash
set -euo pipefail
VENV=/home/river/sdk/venv
if [ ! -x "$VENV/bin/python" ]; then
  python3 -m venv "$VENV" || {
    cd /tmp
    curl -fsSL https://bootstrap.pypa.io/get-pip.py -o get-pip.py
    python3 get-pip.py --user --break-system-packages
    python3 -m pip install --user --break-system-packages pillow
    python3 -c "import PIL; print(PIL.__version__)"
    exit 0
  }
fi
"$VENV/bin/pip" install pillow
"$VENV/bin/python" -c "import PIL; print(PIL.__version__)"
