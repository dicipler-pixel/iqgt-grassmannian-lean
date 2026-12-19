#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
mkdir -p .check

PROJECT_ROOT="$(cd ../../../.. && pwd)"
ACCEPTED_LEAN="$PROJECT_ROOT/research/chern-lattice/lean"
EXPECTED_MATHLIB="56a005855ea17e0b0958f73ec801ae140b0a1679"
ACTUAL_MATHLIB="$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)"
printf 'lean_version='; lean --version
printf 'mathlib_expected=%s\nmathlib_actual=%s\n' "$EXPECTED_MATHLIB" "$ACTUAL_MATHLIB"
test "$ACTUAL_MATHLIB" = "$EXPECTED_MATHLIB"
export LEAN_PATH="$PWD/.check:${LEAN_PATH:?configured LEAN_PATH required}"

SOURCES=(
  EllipticGlobal.lean
  ProjectorGlobal.lean
  EllipticTopology.lean
  RiemannSphere.lean
  EllipticOpen.lean
  EllipticFibers.lean
  EllipticCertificate.lean
)
MODULES=(
  EllipticGlobal
  ProjectorGlobal
  EllipticTopology
  RiemannSphere
  EllipticOpen
  EllipticFibers
  EllipticCertificate
)

rm -f .check/ChernProjector.olean
lean -j1 -R "$ACCEPTED_LEAN" -o .check/ChernProjector.olean \
  "$ACCEPTED_LEAN/ChernProjector.lean" 2>&1 | tee .check/ChernProjector-build.log
printf '%s\n' 'accepted_core_status=PASS'

for i in "${!MODULES[@]}"; do
  module="${MODULES[$i]}"
  source="${SOURCES[$i]}"
  rm -f ".check/$module.olean"
  lean -j1 -o ".check/$module.olean" "$source" 2>&1 | tee ".check/$module-build.log"
  printf '%s\n' "${module}_status=PASS"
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
sha256sum "$ACCEPTED_LEAN/ChernProjector.lean" \
  /opt/mathlib/Mathlib/Analysis/SpecialFunctions/Elliptic/Weierstrass.lean \
  | tee .check/dependency-hashes.txt
printf '%s\n' 'global_elliptic_certificate_status=PASS'
