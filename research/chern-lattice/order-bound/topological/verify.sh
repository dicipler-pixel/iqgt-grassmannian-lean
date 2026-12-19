#!/usr/bin/env bash
set -euo pipefail

# One Lean process at a time; no library rebuild and no writes outside this lane.
HERE=$(cd -- "$(dirname -- "$0")" && pwd)
PROJECT=$HERE
while [[ "$PROJECT" != / && ! -d "$PROJECT/research/chern-lattice/global-lean" ]]; do
  PROJECT=$(dirname -- "$PROJECT")
done
[[ -d "$PROJECT/research/chern-lattice/global-lean" ]]
GLOBAL="$PROJECT/research/chern-lattice/global-lean"
OUT="$HERE/.check"
mkdir -p "$OUT"

expected=56a005855ea17e0b0958f73ec801ae140b0a1679
actual=$(git -c safe.directory=/opt/mathlib.4.35.0-56a005855ea1 -C /opt/mathlib rev-parse HEAD)
[[ "$actual" == "$expected" ]]
[[ "$(lean --version)" == *"4.35.0"* ]]

export LEAN_PATH="$OUT:$GLOBAL/elliptic/.check:${LEAN_PATH}"
cd "$HERE"

modules=(LocalNormalForm FiniteCovering TorusRegular BaseTwo GoodValency)
for module in "${modules[@]}"; do
  printf 'BUILD %s\n' "$module"
  lean -j1 -o "$OUT/$module.olean" "$module.lean" >"$OUT/$module-build.log" 2>&1
  printf 'PASS %s\n' "$module"
done

if rg -n '^[[:space:]]*(axiom|unsafe)\b|\b(sorry|sorryAx|admit|native_decide)\b' \
    LocalNormalForm.lean FiniteCovering.lean TorusRegular.lean BaseTwo.lean GoodValency.lean; then
  printf 'Forbidden dependency construct found\n' >&2
  exit 1
fi
if rg -n 'sorryAx' "$OUT"/*-build.log; then
  printf 'sorryAx dependency found\n' >&2
  exit 1
fi

sha256sum LocalNormalForm.lean FiniteCovering.lean TorusRegular.lean \
  BaseTwo.lean GoodValency.lean verify.sh \
  /opt/mathlib/Mathlib/Analysis/SpecialFunctions/Elliptic/Weierstrass.lean \
  "$GLOBAL"/elliptic/{EllipticGlobal,EllipticTopology,EllipticOpen,EllipticFibers,RiemannSphere}.lean \
  > "$OUT/source-hashes.txt"

printf 'TOPOLOGICAL_REGULAR_CERTIFICATE_STATUS=PASS\n'
printf 'SCOPE=goodComplex_regular_values_only; no branch-root or manifold-degree theorem\n'
