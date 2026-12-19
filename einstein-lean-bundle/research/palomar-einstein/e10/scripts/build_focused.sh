#!/usr/bin/env bash
# Serialized coordinator-recovered E10 gate; no network or Lake dependency writes.
set -euo pipefail
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT"
active="$( (ps -C lean -C lake -o comm= 2>/dev/null || true) | wc -l )"
if (( active >= 2 )); then
  printf 'E10 resource refusal: active_compilers=%s; no build started\n' "$active" >&2
  exit 75
fi
lean --version
mathlib_head=$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)
test "$mathlib_head" = 56a005855ea17e0b0958f73ec801ae140b0a1679
mkdir -p .scratch/olean logs
export LEAN_PATH="$ROOT/.scratch/olean:$LEAN_PATH"
run() {
  local name=$1 src=$2
  local out=".scratch/olean/${src%.lean}.olean"
  local log="logs/${name}.log"
  mkdir -p "$(dirname "$out")"
  {
    printf 'command=lean -j1 -o %s %s\n' "$out" "$src"
    printf 'mathlib_head=%s\n' "$mathlib_head"
    lean --version
    sha256sum "$src"
  } > "$log"
  local status
  if /usr/bin/time -f 'elapsed_s=%e maxrss_kb=%M exit=%x' lean -j1 -o "$out" "$src" >> "$log" 2>&1; then
    status=0
  else
    status=$?
  fi
  printf 'exit_status=%s\n' "$status" >> "$log"
  cat "$log"
  return "$status"
}
run 01-historical PalomarEinstein/E10/Historical/Conservation.lean
run 02-public PalomarEinstein/E10/Conservation.lean
run 03-controls PalomarEinstein/E10/Controls.lean
run 04-umbrella PalomarEinstein/E10.lean
run 05-audit PalomarEinstein/E10/Audit.lean
python3 scripts/verify_artifacts.py
