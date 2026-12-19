#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOG="$ROOT/logs/FINAL.log"
mkdir -p "$ROOT/logs"

if [[ "${E9_VERIFY_INNER:-0}" != 1 ]]; then
  active="$( (ps -C lean -o pid= 2>/dev/null || true) | wc -l )"
  if (( active > 1 )); then
    printf 'REFUSED before opening FINAL.log: active_lean_compilers=%s\n' "$active"
    exit 88
  fi
  attempt="$ROOT/logs/attempt-$(date -u +%Y%m%dT%H%M%S)-$$.log"
  set +e
  E9_VERIFY_INNER=1 bash "$0" >"$attempt" 2>&1
  status=$?
  set -e
  if [[ $status -ne 0 ]]; then
    printf 'failed_attempt=%s\n' "$attempt"
    cat "$attempt"
    exit "$status"
  fi
  cp "$attempt" "$LOG"
  PROJECT_ROOT="$(git -C "$ROOT" rev-parse --show-toplevel)"
  python3 "$ROOT/scripts/check_axioms.py" "$ROOT" "$LOG" >>"$LOG" 2>&1
  printf 'E9_VERIFICATION_PASS\n' >>"$LOG"
  python3 "$ROOT/scripts/package_manifest.py" "$ROOT"
  (cd "$ROOT" && sha256sum -c DELIVERABLES.sha256 > logs/manifest-check.log)
  cat "$LOG"
  printf 'hashed_receipts=%s\n' "$ROOT/DELIVERABLES.sha256"
  exit 0
fi

BUILD="$ROOT/build-focused"
PROJECT_ROOT="$(git -C "$ROOT" rev-parse --show-toplevel)"
mkdir -p "$BUILD/PalomarEinstein/E9/Historical"
export LEAN_PATH="$BUILD:$ROOT${LEAN_PATH:+:$LEAN_PATH}"

printf 'lane=%s\nproject_root=%s\n' "$ROOT" "$PROJECT_ROOT"
printf 'working_standard=local provisional Palomar-style; no external certification\n'
printf '$ lean --version\n'
lean --version
MATHLIB_REAL="$(readlink -f /opt/mathlib)"
MATHLIB_SHA="$(git -c "safe.directory=$MATHLIB_REAL" -C /opt/mathlib rev-parse HEAD)"
printf 'mathlib_path=%s\nmathlib_HEAD=%s\n' "$MATHLIB_REAL" "$MATHLIB_SHA"
[[ "$MATHLIB_SHA" == 56a005855ea17e0b0958f73ec801ae140b0a1679 ]]
printf 'configured LEAN_PATH preserved after project entries\n'
printf '%s\n' "$LEAN_PATH"

active="$( (ps -C lean -o pid= 2>/dev/null || true) | wc -l )"
printf 'active_lean_compilers_before_lane=%s\n' "$active"
if (( active > 1 )); then
  printf 'REFUSED: another compile is active; two-way swarm concurrency budget would be exceeded\n'
  exit 88
fi

printf '$ sha256sum accepted E9 inputs\n'
sha256sum \
  "$PROJECT_ROOT/.ultramath/smxs5s3ep/m9/Curvature.lean" \
  "$PROJECT_ROOT/.ultramath/smxs5s3ep/m9/CurvatureExamples.lean" \
  "$PROJECT_ROOT/.ultramath/smxs5s3ep/m9/Axioms.lean"
printf '$ sha256sum controlling primary facsimile\n'
sha256sum "$PROJECT_ROOT/.ultramath/smxs5s3ep/m9/sources/einstein-1916-original.pdf"
printf '$ python3 scripts/check_sources.py\n'
python3 "$ROOT/scripts/check_sources.py" "$ROOT" "$PROJECT_ROOT"

run() {
  printf '+'
  printf ' %q' "$@"
  printf '\n'
  set +e
  /usr/bin/time -f 'elapsed_s=%e maxrss_kb=%M exit=%x' "$@"
  local status=$?
  set -e
  printf 'command_exit=%s\n' "$status"
  if [[ $status -ne 0 ]]; then
    exit "$status"
  fi
}

build() {
  local source="$1"
  local object="$2"
  printf 'source_sha256: '
  sha256sum "$source"
  run lean -j 1 -o "$BUILD/$object" "$source"
}

cd "$ROOT"
build PalomarEinstein/E9/Historical/Curvature.lean \
  PalomarEinstein/E9/Historical/Curvature.olean
build PalomarEinstein/E9/Historical/CurvatureExamples.lean \
  PalomarEinstein/E9/Historical/CurvatureExamples.olean
build PalomarEinstein/E9/Geometry.lean PalomarEinstein/E9/Geometry.olean
build PalomarEinstein/E9/MetricJet.lean PalomarEinstein/E9/MetricJet.olean
build PalomarEinstein/E9/DeterminantJet.lean PalomarEinstein/E9/DeterminantJet.olean
build PalomarEinstein/E9.lean PalomarEinstein/E9.olean
build PalomarEinstein/E9/Controls.lean PalomarEinstein/E9/Controls.olean
build PalomarEinstein/E9/Axioms.lean PalomarEinstein/E9/Axioms.olean
