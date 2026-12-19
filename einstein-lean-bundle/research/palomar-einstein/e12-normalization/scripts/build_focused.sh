#!/usr/bin/env bash
# Sequential focused E12 checks using the active prebuilt Mathlib.
set -uo pipefail
MEMBER=$(cd "$(dirname "$0")/.." && pwd)
ROOT=$(cd "$MEMBER/../../.." && pwd)
cd "$MEMBER" || exit 1
mkdir -p build logs
export LEAN_PATH="$MEMBER/build${LEAN_PATH:+:$LEAN_PATH}"

run_lean() {
  local name=$1 source=$2 output=$3
  local log="logs/${name}.log"
  mkdir -p "$(dirname "$output")"
  (
    printf 'UTC: '; date -u +%Y-%m-%dT%H:%M:%SZ
    printf 'command: LEAN_PATH=%s/build:<configured LEAN_PATH> /usr/bin/time -v lean -j1 -o %s %s\n' \
      "$MEMBER" "$output" "$source"
    lean --version
    sha256sum "$source"
    set +e
    /usr/bin/time -v lean -j1 -o "$output" "$source"
    status=$?
    printf 'exit_status=%s\n' "$status"
    exit "$status"
  ) >"$log" 2>&1
  local status=$?
  cat "$log"
  return "$status"
}

run_lean_from_root() {
  local name=$1 source=$2 output=$3
  local log="$MEMBER/logs/${name}.log"
  mkdir -p "$MEMBER/$(dirname "$output")"
  (
    cd "$ROOT/research/palomar-einstein" || exit 1
    printf 'UTC: '; date -u +%Y-%m-%dT%H:%M:%SZ
    printf 'command: cd %s/research/palomar-einstein && LEAN_PATH=%s/build:<configured LEAN_PATH> /usr/bin/time -v lean -j1 -o %s/%s %s\n' \
      "$ROOT" "$MEMBER" "$MEMBER" "$output" "$source"
    lean --version
    sha256sum "$source"
    set +e
    /usr/bin/time -v lean -j1 -o "$MEMBER/$output" "$source"
    status=$?
    printf 'exit_status=%s\n' "$status"
    exit "$status"
  ) >"$log" 2>&1
  local status=$?
  cat "$log"
  return "$status"
}

run_python() {
  local log=logs/normalization-checks-final.log
  (
    printf 'UTC: '; date -u +%Y-%m-%dT%H:%M:%SZ
    printf 'command: /usr/bin/time -v python3 scripts/normalization_checks.py\n'
    python3 --version
    sha256sum scripts/normalization_checks.py
    set +e
    /usr/bin/time -v python3 scripts/normalization_checks.py
    status=$?
    printf 'exit_status=%s\n' "$status"
    exit "$status"
  ) >"$log" 2>&1
  local status=$?
  cat "$log"
  return "$status"
}

# Public theorem modules are emitted at their actual import paths. Only one
# compiler is active in this script; callers must observe the swarm batch limit.
run_lean normalization-core-final \
  PalomarEinstein/E12/NormalizationCore.lean \
  build/PalomarEinstein/E12/NormalizationCore.olean || exit $?
run_lean off-diagonal-final \
  PalomarEinstein/E12/OffDiagonal.lean \
  build/PalomarEinstein/E12/OffDiagonal.olean || exit $?
run_lean convention-controls-final \
  PalomarEinstein/E12/ConventionControls.lean \
  build/PalomarEinstein/E12/ConventionControls.olean || exit $?

# Compile the actual P1 seed and wrapper locally, without modifying them or Lake.
run_lean_from_root historical-seed-dependency-final \
  Historical/Seed/Electrodynamics.lean \
  build/Historical/Seed/Electrodynamics.olean || exit $?
run_lean_from_root historical-seed-wrapper-final \
  PalomarEinstein/HistoricalSeed.lean \
  build/PalomarEinstein/HistoricalSeed.olean || exit $?
run_lean regression-controls-final \
  PalomarEinstein/E12/RegressionControls.lean \
  build/PalomarEinstein/E12/RegressionControls.olean || exit $?
run_lean aggregate-final \
  PalomarEinstein/E12.lean \
  build/PalomarEinstein/E12.olean || exit $?
run_python || exit $?
python3 scripts/audit_receipts.py 2>&1 | tee logs/receipt-audit.log
exit ${PIPESTATUS[0]}
