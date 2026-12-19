#!/usr/bin/env bash
# Serialized Lake gate for the registered E2EarlyPapers library only.
set -euo pipefail
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PALOMAR=$(CDPATH= cd -- "$SCRIPT_DIR/../.." && pwd)
E2_DIR="$PALOMAR/e2"
LOG=${E2_LAKE_LOG:-"$E2_DIR/logs/lake-e2-build.log"}
mkdir -p "$(dirname -- "$LOG")"
: > "$LOG"
{
  echo 'E2 serialized Lake gate: no all-lane or parallel cold build'
  date -u '+start_utc=%Y-%m-%dT%H:%M:%SZ'
  lean --version
  lake --version
  echo "mathlib_HEAD=$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)"
  echo 'command=python3 scripts/prepare_oleans.py (from Palomar root)'
} >> "$LOG"
cd "$PALOMAR"
sha256sum e2/E2.lean e2/E2/Foundations.lean e2/E2/Historical/*.lean \
  e2/E2/Integrated.lean e2/E2/Controls.lean lakefile.toml >> "$LOG"
python3 scripts/prepare_oleans.py >> "$LOG" 2>&1

for module in E2.Foundations E2.Historical.LightQuanta E2.Historical.BrownianMotion \
    E2.Historical.MassEnergy E2.Integrated E2.Controls E2; do
  running=$({ ps -C lean --no-headers || true; } | wc -l)
  if [[ $running -gt 1 ]]; then
    printf 'DEFER module=%s active_lean_processes=%s (resource limit)\n' "$module" "$running" | tee -a "$LOG"
    exit 75
  fi
  printf 'command=/usr/bin/time -f resource_wrapper -- lake build +%s\n' "$module" >> "$LOG"
  set +e
  /usr/bin/time -f 'elapsed_s=%e\nmaxrss_kb=%M' -- lake build "+$module" >> "$LOG" 2>&1
  status=$?
  set -e
  printf 'module=%s exit_status=%s\n' "$module" "$status" >> "$LOG"
  if [[ $status -ne 0 ]]; then cat "$LOG"; exit "$status"; fi
done

printf 'command=/usr/bin/time -f resource_wrapper -- lake build E2EarlyPapers\n' >> "$LOG"
set +e
/usr/bin/time -f 'elapsed_s=%e\nmaxrss_kb=%M' -- lake build E2EarlyPapers >> "$LOG" 2>&1
status=$?
set -e
printf 'library=E2EarlyPapers exit_status=%s\n' "$status" >> "$LOG"
date -u '+end_utc=%Y-%m-%dT%H:%M:%SZ' >> "$LOG"
cat "$LOG"
exit "$status"
