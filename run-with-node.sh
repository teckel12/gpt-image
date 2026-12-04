#!/usr/bin/env bash
# Run a command with the Node.js version pinned in .nvmrc.

set -euo pipefail

cd "$(dirname "$0")"
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
if [[ ! -s "$NVM_DIR/nvm.sh" ]]; then
    printf 'nvm not found. Install nvm before running npm commands.\n' >&2
    exit 1
fi

source "$NVM_DIR/nvm.sh"
nvm use
exec "$@"
