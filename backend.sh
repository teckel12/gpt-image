#!/usr/bin/env bash
# Start the Flask API.

set -euo pipefail

cd -- "$(dirname -- "$0")"
if [[ ! -x .venv/bin/python ]]; then
    printf 'Virtual environment not found. Run ./setup.sh first.\n' >&2
    exit 1
fi

printf 'Starting Flask API at http://127.0.0.1:5050\n'
exec .venv/bin/python -m backend
