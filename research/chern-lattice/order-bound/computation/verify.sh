#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p .check

EXPECTED_MATHLIB=56a005855ea17e0b0958f73ec801ae140b0a1679
EXPECTED_WP_HASH=9c4d9e0afc86a5d8f750aa8fd9b7b578897a1f7126b1f4de34faa504aad95dff
ACTUAL_MATHLIB="$(git -c safe.directory=/opt/mathlib.4.35.0-56a005855ea1 -C /opt/mathlib rev-parse HEAD)"
[[ "$ACTUAL_MATHLIB" == "$EXPECTED_MATHLIB" ]]
lean --version | tee .check/lean-version.log
[[ "$(sha256sum /opt/mathlib/Mathlib/Analysis/SpecialFunctions/Elliptic/Weierstrass.lean | cut -d' ' -f1)" == "$EXPECTED_WP_HASH" ]]

# Locate the real project root both in the member tree and after coordinator copy.
ROOT="$PWD"
while [[ "$ROOT" != / && ! -f "$ROOT/research/chern-lattice/global-lean/accepted-first-stage.sha256" ]]; do
  ROOT="$(dirname "$ROOT")"
done
[[ -f "$ROOT/research/chern-lattice/global-lean/accepted-first-stage.sha256" ]]
# STATUS.md documents a project-facing replay-path correction to this ONE verifier.
# Its current bytes must match differential-final.sha256; every other first-stage
# entry must still match the original manifest.  No mismatch is silently ignored.
rg -v '  research/chern-lattice/global-lean/differential/verify\.sh$' \
  "$ROOT/research/chern-lattice/global-lean/accepted-first-stage.sha256" \
  > .check/accepted-first-stage-unchanged.sha256
(
  cd "$ROOT"
  sha256sum -c research/chern-lattice/global-lean/differential-final.sha256
  sha256sum -c research/chern-lattice/global-lean/elliptic-alternative-final.sha256
) | tee .check/current-final-phase-check.log
MEMBER_MANIFEST="$PWD/.check/accepted-first-stage-unchanged.sha256"
(
  cd "$ROOT"
  sha256sum -c "$MEMBER_MANIFEST"
) | tee .check/accepted-first-stage-check.log
printf '%s\n' 'first_stage_differential_verify.sh: original hash differs; current bytes separately matched differential-final.sha256 (documented replay-path correction)' \
  | tee .check/phase-note.txt

if rg -n '\bsorry\b|\bsorryAx\b|\badmit\b|\bnative_decide\b|^\s*axiom\b|\bunsafe\b' \
    OrderGuards.lean SquareLattice.lean > .check/prohibited-source-scan.log; then
  cat .check/prohibited-source-scan.log
  echo 'prohibited_source_scan=FAIL' >&2
  exit 1
fi
echo 'prohibited_source_scan=PASS' | tee .check/prohibited-source-scan.log

rm -f .check/OrderGuards.olean .check/SquareLattice.olean
# Exactly one Lean process at a time in this verifier.
lean -j1 -o .check/OrderGuards.olean OrderGuards.lean 2>&1 | tee .check/OrderGuards-build.log
printf 'command=lean -j1 -o .check/OrderGuards.olean OrderGuards.lean\nexit_status=0\n' > .check/OrderGuards-status.txt
LEAN_PATH="$PWD/.check:${LEAN_PATH:-}" lean -j1 -o .check/SquareLattice.olean SquareLattice.lean 2>&1 | tee .check/SquareLattice-build.log
printf 'command=LEAN_PATH=$PWD/.check:$LEAN_PATH lean -j1 -o .check/SquareLattice.olean SquareLattice.lean\nexit_status=0\n' > .check/SquareLattice-status.txt

PYTHONDONTWRITEBYTECODE=1 python3 weierstrass_adversary.py > .check/weierstrass-adversary-new.json
printf 'command=PYTHONDONTWRITEBYTECODE=1 python3 weierstrass_adversary.py\nexit_status=0\n' > .check/weierstrass-adversary-status.txt
: > .check/weierstrass-adversary-stderr.log
if [[ -f .check/weierstrass-adversary-output.json ]]; then
  cmp .check/weierstrass-adversary-new.json .check/weierstrass-adversary-output.json
  echo 'python_output_byte_replay=PASS'
fi
mv .check/weierstrass-adversary-new.json .check/weierstrass-adversary-output.json

python3 - <<'PY'
from pathlib import Path
import json, re
logs = [Path('.check/OrderGuards-build.log'), Path('.check/SquareLattice-build.log')]
reports = []
for path in logs:
    text = path.read_text()
    assert 'error:' not in text, path
    reports += re.findall(r"depends on axioms:\s*\[([^]]*)\]", text)
assert len(reports) == 14, len(reports)
for report in reports:
    axioms = {x.strip() for x in report.split(',')}
    assert axioms <= {'propext', 'Classical.choice', 'Quot.sound'}, axioms
    assert 'sorryAx' not in axioms
out = json.loads(Path('.check/weierstrass-adversary-output.json').read_text())
assert out['status'] == 'CHECKS_PASSED_NON_THEOREM'
assert out['exact_assertions_and_numerical_diagnostics_passed'] == 41
assert out['mathlib_source_sha256'] == '9c4d9e0afc86a5d8f750aa8fd9b7b578897a1f7126b1f4de34faa504aad95dff'
print(f'axiom_policy=PASS ({len(reports)} reports)')
print('numeric_scope=NON_THEOREM')
PY

sha256sum OrderGuards.lean SquareLattice.lean weierstrass_adversary.py verify.sh > .check/source-hashes.txt
cat .check/source-hashes.txt
echo 'OrderBounds computation: PASS_FOR_LOCAL_GUARDS_AND_SQUARE_SPECIAL_CASE_ONLY'
echo 'Global upper valency/order sum: NOT_PROVED'
