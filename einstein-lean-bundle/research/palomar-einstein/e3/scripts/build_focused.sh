#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
EXPECTED_HEAD=56a005855ea17e0b0958f73ec801ae140b0a1679
MAX_WAIT="${E3_MAX_WAIT_SECONDS:-600}"
mkdir -p build-focused logs manifests
{
  echo "PROJECT_ROOT=$ROOT"
  lean --version
  echo "MATHLIB_HEAD=$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)"
  test "$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)" = "$EXPECTED_HEAD"
  test -n "${LEAN_PATH:-}"
} > logs/focused-environment.log

# This is a rebuild, not a claim based on inherited oleans.
rm -rf build-focused
mkdir -p build-focused/PalomarEinstein/E3/Historical build-focused/PalomarEinstein/E3
python3 checks/generate_axioms.py > logs/coverage.log
sha256sum \
  PalomarEinstein/E3/Historical/Clock.lean \
  PalomarEinstein/E3/Historical/Metric.lean \
  PalomarEinstein/E3/Historical/Dynamics.lean \
  PalomarEinstein/E3/Integrated.lean \
  PalomarEinstein/E3.lean \
  PalomarEinstein/E3/Controls.lean \
  checks/Axioms.lean checks/DECLARATIONS.tsv manifests/COVERAGE.tsv > manifests/SOURCES.sha256

wait_slot() {
  local waited=0 active
  while true; do
    active="$({ ps -C lean -C lake -o stat= || true; } | awk '$1 !~ /^Z/' | wc -l)"
    test "$active" -lt 2 && return 0
    test "$waited" -lt "$MAX_WAIT" || {
      echo "compiler-slot wait exceeded ${MAX_WAIT}s" >&2
      return 99
    }
    sleep 2
    waited=$((waited + 2))
  done
}

run_lean() {
  local tag="$1" source="$2" out="$3" status elapsed maxrss
  wait_slot
  local command="LEAN_PATH=\"\$PWD/build-focused:\$LEAN_PATH\" lean -j 1 -o $out $source"
  {
    echo "COMMAND=$command"
    echo "LEAN_VERSION=$(lean --version)"
    echo "SOURCE_SHA256=$(sha256sum "$source" | awk '{print $1}')"
  } > "logs/$tag.receipt"
  if /usr/bin/time -f 'ELAPSED=%e\nMAXRSS_KB=%M\n' -o "logs/$tag.time" \
      env LEAN_PATH="$PWD/build-focused:$LEAN_PATH" \
      lean -j 1 -o "$out" "$source" > "logs/$tag.log" 2>&1; then
    status=0
  else
    status=$?
  fi
  {
    echo "EXIT_STATUS=$status"
    cat "logs/$tag.time"
  } >> "logs/$tag.receipt"
  elapsed="$(awk -F= '/ELAPSED/{print $2}' "logs/$tag.time")"
  maxrss="$(awk -F= '/MAXRSS_KB/{print $2}' "logs/$tag.time")"
  printf '%s\t%s\t%s\t%s\t%s\n' "$tag" "$status" "$elapsed" "$maxrss" "$source" \
    >> logs/BUILD_SUMMARY.tsv
  return "$status"
}

: > logs/BUILD_SUMMARY.tsv
run_lean Clock.final PalomarEinstein/E3/Historical/Clock.lean \
  build-focused/PalomarEinstein/E3/Historical/Clock.olean
run_lean Metric.final PalomarEinstein/E3/Historical/Metric.lean \
  build-focused/PalomarEinstein/E3/Historical/Metric.olean
run_lean Dynamics.retry4 PalomarEinstein/E3/Historical/Dynamics.lean \
  build-focused/PalomarEinstein/E3/Historical/Dynamics.olean
run_lean Integrated.final PalomarEinstein/E3/Integrated.lean \
  build-focused/PalomarEinstein/E3/Integrated.olean
run_lean E3.umbrella.retry2 PalomarEinstein/E3.lean build-focused/PalomarEinstein/E3.olean
run_lean Controls PalomarEinstein/E3/Controls.lean \
  build-focused/PalomarEinstein/E3/Controls.olean
run_lean Axioms checks/Axioms.lean build-focused/E3-Axioms.olean

run_python() {
  local tag="$1" script="$2" status
  if python3 "$script" > "logs/$tag.log" 2>&1; then status=0; else status=$?; fi
  printf 'COMMAND=python3 %s\nEXIT_STATUS=%s\n' "$script" "$status" > "logs/$tag.receipt"
  return "$status"
}
run_python derive-baseline checks/derive_baseline.py
run_python derive-extended checks/derive_extended.py
run_python verify-receipts checks/verify_receipts.py
cat logs/focused-environment.log logs/BUILD_SUMMARY.tsv logs/verify-receipts.log
