#!/usr/bin/env bash
# Sequential bounded E11 direct-build and symbolic-check gate.
set -euo pipefail

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/../../.." && pwd)
LANE="$ROOT/PalomarEinstein/E11"
BUILD="$LANE/build/lib/lean"
LOGS="$LANE/logs"
mkdir -p "$BUILD/PalomarEinstein/E11/Historical" "$LOGS"
cd "$ROOT"

if [[ -n "${LEAN_PATH:-}" ]]; then
  export LEAN_PATH="$LEAN_PATH:$BUILD"
else
  export LEAN_PATH="$BUILD"
fi

SOURCES=(
  PalomarEinstein/E11.lean
  PalomarEinstein/E11/Historical/Geodesics.lean
  PalomarEinstein/E11/ConservedSpeed.lean
  PalomarEinstein/E11/Controls.lean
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
  "$BUILD/PalomarEinstein/E11/Historical/Geodesics.olean" \
  PalomarEinstein/E11/Historical/Geodesics.lean
run 02-conserved-speed lean -j 1 -o \
  "$BUILD/PalomarEinstein/E11/ConservedSpeed.olean" \
  PalomarEinstein/E11/ConservedSpeed.lean
run 03-production-wrapper lean -j 1 -o \
  "$BUILD/PalomarEinstein/E11.olean" \
  PalomarEinstein/E11.lean
run 04-controls lean -j 1 -o \
  "$BUILD/PalomarEinstein/E11/Controls.olean" \
  PalomarEinstein/E11/Controls.lean

{
  echo "PROJECT_ROOT=$ROOT"
  echo "COMMAND: python3 PalomarEinstein/E11/checks/geodesic_examples.py"
  python3 --version
  sha256sum PalomarEinstein/E11/checks/geodesic_examples.py
  set +e
  /usr/bin/time -f 'ELAPSED=%e MAX_RSS_KB=%M' \
    python3 PalomarEinstein/E11/checks/geodesic_examples.py
  status=$?
  set -e
  echo "EXIT_STATUS=$status"
} > "$LOGS/05-symbolic.log" 2>&1
cat "$LOGS/05-symbolic.log"
exit "$status"
