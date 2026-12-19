#!/usr/bin/env bash
set -euo pipefail
script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
lane=$(CDPATH= cd -- "$script_dir/.." && pwd)
repo=$(CDPATH= cd -- "$lane/../../.." && pwd)

(
  cd "$repo"
  sha256sum -c research/palomar-einstein/e13/manifest/retained-primary.sha256
  sha256sum -c research/palomar-einstein/e13/manifest/retained-reading-aids.sha256
)
cd "$lane"
sha256sum -c manifest/evidence.sha256
python3 scripts/historical_derivations.py
python3 scripts/verify_controls.py
printf 'E13 evidence and symbolic gate: PASS\n'
