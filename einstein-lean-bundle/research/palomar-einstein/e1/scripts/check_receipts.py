#!/usr/bin/env python3
"""Fail closed on stale E1 inputs, name coverage, builds, axioms, or symbolic logs."""
from pathlib import Path
import argparse, hashlib, json, re, sys

LANE = Path(__file__).resolve().parents[1]
REPO = LANE.parents[2]
MATHLIB_HEAD = '56a005855ea17e0b0958f73ec801ae140b0a1679'
ALLOWED = {'propext', 'Classical.choice', 'Quot.sound'}
DECL_RE = re.compile(
    r'(?m)^\s*(?:@\[[^\n]*\]\s*)?(?:noncomputable\s+)?'
    r'(theorem|lemma|def|structure|abbrev)\s+([A-Za-z_][A-Za-z0-9_\']*)')
AXIOM_RE = re.compile(r"'([^']+)' depends on axioms: \[(.*?)\]", re.S)

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def declarations(path):
    return [(m.group(2), m.group(1)) for m in DECL_RE.finditer(path.read_text())]

def fail(message):
    raise SystemExit('FAIL: ' + message)

# Every source claim is tied to the actual currently hashed baseline file.
for lineno, raw in enumerate((LANE/'manifests/INPUTS.sha256').read_text().splitlines(), 1):
    if not raw.strip():
        continue
    expected, relative = raw.split('  ', 1)
    path = REPO/relative
    if not path.is_file() or sha(path) != expected:
        fail(f'input hash mismatch on INPUTS.sha256:{lineno}: {relative}')
print('PASS: all baseline/source input hashes')

baseline = REPO/'research/einstein-steps/Lean/e1-m1/E1.lean'
if sha(baseline) != '13a27b6aafedc3752aa6a6a58594f9ce498ece44f127ea6d2630fdc0f36bbbf3':
    fail('corrected E1 baseline hash changed')
seed = REPO/'research/einstein-steps/Lean/Electrodynamics.lean'
if sha(seed) != 'f8fb352df63a884e6072e5e011dfda9b3f6602b0283aee858054bc8bb1dd5946':
    fail('repaired seed hash changed')

sources = sorted((LANE/'PalomarEinstein').rglob('*.lean'))
main_sources = [p for p in sources if p.name != 'Minkowski.lean']
main_decls = {}
for path in main_sources:
    for name, kind in declarations(path):
        main_decls[name] = (path, kind)
old = declarations(baseline)
missing = [name for name, _ in old if name not in main_decls]
if missing:
    fail('baseline declaration names absent from integrated E1 namespace: ' + ', '.join(missing))
coverage = {
    'schema': 'e1-baseline-declaration-name-coverage-v1',
    'baseline': str(baseline.relative_to(REPO)),
    'baselineSha256': sha(baseline),
    'integratedNamespacePrefix': 'PalomarEinstein.E1',
    'note': 'Name coverage only; statement preservation is separately documented in REPORT.md.',
    'declarations': [
        {'baselineName': name, 'kind': kind,
         'integratedName': 'PalomarEinstein.E1.' + name,
         'module': str(main_decls[name][0].relative_to(LANE)),
         'status': 'present'} for name, kind in old]
}
rendered = json.dumps(coverage, indent=2) + '\n'
coverage_path = LANE/'manifests/BASELINE_COVERAGE.json'
parser = argparse.ArgumentParser()
parser.add_argument('--write-coverage', action='store_true')
args = parser.parse_args()
if args.write_coverage:
    coverage_path.write_text(rendered)
elif coverage_path.read_text() != rendered:
    fail('BASELINE_COVERAGE.json is stale; inspect and rerun with --write-coverage')
print(f'PASS: {len(old)} corrected-E1 declaration names covered')

# The public-result ledger must point to declarations, except for its explicit
# non-declaration correction row.
qualified = {'PalomarEinstein.E1.' + name for name in main_decls}
for name, _ in declarations(LANE/'PalomarEinstein/E1/Minkowski.lean'):
    qualified.add('PalomarEinstein.E1.Minkowski.' + name)
for lineno, raw in enumerate((LANE/'manifests/PUBLIC_RESULTS.tsv').read_text().splitlines()[1:], 2):
    name, result, _hypotheses, _scope = raw.split('\t')
    if result == 'NOT A DECLARATION':
        short = name.rsplit('.', 1)[-1]
        if any(short in path.read_text() for path in sources):
            fail(f'removed declaration was reintroduced at PUBLIC_RESULTS.tsv:{lineno}')
    elif name not in qualified:
        fail(f'public result is not an actual declaration at PUBLIC_RESULTS.tsv:{lineno}: {name}')
print('PASS: public-result ledger uses actual declarations; removed false statement absent')

expected_edges = {
    'Minkowski.lean': [],
    'Kinematics.lean': ['PalomarEinstein.E1.Minkowski'],
    'Velocity.lean': ['PalomarEinstein.E1.Kinematics'],
    'Historical.lean': ['PalomarEinstein.E1.Velocity'],
    'Controls.lean': ['PalomarEinstein.E1.Historical'],
    'Audit.lean': ['PalomarEinstein.E1'],
}
for name, edges in expected_edges.items():
    path = LANE/'PalomarEinstein/E1'/name
    actual = [line.split()[1] for line in path.read_text().splitlines()
              if line.startswith('import PalomarEinstein.')]
    if actual != edges:
        fail(f'local import DAG changed for {name}: {actual!r} != {edges!r}')
umbrella_imports = [line.split()[1] for line in (LANE/'PalomarEinstein/E1.lean').read_text().splitlines()
                    if line.startswith('import PalomarEinstein.')]
if umbrella_imports != ['PalomarEinstein.E1.Controls']:
    fail('umbrella import changed')
print('PASS: acyclic local import DAG is the reviewed order')

for path in sources:
    text = path.read_text()
    if re.search(r'\b(sorry|sorryAx|native_decide|admit|axiom)\b', text):
        fail(f'forbidden placeholder/axiom token in {path.relative_to(LANE)}')
for stale in ('printedGeneralSpeedSq', 'original_p906_counterexample'):
    if any(stale in path.read_text() for path in sources):
        fail(f'superseded p906 identifier reintroduced: {stale}')
print('PASS: no placeholders, custom axioms, or superseded p906 identifiers')

build = (LANE/'logs/focused-build.log').read_text()
for token in ('Lean (version 4.35.0,', MATHLIB_HEAD,
              'ALL_E1_FOCUSED_STEPS_PASSED', 'exit_status: 0'):
    if token not in build:
        fail(f'focused build receipt missing {token}')
if 'warning:' in build or 'error:' in build:
    fail('focused build receipt contains a warning/error')
for path in sources:
    if f'{sha(path)}  {path}' not in build:
        fail(f'focused build lacks current source hash for {path.name}')
print('PASS: focused build exit/version/pin/current-source hashes; zero warnings')

axioms = {name: {x.strip() for x in items.replace('\n', ' ').split(',') if x.strip()}
          for name, items in AXIOM_RE.findall(build)}
required = {line.split()[2] for line in (LANE/'PalomarEinstein/E1/Audit.lean').read_text().splitlines()
            if line.startswith('#print axioms ')}
if set(axioms) != required:
    fail(f'axiom receipt declaration mismatch: got {len(axioms)}, expected {len(required)}')
bad = {name: values-ALLOWED for name, values in axioms.items() if not values <= ALLOWED}
if bad:
    fail(f'disallowed axioms: {bad}')
print(f'PASS: all {len(axioms)} #print axioms reports use only the permitted set')

for filename, marker in [('lake-build.log', 'Build completed successfully (8 jobs)'),
                         ('cold-copy-build.log', 'ALL_E1_FOCUSED_STEPS_PASSED')]:
    text = (LANE/'logs'/filename).read_text()
    if marker not in text or 'exit_status: 0' not in text:
        fail(f'Lake/cold-copy receipt failed or missing: {filename}')
    if 'warning:' in text or 'error:' in text or MATHLIB_HEAD not in text:
        fail(f'Lake/cold-copy receipt has warning/error/pin problem: {filename}')
    for path in sources:
        if sha(path) not in text:
            fail(f'{filename} lacks current source hash for {path.name}')
    extra_axioms = {name: {x.strip() for x in items.replace('\n', ' ').split(',') if x.strip()}
                    for name, items in AXIOM_RE.findall(text)}
    if set(extra_axioms) != required or any(not values <= ALLOWED for values in extra_axioms.values()):
        fail(f'Lake/cold-copy axiom reports invalid: {filename}')
print('PASS: integrated Lake and independent clean-copy builds, hashes, pins and axioms')

for filename, marker in [('legacy-symbolic.log', 'ALL INDEPENDENT SYMBOLIC CHECKS PASSED'),
                         ('extended-symbolic.log', 'ALL EXTENDED SYMBOLIC CHECKS PASSED')]:
    text = (LANE/'logs'/filename).read_text()
    if marker not in text or 'exit_status: 0' not in text:
        fail(f'symbolic receipt failed or missing: {filename}')
print('PASS: legacy and extended symbolic receipts')
print('ALL E1 RECEIPT CHECKS PASSED')
