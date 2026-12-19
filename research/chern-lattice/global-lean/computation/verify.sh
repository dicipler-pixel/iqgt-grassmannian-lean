#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
export LC_ALL=C
export PYTHONDONTWRITEBYTECODE=1
mkdir -p .scratch

printf '%s\n' 'D6 exact global adversary: clean reproducibility check'
printf '%s\n' 'No Lean process is invoked by this Python-only direction.'
python3 --version
python3 - <<'PY'
import numpy, sympy
print('sympy=' + sympy.__version__)
print('numpy=' + numpy.__version__)
PY
printf '%s\n' 'command: PYTHONDONTWRITEBYTECODE=1 python3 exact_global_adversary.py'
python3 exact_global_adversary.py > .scratch/exact_global_adversary-output.json
printf '%s\n' 'python_status=PASS exit=0'
cmp .scratch/exact_global_adversary-output.json exact_global_adversary-output.json
printf '%s\n' 'recorded_output_byte_comparison=PASS'
python3 - <<'PY'
import json
from pathlib import Path
p = Path('exact_global_adversary-output.json')
d = json.loads(p.read_text())
assert d['status'] == 'PASS'
assert d['exact_assertions_passed'] == 127
assert d['computed_degree_by_regular_pole_sums'] == {'-3': 0, '-1': 1, '1': -1, '3': 0}
assert d['requested_north_and_south']['north_local_signs'] == [1]
assert d['requested_north_and_south']['south_local_signs'] == [1, 1, -1]
assert d['nonregular_unique_north_counterexample']['ordinary_degree'] == 0
print('semantic_receipt_checks=PASS')
print('exact_assertions_passed=' + str(d['exact_assertions_passed']))
print('scope=' + d['formal_scope'])
PY
sha256sum exact_global_adversary.py exact_global_adversary-output.json verify.sh
printf '%s\n' 'D6 exact global adversary status=PASS'
