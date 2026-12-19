#!/usr/bin/env bash
# Focused, ordered E1 gate. Dependencies stay on the configured LEAN_PATH.
set -euo pipefail
LANE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD="$LANE/.lake/build/lib/lean"
mkdir -p "$BUILD/PalomarEinstein/E1"
export LEAN_PATH="$BUILD${LEAN_PATH:+:$LEAN_PATH}"
cd "$LANE"
printf 'lane=%s\n' "$LANE"
printf 'lean_version='; lean --version
printf 'mathlib_head='; git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD
printf 'source_policy=no placeholders; axioms only propext/Classical.choice/Quot.sound\n'
if command -v rg >/dev/null 2>&1; then
  if rg -n '\b(sorry|sorryAx|native_decide|admit|axiom)\b' "$LANE/PalomarEinstein"; then
    echo 'ERROR: forbidden Lean placeholder/axiom token found' >&2
    exit 20
  fi
else
  if grep -RInE '\b(sorry|sorryAx|native_decide|admit|axiom)\b' "$LANE/PalomarEinstein"; then
    echo 'ERROR: forbidden Lean placeholder/axiom token found' >&2
    exit 20
  fi
fi
for module in Minkowski Kinematics Velocity Historical Controls; do
  src="$LANE/PalomarEinstein/E1/$module.lean"
  out="$BUILD/PalomarEinstein/E1/$module.olean"
  printf '\nCOMMAND: /usr/bin/time -f elapsed/maxrss lean -j1 -o %q %q\n' "$out" "$src"
  sha256sum "$src"
  /usr/bin/time -f 'elapsed=%E max_rss_kb=%M' lean -j1 -o "$out" "$src"
done
src="$LANE/PalomarEinstein/E1.lean"
out="$BUILD/PalomarEinstein/E1.olean"
printf '\nCOMMAND: lean -j1 -o %q %q\n' "$out" "$src"
sha256sum "$src"
/usr/bin/time -f 'elapsed=%E max_rss_kb=%M' lean -j1 -o "$out" "$src"
printf '\nCOMMAND: lean -j1 %q\n' "$LANE/PalomarEinstein/E1/Audit.lean"
sha256sum "$LANE/PalomarEinstein/E1/Audit.lean"
/usr/bin/time -f 'elapsed=%E max_rss_kb=%M' lean -j1 "$LANE/PalomarEinstein/E1/Audit.lean"
printf '\nALL_E1_FOCUSED_STEPS_PASSED\n'
