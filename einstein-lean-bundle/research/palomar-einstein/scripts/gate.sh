#!/usr/bin/env bash
# Offline, bounded integrated gate. Use --fresh in an artifact-free cold copy.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPO="$(cd "$ROOT/../.." && pwd)"
cd "$ROOT"
FRESH=0
if [[ "${1:-}" == "--fresh" ]]; then FRESH=1
elif [[ $# -ne 0 ]]; then echo "usage: scripts/gate.sh [--fresh]" >&2; exit 2; fi
export MATHLIB_NO_CACHE_ON_UPDATE=1
export HTTPS_PROXY=http://127.0.0.1:9 HTTP_PROXY=http://127.0.0.1:9 ALL_PROXY=http://127.0.0.1:9
export PYTHONUNBUFFERED=1
active=$(ps -C lean --no-headers | wc -l || true)
allowed=0
if [[ "${PALOMAR_ALLOW_SHARED:-0}" == 1 ]]; then allowed=1; fi
if (( active > allowed )); then
  echo "resource guard: $active external Lean processes present; allowed=$allowed; no build started" >&2
  exit 75
fi
mkdir -p logs
run_log() {
  local name="$1" dir="$2"; shift 2
  local log="logs/$name.log"
  { printf 'command:'; printf ' %q' "$@"; printf '\nworking_directory=%s\n' "$dir"; } > "$log"
  set +e
  (cd "$dir" && "$@") >> "$log" 2>&1
  local status=$?
  set -e
  printf 'exit_status=%s\n' "$status" >> "$log"
  if [[ $status -ne 0 ]]; then
    tail -100 "$log" >&2 || true
    return "$status"
  fi
  cat "$log"
}

run_log environment "$ROOT" python3 scripts/check_environment.py
run_log baseline "$ROOT" python3 scripts/check_baseline.py
# Fail if any actual source is omitted, and snapshot hashes before compiling.
run_log dag-before "$ROOT" python3 scripts/audit_integration.py --require-complete
run_log prepare-oleans "$ROOT" python3 scripts/prepare_oleans.py
if [[ $FRESH -eq 1 ]]; then
  run_log topological-build "$ROOT" python3 scripts/topological_build.py --require-fresh
else
  run_log topological-build "$ROOT" python3 scripts/topological_build.py
fi
run_log dag-after "$ROOT" python3 scripts/audit_integration.py --check --require-complete

# Required aggregate Lake target. Topological receipts above prove actual elaboration
# even if this final invocation only replays up-to-date Lake artifacts.
log=logs/lake-build.log
{
  echo 'command: lake build PalomarEinstein'
  lean --version
  lake --version
  echo "mathlib_HEAD=$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)"
  sha256sum lean-toolchain lakefile.toml lake-manifest.json ENVIRONMENT.json
} > "$log"
set +e
/usr/bin/time -f 'elapsed=%e maxrss_kb=%M exit=%x' timeout 600 lake build PalomarEinstein >> "$log" 2>&1
status=$?
set -e
echo "exit_status=$status" >> "$log"
cat "$log"
if [[ $status -ne 0 ]]; then exit "$status"; fi

# Consolidate only successful module receipts, then check every source hash,
# declaration print, warning and axiom list.
{
  echo 'axiom_receipt_environment:'
  lean --version
  echo "mathlib_HEAD=$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)"
  for receipt in logs/topological/*.log; do cat "$receipt"; done
  echo 'exit_status=0'
} > logs/final-axiom-report.log
run_log axiom-audit "$ROOT" python3 scripts/audit_build_log.py logs/final-axiom-report.log

run_log frozen-counterexamples "$ROOT" bash scripts/check_counterexamples.sh
run_log mathematical-controls "$ROOT" python3 scripts/run_controls.py
# Rebuild the direct focused receipt beside this copy's current absolute paths;
# check_receipts.py deliberately rejects stale paths, hashes or axiom sets.
run_log E1-focused "$ROOT/e1" bash -c 'bash scripts/build_focused.sh > logs/focused-build.log 2>&1; status=$?; printf "\nexit_status: %s\n" "$status" >> logs/focused-build.log; exit "$status"'
run_log E1-receipt "$ROOT/e1" python3 scripts/check_receipts.py
run_log E4E5-receipt "$ROOT/e4-e5-historical" python3 checks/check_gate.py
run_log E6-receipt "$ROOT/e6" python3 scripts/check_receipt.py
run_log E6-manifest "$ROOT/e6" python3 scripts/check_manifest.py
run_log E7-receipt "$ROOT/e7-unified-field" python3 scripts/check_artifacts.py
run_log E10-recovery "$ROOT/e10" bash scripts/build_focused.sh
run_log E13-receipt "$ROOT/e13" python3 scripts/verify_receipts.py logs/build-focused.log
run_log E14-inventory "$ROOT/e14-corpus" python3 tools/check_inventory.py --lane-root . --repo-root "$REPO"
run_log E14-mutations "$ROOT/e14-corpus" python3 tools/negative_controls.py --lane-root . --repo-root "$REPO"
run_log E14-lean-controls "$ROOT/e14-corpus" python3 tools/lean_controls.py --lane-root .

run_log dag-final "$ROOT" python3 scripts/audit_integration.py --check --require-complete
run_log package-files "$ROOT" python3 scripts/package_files.py
run_log hash-receipts "$ROOT" python3 scripts/hash_receipts.py
run_log hash-receipts-check "$ROOT" python3 scripts/hash_receipts.py --check

echo "PALOMAR EINSTEIN INTEGRATED GATE: PASS"
echo "  toolchains/hashes: ENVIRONMENT.json, RECEIPTS.sha256"
echo "  modules: manifests/sources.json, manifests/TOPOLOGICAL_BUILDS.json"
echo "  declarations/axioms: manifests/AXIOM_DECLARATIONS.tsv, logs/final-axiom-report.log"
echo "  controls: manifests/CONTROL_RESULTS.json, logs/counterexample-*.log, logs/E14-*.log"
echo "  scope: finite/coefficient/local-calculus subset; general analytic and corpus gaps remain"
