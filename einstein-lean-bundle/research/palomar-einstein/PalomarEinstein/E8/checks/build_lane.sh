#!/usr/bin/env bash
# Sequential bounded E8 direct-build, axiom, and symbolic-check gate.
set -euo pipefail

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/../../.." && pwd)
LANE="$ROOT/PalomarEinstein/E8"
BUILD="$LANE/build/lib/lean"
LOGS="$LANE/logs"
mkdir -p "$BUILD/PalomarEinstein/E8/Historical" "$LOGS"
cd "$ROOT"

: "${LEAN_PATH:?the configured Mathlib LEAN_PATH must be present}"
export LEAN_PATH="$BUILD:$LEAN_PATH"

SOURCES=(
  PalomarEinstein/E8.lean
  PalomarEinstein/E8/Historical/TensorCore.lean
  PalomarEinstein/E8/TensorCore.lean
  PalomarEinstein/E8/InverseMetric.lean
  PalomarEinstein/E8/Polar.lean
  PalomarEinstein/E8/Controls.lean
  PalomarEinstein/E8/Audit.lean
)

run() {
  local name=$1
  shift
  local status
  {
    echo "PROJECT_ROOT=$ROOT"
    echo "COMMAND: $*"
    lean --version
    echo -n 'MATHLIB_HEAD='
    git -c "safe.directory=$(readlink -f /opt/mathlib)" -C /opt/mathlib rev-parse HEAD
    sha256sum "${SOURCES[@]}"
    set +e
    /usr/bin/time -f 'ELAPSED=%e MAX_RSS_KB=%M' "$@"
    status=$?
    set -e
    echo "EXIT_STATUS=$status"
  } > "$LOGS/$name.log" 2>&1
  cat "$LOGS/$name.log"
  return "$status"
}

run 01-historical lean -j 1 -o \
  "$BUILD/PalomarEinstein/E8/Historical/TensorCore.olean" \
  PalomarEinstein/E8/Historical/TensorCore.lean
run 02-tensor-core lean -j 1 -o \
  "$BUILD/PalomarEinstein/E8/TensorCore.olean" \
  PalomarEinstein/E8/TensorCore.lean
run 03-inverse-metric lean -j 1 -o \
  "$BUILD/PalomarEinstein/E8/InverseMetric.olean" \
  PalomarEinstein/E8/InverseMetric.lean
run 04-polar lean -j 1 -o \
  "$BUILD/PalomarEinstein/E8/Polar.olean" \
  PalomarEinstein/E8/Polar.lean
run 05-production-wrapper lean -j 1 -o \
  "$BUILD/PalomarEinstein/E8.olean" \
  PalomarEinstein/E8.lean
run 06-controls lean -j 1 -o \
  "$BUILD/PalomarEinstein/E8/Controls.olean" \
  PalomarEinstein/E8/Controls.lean
run 07-axioms lean -j 1 -o \
  "$BUILD/PalomarEinstein/E8/Audit.olean" \
  PalomarEinstein/E8/Audit.lean

{
  echo "PROJECT_ROOT=$ROOT"
  echo "COMMAND: python3 PalomarEinstein/E8/checks/polar_metric.py"
  python3 --version
  sha256sum PalomarEinstein/E8/checks/polar_metric.py
  set +e
  /usr/bin/time -f 'ELAPSED=%e MAX_RSS_KB=%M' \
    python3 PalomarEinstein/E8/checks/polar_metric.py
  status=$?
  set -e
  echo "EXIT_STATUS=$status"
} > "$LOGS/08-symbolic.log" 2>&1
cat "$LOGS/08-symbolic.log"
exit "$status"
