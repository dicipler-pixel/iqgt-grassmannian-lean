#!/usr/bin/env bash
# Sequential, network-free E2 gate. Override E2_BUILD_DIR/E2_LOG_DIR for a cold copy.
set -euo pipefail
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PALOMAR=$(CDPATH= cd -- "$SCRIPT_DIR/../.." && pwd)
REPO=$(CDPATH= cd -- "$PALOMAR/../.." && pwd)
E2_DIR="$PALOMAR/e2"
BUILD_DIR=${E2_BUILD_DIR:-"$E2_DIR/.scratch/check"}
LOG_DIR=${E2_LOG_DIR:-"$E2_DIR/logs/repro"}
export TMPDIR=${TMPDIR:-"$BUILD_DIR/tmp"}
mkdir -p "$BUILD_DIR/lib/lean" "$LOG_DIR" "$TMPDIR"
export LEAN_PATH="${LEAN_PATH:-}:$BUILD_DIR/lib/lean"
cd "$REPO"

VERSION=$(lean --version)
[[ "$VERSION" == *"version 4.35.0"* ]] || { printf 'wrong toolchain: %s\n' "$VERSION" >&2; exit 1; }
MATHLIB_HEAD=$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)
[[ "$MATHLIB_HEAD" == 56a005855ea17e0b0958f73ec801ae140b0a1679 ]] || {
  printf 'wrong mathlib HEAD: %s\n' "$MATHLIB_HEAD" >&2; exit 1; }
if [[ ${E2_RESUME:-0} != 1 || ! -f "$LOG_DIR/BUILDS.tsv" ]]; then
  printf 'module\tsource\tsource_sha256\texit_status\tlog\n' > "$LOG_DIR/BUILDS.tsv"
fi

compile() {
  local module=$1 relative=$2
  local object_rel=${module//./\/}
  local source="$E2_DIR/$relative"
  local object="$BUILD_DIR/lib/lean/$object_rel.olean"
  local log="$LOG_DIR/$module.log"
  local hash status
  mkdir -p "$(dirname -- "$object")"
  hash=$(sha256sum "$source" | cut -d' ' -f1)
  if [[ ${E2_RESUME:-0} == 1 && -f "$object" ]] && \
      awk -F '\t' -v m="$module" -v h="$hash" \
        '$1 == m && $3 == h && $4 == "0" { found=1 } END { exit !found }' "$LOG_DIR/BUILDS.tsv"; then
    printf 'resume: reuse verified %s (%s)\n' "$module" "$hash"
    return 0
  fi
  {
    printf 'lean_version=%s\n' "$VERSION"
    printf 'mathlib_head=%s\n' "$MATHLIB_HEAD"
    printf 'source_sha256=%s\n' "$hash"
    printf 'command=/usr/bin/time -f resource_wrapper -- lean -j 1 -o %s %s\n' "$object" "$source"
  } > "$log"
  set +e
  /usr/bin/time -f 'elapsed_s=%e\nmaxrss_kb=%M' -- lean -j 1 -o "$object" "$source" >> "$log" 2>&1
  status=$?
  set -e
  printf 'exit_status=%s\n' "$status" >> "$log"
  printf '%s\t%s\t%s\t%s\t%s\n' "$module" "$relative" "$hash" "$status" "$module.log" >> "$LOG_DIR/BUILDS.tsv"
  if [[ $status -ne 0 ]]; then cat "$log" >&2; exit "$status"; fi
}

compile E2.Foundations E2/Foundations.lean
compile E2.Historical.LightQuanta E2/Historical/LightQuanta.lean
compile E2.Historical.BrownianMotion E2/Historical/BrownianMotion.lean
compile E2.Historical.MassEnergy E2/Historical/MassEnergy.lean
compile E2.Integrated E2/Integrated.lean
compile E2.Controls E2/Controls.lean
compile E2 E2.lean

if rg -n --glob '*.lean' '\bsorryAx\b|\bsorry\b|\bnative_decide\b|\badmit\b|^[[:space:]]*axiom[[:space:]]' \
    "$E2_DIR/E2.lean" "$E2_DIR/E2"; then
  printf 'forbidden proof construct detected\n' >&2
  exit 1
fi

python3 "$SCRIPT_DIR/verify_build.py" "$LOG_DIR" "$E2_DIR/COVERAGE.tsv" | tee "$LOG_DIR/AXIOM_AUDIT.txt"
export PYTHONDONTWRITEBYTECODE=1
for program in numeric_checks.py integrated_checks.py; do
  {
    printf 'command=PYTHONDONTWRITEBYTECODE=1 python3 %s\n' "$E2_DIR/scripts/$program"
    printf 'source_sha256='; sha256sum "$E2_DIR/scripts/$program" | cut -d' ' -f1
    PYTHONDONTWRITEBYTECODE=1 python3 "$E2_DIR/scripts/$program"
  } > "$LOG_DIR/$program.log" 2>&1
  printf 'numeric_exit_status=0 program=%s\n' "$program" >> "$LOG_DIR/$program.log"
done
printf 'PASS: E2 focused gate; cold objects=%s; receipts=%s\n' "$BUILD_DIR" "$LOG_DIR"
cat "$LOG_DIR/BUILDS.tsv"
