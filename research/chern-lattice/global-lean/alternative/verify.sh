#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
mkdir -p .check
: "${LEAN_PATH:?Run with the configured Mathlib LEAN_PATH inherited}"

printf '%s\n' 'D4 global alternative certificate: clean sequential rebuild'
lean --version
printf 'mathlib_path=%s\n' "$(readlink -f /opt/mathlib)"
printf 'mathlib_revision=%s\n' \
  "$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)"
printf '%s\n' 'mathlib_expected=56a005855ea17e0b0958f73ec801ae140b0a1679'

rm -f .check/GlobalAlternative.olean .check/GlobalDifferential.olean \
  .check/QWZSolidAngle.olean

lean -j1 -o .check/GlobalAlternative.olean GlobalAlternative.lean \
  2>&1 | tee .check/build.log
printf '%s\n' 'global_alternative_status=PASS'

# Rebuild the precise D5 dependency read-only from its source.  The output is
# written only in this member's build directory, never in m5's directory.
(cd ../differential && \
  lean -j1 -o ../alternative/.check/GlobalDifferential.olean GlobalDifferential.lean) \
  2>&1 | tee .check/GlobalDifferential-build.log
printf '%s\n' 'global_differential_dependency_status=PASS'

LEAN_PATH="$PWD/.check:$LEAN_PATH" \
  lean -j1 -o .check/QWZSolidAngle.olean QWZSolidAngle.lean \
  2>&1 | tee .check/QWZSolidAngle-build.log
printf '%s\n' 'qwz_solid_angle_status=PASS'

if rg -n '\b(sorry|admit|native_decide)\b|^[[:space:]]*axiom[[:space:]]' \
    GlobalAlternative.lean QWZSolidAngle.lean; then
  printf '%s\n' 'prohibited_hole_or_custom_axiom_scan=FAIL'
  exit 1
fi
printf '%s\n' 'prohibited_hole_or_custom_axiom_scan=PASS'

if rg -n 'sorryAx' .check/build.log .check/GlobalDifferential-build.log \
    .check/QWZSolidAngle-build.log; then
  printf '%s\n' 'axiom_report_sorry_scan=FAIL'
  exit 1
fi
printf '%s\n' 'axiom_report_sorry_scan=PASS'

sha256sum GlobalAlternative.lean QWZSolidAngle.lean verify.sh \
  ../differential/GlobalDifferential.lean | tee .check/source-hashes.txt
printf '%s\n' 'D4 certificate scope: target chart integral + QWZ local solid angle; no degree theorem'
