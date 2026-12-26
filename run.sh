#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -m unittest discover -s tests/reference
python3 scripts/check_lean_surface.py
python3 scripts/check_provenance.py
python3 scripts/generate_stats.py --check
