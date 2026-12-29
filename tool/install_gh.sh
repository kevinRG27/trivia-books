#!/usr/bin/env bash
set -euo pipefail
mkdir -p /home/river/sdk/bin
cd /tmp
curl -fsSL -o gh.tgz https://github.com/cli/cli/releases/download/v2.83.2/gh_2.83.2_linux_amd64.tar.gz
tar -xzf gh.tgz
cp gh_2.83.2_linux_amd64/bin/gh /home/river/sdk/bin/gh
chmod +x /home/river/sdk/bin/gh
/home/river/sdk/bin/gh --version
