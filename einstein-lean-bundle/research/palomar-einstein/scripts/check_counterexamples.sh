#!/usr/bin/env bash
# Frozen accepted negative controls, sequential under normal LEAN_PATH plus project output.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
export LEAN_PATH="$ROOT/.lake/build/lib/lean${LEAN_PATH:+:$LEAN_PATH}"
run_one() {
  local name="$1" src="$2" log="logs/counterexample-$1.log"
  {
    printf 'command: lean -j 1 %s\n' "$src"
    lean --version
    sha256sum "$src"
  } > "$log"
  set +e
  /usr/bin/time -f 'elapsed=%e maxrss_kb=%M exit=%x' lean -j 1 "$src" >> "$log" 2>&1
  local status=$?
  set -e
  printf 'exit_status=%s\n' "$status" >> "$log"
  cat "$log"
  if [ "$status" -ne 0 ]; then return "$status"; fi
  python3 scripts/triage_counterexample_log.py "$name" "$log"
}
run_one false-gamma provenance/smxs5s3ep/m15/SeedCounterexample.lean
run_one one-sided-frame provenance/smxs5s3ep/m15/FrameCounterexample.lean
run_one unrestricted-rms provenance/smxs5s3ep/m15/BrownianCounterexample.lean
