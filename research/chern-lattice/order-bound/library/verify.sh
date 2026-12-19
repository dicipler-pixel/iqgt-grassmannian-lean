#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
mkdir -p .check

EXPECTED_MATHLIB="56a005855ea17e0b0958f73ec801ae140b0a1679"
ACTUAL_MATHLIB="$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)"
printf 'lean_version='; lean --version
printf 'mathlib_expected=%s\nmathlib_actual=%s\n' "$EXPECTED_MATHLIB" "$ACTUAL_MATHLIB"
test "$ACTUAL_MATHLIB" = "$EXPECTED_MATHLIB"
export LEAN_PATH="$PWD/.check:${LEAN_PATH:?configured LEAN_PATH required}"

SOURCES=(
  WeierstrassOrderFacts.lean
  PeriodCell.lean
  OrderCountReduction.lean
  OrderCountOnCell.lean
  LibraryProbe.lean
)
MODULES=(
  WeierstrassOrderFacts
  PeriodCell
  OrderCountReduction
  OrderCountOnCell
  LibraryProbe
)

for i in "${!MODULES[@]}"; do
  module="${MODULES[$i]}"
  source="${SOURCES[$i]}"
  rm -f ".check/$module.olean"
  printf 'command=lean -j1 -o .check/%s.olean %s\n' "$module" "$source" \
    | tee ".check/$module-command.txt"
  lean -j1 -o ".check/$module.olean" "$source" 2>&1 | tee ".check/$module-build.log"
  printf 'lean_exit_status=0\n' | tee ".check/$module-status.txt"
done

if rg -n '\b(sorry|admit|native_decide)\b|^[[:space:]]*(axiom|unsafe)[[:space:]]' \
    "${SOURCES[@]}"; then
  printf '%s\n' 'prohibited_hole_or_custom_axiom_scan=FAIL'
  exit 1
fi
printf '%s\n' 'prohibited_hole_or_custom_axiom_scan=PASS'

if rg -n 'sorryAx|declaration uses `sorry`' .check/*-build.log; then
  printf '%s\n' 'build_axiom_scan=FAIL'
  exit 1
fi
printf '%s\n' 'build_axiom_scan=PASS'

sha256sum "${SOURCES[@]}" verify.sh | tee .check/source-hashes.txt
sha256sum \
  /opt/mathlib/Mathlib/Analysis/SpecialFunctions/Elliptic/Weierstrass.lean \
  /opt/mathlib/Mathlib/Analysis/Complex/CauchyIntegral.lean \
  /opt/mathlib/Mathlib/Analysis/Complex/JensenFormula.lean \
  /opt/mathlib/Mathlib/Analysis/Meromorphic/Divisor.lean \
  /opt/mathlib/Mathlib/Analysis/Meromorphic/FactorizedRational.lean \
  /opt/mathlib/Mathlib/Algebra/Module/ZLattice/Basic.lean \
  /opt/mathlib/Mathlib/MeasureTheory/Group/FundamentalDomain.lean \
  | tee .check/dependency-hashes.txt
printf '%s\n' 'library_audit_status=PASS' | tee .check/status.txt
