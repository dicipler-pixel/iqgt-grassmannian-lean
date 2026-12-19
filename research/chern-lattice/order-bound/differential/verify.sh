#!/usr/bin/env bash
# Rebuild only the copied D4 support and corrected candidate; this is not a
# global Weierstrass order-count or topological-degree certificate.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
: "${LEAN_PATH:?Use the configured inherited LEAN_PATH}"
mkdir -p .check
printf 'lean_version='; lean --version
printf 'mathlib_revision='; git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD
export LEAN_PATH="$PWD/.check:$LEAN_PATH"
for src in PeriodicModel GlobalDifferential SignedFiber SphereGraph GlobalDegree; do
  rm -f ".check/$src.olean"
  lean -j1 -o ".check/$src.olean" "support/$src.lean" > ".check/$src-build.log" 2>&1
  printf 'PASS copied support %s\n' "$src"
done
rm -f .check/Regularity.olean
lean -j1 -o .check/Regularity.olean Regularity.lean > .check/Regularity-build.log 2>&1
printf 'PASS corrected candidate Regularity\n'
lean -j1 RegularityAudit.lean > .check/RegularityAudit.log 2>&1
printf 'PASS axiom audit RegularityAudit\n'
if rg -n '\b(sorry|sorryAx|admit|native_decide|axiom|unsafe)\b' Regularity.lean RegularityAudit.lean support/*.lean; then
  printf '%s\n' 'forbidden Lean construct found' >&2
  exit 1
fi
if rg -n 'sorryAx|declaration uses' .check/*-build.log .check/RegularityAudit.log; then
  printf '%s\n' 'unexpected failed dependency body' >&2
  exit 1
fi
sha256sum Regularity.lean RegularityAudit.lean support/*.lean verify.sh > .check/source-hashes.txt
printf '%s\n' 'D4 differential helper only: PASS. No global degree/order-count theorem is asserted.'
