#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
mkdir -p .check

EXPECTED_MATHLIB=56a005855ea17e0b0958f73ec801ae140b0a1679
ACTUAL_MATHLIB="$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)"
: "${LEAN_PATH:?configured inherited LEAN_PATH required}"
printf 'lean_version='; lean --version
printf 'mathlib_expected=%s\nmathlib_actual=%s\n' "$EXPECTED_MATHLIB" "$ACTUAL_MATHLIB"
test "$ACTUAL_MATHLIB" = "$EXPECTED_MATHLIB"

PROJECT_ROOT="$(cd ../../../.. && pwd)"
ELLIPTIC="$PROJECT_ROOT/research/chern-lattice/global-lean/elliptic"
test -d "$ELLIPTIC/.check"
export LEAN_PATH="$PWD/.check:$ELLIPTIC/.check:$LEAN_PATH"

printf 'project_root=%s\nelliptic_dependencies_readonly=%s\n' "$PROJECT_ROOT" "$ELLIPTIC"
sha256sum \
  "$ELLIPTIC/EllipticGlobal.lean" \
  "$ELLIPTIC/EllipticTopology.lean" \
  "$ELLIPTIC/RiemannSphere.lean" \
  "$ELLIPTIC/EllipticOpen.lean" \
  "$ELLIPTIC/EllipticFibers.lean" \
  /opt/mathlib/Mathlib/Analysis/SpecialFunctions/Elliptic/Weierstrass.lean \
  | tee .check/accepted-dependency-source-hashes.txt

SOURCES=(
  AnalyticSecondOrder.lean
  WeierstrassSecondOrder.lean
  WeierstrassFiberClassification.lean
  WeierstrassMultiplicity.lean
  WeierstrassOrderCount.lean
  WeierstrassExactCount.lean
)
MODULES=( "${SOURCES[@]%.lean}" )
: > .check/command-status.tsv
for i in "${!MODULES[@]}"; do
  module="${MODULES[$i]}"
  source="${SOURCES[$i]}"
  rm -f ".check/$module.olean" ".check/$module-build.log"
  command=(lean -j1 -o ".check/$module.olean" "$source")
  printf 'command=' | tee -a .check/command-status.tsv
  printf '%q ' "${command[@]}" | tee -a .check/command-status.tsv
  printf '\n' | tee -a .check/command-status.tsv
  set +e
  "${command[@]}" 2>&1 | tee ".check/$module-build.log"
  status=${PIPESTATUS[0]}
  set -e
  printf '%s\tlean_exit=%s\n' "$module" "$status" | tee -a .check/command-status.tsv
  test "$status" -eq 0
  printf '%s_status=PASS\n' "$module"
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
printf '%s\n' 'valency_order_count_status=PASS'
