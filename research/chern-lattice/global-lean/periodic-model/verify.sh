#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
mkdir -p .check
: "${LEAN_PATH:?Run with the configured Mathlib LEAN_PATH inherited}"

expected=56a005855ea17e0b0958f73ec801ae140b0a1679
actual="$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)"
printf 'mathlib_expected=%s\nmathlib_actual=%s\n' "$expected" "$actual"
test "$actual" = "$expected"
lean --version

rm -f .check/PeriodicModel.olean .check/build.log
printf '%s\n' 'lean_command=lean -j1 -o .check/PeriodicModel.olean PeriodicModel.lean'
if lean -j1 -o .check/PeriodicModel.olean PeriodicModel.lean \
    2>&1 | tee .check/build.log; then
  printf '%s\n' 'lean_status=PASS'
else
  printf '%s\n' 'lean_status=FAIL'
  exit 1
fi

if rg -n '\b(sorry|sorryAx|admit|native_decide)\b|^[[:space:]]*(axiom|unsafe)[[:space:]]' \
    PeriodicModel.lean; then
  printf '%s\n' 'prohibited_hole_or_custom_axiom_scan=FAIL'
  exit 1
fi
printf '%s\n' 'prohibited_hole_or_custom_axiom_scan=PASS'

reports="$(rg -c 'depends on axioms' .check/build.log)"
test "$reports" = 70
if rg 'depends on axioms' .check/build.log | \
    rg -v 'depends on axioms: \[propext, Classical.choice, Quot.sound\]$'; then
  printf '%s\n' 'axiom_policy=FAIL'
  exit 1
fi
printf 'axiom_policy=PASS\naxiom_reports=%s\n' "$reports"

sha256sum PeriodicModel.lean verify.sh | tee .check/source-hashes.txt
printf '%s\n' 'global_periodic_certificate_status=PASS'
