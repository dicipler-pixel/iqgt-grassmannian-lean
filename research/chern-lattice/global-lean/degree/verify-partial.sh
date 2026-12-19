#!/usr/bin/env bash
# Verify the partial signed-fiber/chart evidence. This is NOT a full degree proof.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
: "${LEAN_PATH:?Use the configured inherited LEAN_PATH}"
mkdir -p .check
printf 'lean_version='; lean --version
printf 'mathlib_revision='; git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD
export LEAN_PATH="$PWD/.check:$LEAN_PATH"
for src in PeriodicModel GlobalDifferential SignedFiber SphereGraph GlobalDegree; do
  rm -f ".check/$src.olean"
  lean -j1 -o ".check/$src.olean" "$src.lean" > ".check/$src-build.log" 2>&1
  printf 'PASS %s\n' "$src"
done
if rg -n 'sorryAx|declaration uses' .check/*-build.log; then
  printf '%s\n' 'unexpected failed dependency body' >&2
  exit 1
fi
printf '%s\n' 'Partial topology certificate: PASS. No global degree or Chern integer is asserted here.'
sha256sum PeriodicModel.lean GlobalDifferential.lean SignedFiber.lean SphereGraph.lean GlobalDegree.lean verify-partial.sh > .check/source-hashes.txt
