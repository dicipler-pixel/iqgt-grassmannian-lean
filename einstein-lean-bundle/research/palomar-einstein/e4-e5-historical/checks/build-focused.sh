#!/usr/bin/env bash
# Sequential focused build: one Lean process, one thread, no network mutation.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD="$ROOT/build-focused"
mkdir -p "$BUILD"
export LEAN_PATH="$BUILD${LEAN_PATH:+:$LEAN_PATH}"
modules=(
  PalomarEinstein/E4/Contraction
  PalomarEinstein/E4/TraceReversal
  PalomarEinstein/E4/DimensionControls
  PalomarEinstein/E4/Perihelion
  PalomarEinstein/E4/FoundationCorrections
  PalomarEinstein/E4
  PalomarEinstein/E5/Lorentz
  PalomarEinstein/E5/Measurements
  PalomarEinstein/E5/Fizeau
  PalomarEinstein/E5/Conventions
  PalomarEinstein/E5/AppendixControls
  PalomarEinstein/E5
)
lean --version
for module in "${modules[@]}"; do
  source="$ROOT/$module.lean"
  object="$BUILD/$module.olean"
  mkdir -p "$(dirname "$object")"
  printf '\nMODULE=%s\nSOURCE_SHA256=' "$module"
  sha256sum "$source" | cut -d' ' -f1
  printf 'COMMAND=lean -j 1 -o %q %q\n' "$object" "$source"
  /usr/bin/time -f 'ELAPSED=%e MAXRSS=%M' lean -j 1 -o "$object" "$source"
  printf 'EXIT_STATUS=0\n'
done
