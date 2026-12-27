#!/usr/bin/env bash
set -euo pipefail

UIPRO_VERSION="${UIPRO_VERSION:-2.15.0}"

if ! command -v npm >/dev/null 2>&1; then
  echo "Error: npm is required. Install Node.js and npm first." >&2
  exit 1
fi

if [ ! -f package.json ] && [ ! -d .git ]; then
  echo "Warning: run this from the root of the target application repository." >&2
fi

npm exec --yes --package="ui-ux-pro-max-cli@${UIPRO_VERSION}" -- uipro init --ai universal

echo "UI UX Pro Max installed into .agents/skills/ for this project."
echo "Restart or reload your AI coding assistant so it discovers the skill."
