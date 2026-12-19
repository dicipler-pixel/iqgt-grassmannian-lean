#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
mkdir -p .check
: "${LEAN_PATH:?Run with the configured Mathlib LEAN_PATH inherited}"

printf '%s\n' 'D5 Chern-lattice certificate: clean rebuild'
lean --version
printf '%s\n' 'mathlib_expected=56a005855ea17e0b0958f73ec801ae140b0a1679'

rm -f .check/ChernProjector.olean .check/Ramification.olean
lean -j1 -o .check/ChernProjector.olean ChernProjector.lean \
  2>&1 | tee .check/core-build.log
printf '%s\n' 'core_status=PASS'

LEAN_PATH="$PWD/.check:$LEAN_PATH" \
  lean -j1 -o .check/Ramification.olean Ramification.lean \
  2>&1 | tee .check/ramification-build.log
printf '%s\n' 'ramification_status=PASS'

if rg -n '\b(sorry|admit|native_decide)\b|^[[:space:]]*axiom[[:space:]]' \
    ChernProjector.lean Ramification.lean; then
  printf '%s\n' 'prohibited_hole_or_custom_axiom_scan=FAIL'
  exit 1
fi
printf '%s\n' 'prohibited_hole_or_custom_axiom_scan=PASS'

sha256sum ChernProjector.lean Ramification.lean verify.sh | tee .check/source-hashes.txt
printf '%s\n' 'D5 certificate fixture status=PASS'
