#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [ -x /opt/homebrew/bin/python3 ]; then export PATH="/opt/homebrew/bin:$PATH"; fi
python3 -IB skills/voxel-story-director/scripts/install.py "$@"
