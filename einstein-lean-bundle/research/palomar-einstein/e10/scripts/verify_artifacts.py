#!/usr/bin/env python3
"""Mechanical hash, construct, nonempty-object and axiom audit for the E10 recovery."""
from pathlib import Path
import hashlib, re, subprocess
ROOT = Path(__file__).resolve().parents[1]
REPO = ROOT.parents[2]
expected_names = {
    'second_bianchi_at_connection_zero', 'twice_contracted_second_bianchi',
    'ricci_divergence_eq_half_scalarDerivative', 'einsteinLambda_divergence_zero',
    'full_einsteinLambda_divergence_zero', 'matter_divergence_zero_of_field_equation',
    'reduce_52_to_52a', 'conservation_56_of_55_and_52a',
    'curvatureDerivative_first', 'curvatureDerivative_last', 'curvatureDerivative_bianchi',
    'wrongInverseMetric_reduced_divergence', 'inverse_metric_is_necessary',
    'fullLeibniz_needs_inverse_metricity',
    'fullLeibniz_needs_inverse_metric_inverse_derivative',
    'source_trace_reversal_dimensionTwo_counterexample',
    'zero_coupling_matter_counterexample',
}
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
historical = ROOT / 'PalomarEinstein/E10/Historical/Conservation.lean'
accepted = REPO / '.ultramath/smxs5s3ep/m10/Conservation.lean'
assert sha(historical) == sha(accepted) == 'a0da85b2b72eb27f1465a0899117f67128ed1927f17868994d7a4aa235763c53'
assert (REPO / '.ultramath/smxszekzx/m10/REPORT.md').exists() is False, 'm10 must not be rewritten as submitted history'
sources = sorted((ROOT / 'PalomarEinstein').rglob('*.lean'))
assert len(sources) == 5
for source in sources:
    text = source.read_text()
    assert not re.search(r'\b(sorry|sorryAx|admit|native_decide|unsafe)\b', text), source
    assert not re.search(r'^\s*axiom\s+', text, re.M), source
    object_path = ROOT / '.scratch/olean' / source.relative_to(ROOT).with_suffix('.olean')
    assert object_path.is_file() and object_path.stat().st_size > 0, object_path
logs = list((ROOT / 'logs').glob('0*-*.log'))
assert len(logs) == 5, [p.name for p in logs]
all_reports = {}
for log in logs:
    text = log.read_text()
    assert 'Lean (version 4.35.0,' in text, log
    assert 'mathlib_head=56a005855ea17e0b0958f73ec801ae140b0a1679' in text, log
    assert 'command_exit=1' not in text and 'error:' not in text and 'warning:' not in text, log
    assert re.search(r'(?m)^exit_status=0$', text), log
    for name, body in re.findall(r"'([^']+)' depends on axioms: \[(.*?)\]", text, re.S):
        axioms = set(re.split(r'[,\s]+', body.strip()))
        assert axioms and axioms <= {'propext', 'Classical.choice', 'Quot.sound'}, (log, name, axioms)
        all_reports[name.rsplit('.', 1)[-1]] = axioms
assert set(all_reports) == expected_names, (set(all_reports) ^ expected_names)
assert (ROOT / 'scripts/check_linearized.py').read_bytes() == (REPO / '.ultramath/smxs5s3ep/m10/check_linearized.py').read_bytes()
# The copied numerical check is genuine evidence, with a nonzero derivative jet.
result = subprocess.run(['python3', 'scripts/check_linearized.py'], cwd=ROOT,
                        text=True, capture_output=True)
assert result.returncode == 0, result.stdout + result.stderr
assert 'Bianchi cyclic equations checked: 1024' in result.stdout
assert 'Nonzero D components at normal point: 72' in result.stdout
print('E10_RECOVERY_GATE_PASS')
print(f'sources={len(sources)} nonempty_objects=5 clean_logs=5')
print(f'unique_audited_declarations={len(all_reports)} permitted_axiom_subsets_only')
print('accepted_history_changed=false accepted_source_sha256=' + sha(historical))
print('symbolic=1024_Bianchi_and_4_Ricci_4_Einstein_components_nonzero_D=72')
print('scope=conditional finite component layer; not analytic Bianchi or source equation 55')
