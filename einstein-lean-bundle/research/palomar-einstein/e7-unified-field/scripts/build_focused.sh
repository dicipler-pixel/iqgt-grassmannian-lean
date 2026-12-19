#!/usr/bin/env bash
# Rebuild the E7 mirror and its controls sequentially; no network or dependency mutation.
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT=$PWD

if pgrep -x lean >/dev/null || pgrep -x lake >/dev/null; then
  printf 'Compiler active; no E7 batch started. Retry after it exits.\n' >&2
  pgrep -x lean -a || true
  pgrep -x lake -a || true
  exit 75
fi
lean --version | grep -F 'Lean (version 4.35.0,' >/dev/null
mathlib_head=$(git -c safe.directory='*' -C /opt/mathlib rev-parse HEAD)
test "$mathlib_head" = 56a005855ea17e0b0958f73ec801ae140b0a1679

mkdir -p .scratch/olean/PalomarEinstein/E7
export LEAN_PATH="${LEAN_PATH}:$ROOT/.scratch/olean"
run_one() {
  local name="$1" src="$2" dep="${3:-}"
  local out=".scratch/olean/${src%.lean}.olean"
  local log="logs/${name}.log"
  {
    printf 'command: LEAN_PATH="<configured>:%s/.scratch/olean" /usr/bin/time -f "elapsed=%%e maxrss_kb=%%M exit=%%x" lean -j1 -R . -o %s %s\n' "$ROOT" "$out" "$src"
    lean --version
    printf 'mathlib_HEAD=%s\n' "$mathlib_head"
    sha256sum "$src"
    if test -n "$dep"; then sha256sum "$dep"; fi
  } > "$log"
  local status
  if /usr/bin/time -f 'elapsed=%e maxrss_kb=%M exit=%x' lean -j1 -R . -o "$out" "$src" >> "$log" 2>&1; then
    status=0
  else
    status=$?
  fi
  printf 'exit_status=%s\n' "$status" >> "$log"
  if test "$status" -eq 0; then sha256sum "$out" >> "$log"; fi
  cat "$log"
  return "$status"
}
run_one LaterUnified PalomarEinstein/E7/LaterUnified.lean
run_one Controls PalomarEinstein/E7/Controls.lean PalomarEinstein/E7/LaterUnified.lean
run_one Umbrella PalomarEinstein/E7.lean PalomarEinstein/E7/LaterUnified.lean
python3 scripts/check_artifacts.py | tee logs/static-gate.txt
sha256sum PalomarEinstein/E7.lean PalomarEinstein/E7/LaterUnified.lean \
  PalomarEinstein/E7/Controls.lean > manifests/sources.sha256
sha256sum logs/LaterUnified.log logs/Controls.log logs/Umbrella.log logs/static-gate.txt \
  manifests/COVERAGE.tsv scripts/check_artifacts.py scripts/build_focused.sh \
  > manifests/receipts.sha256
printf 'E7 focused gate: PASS\n'
