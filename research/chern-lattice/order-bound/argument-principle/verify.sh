#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
: "${LEAN_PATH:?configured inherited LEAN_PATH required}"
expected=56a005855ea17e0b0958f73ec801ae140b0a1679
actual=$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)
test "$actual" = "$expected"
mkdir -p .check
modules=(DiskArgumentPrinciple LogDerivIntegrable CellDecomposition)
for module in "${modules[@]}"; do
  lean -j1 -o ".check/$module.olean" "$module.lean" > ".check/$module-build.log" 2>&1
  cat ".check/$module-build.log"
done
if rg -n '\b(sorry|sorryAx|admit|native_decide)\b|^[[:space:]]*(axiom|unsafe)[[:space:]]' \
    DiskArgumentPrinciple.lean LogDerivIntegrable.lean CellDecomposition.lean; then
  echo 'prohibited_source_scan=FAIL'; exit 1
fi
python3 - <<'PY'
from pathlib import Path
import re
expected={'DiskArgumentPrinciple':2, 'LogDerivIntegrable':1, 'CellDecomposition':1}
for module,n in expected.items():
    text=Path(f'.check/{module}-build.log').read_text()
    assert 'error:' not in text, module
    reports=re.findall(r'depends on axioms:\s*\[([^]]*)\]',text,re.S)
    assert len(reports)==n,(module,len(reports))
    for report in reports:
        assert {x.strip() for x in report.split(',')} == {'propext','Classical.choice','Quot.sound'},(module,report)
print('axiom_policy=PASS (four independently rebuilt reports)')
PY
sha256sum DiskArgumentPrinciple.lean LogDerivIntegrable.lean CellDecomposition.lean verify.sh | tee .check/source-hashes.txt
printf '%s\n' 'SCOPE=partial_disk_argument_principle_local_integrability_and_cell_equivalence_only'
printf '%s\n' 'periodic_average_and_global_cell_count=NOT_PROVED_HERE'
