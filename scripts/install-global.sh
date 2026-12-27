#!/usr/bin/env bash
set -euo pipefail

if ! command -v npm >/dev/null 2>&1; then
  echo "Error: npm is required. Install Node.js and npm first." >&2
  exit 1
fi

npm install -g ui-ux-pro-max-cli
uipro init --ai universal --global
