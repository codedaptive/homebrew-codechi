#!/usr/bin/env bash
set -euo pipefail
exec python3 -I "$(dirname "$0")/update_formula.py" "$@"
