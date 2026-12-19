#!/usr/bin/env python3
"""Audit the focused E6 Lean receipt without interpreting a green exit as fidelity."""
from hashlib import sha256
from pathlib import Path
import re

SOURCE = Path("PalomarEinstein/E6/Cosmology.lean")
LOG = Path("logs/cosmology-final.log")
EXPECTED_SHA256 = "b4f16f327db7d166565754ac12f86d837546aed8fa0432e462d6171cb551d58e"
PREFIX = "PalomarEinstein.E6."
SHORT_NAMES = (
    "Cosmology1917.sphericalMetric_symm",
    "Cosmology1917.sphericalMetricDerivative_zero",
    "Cosmology1917.sphericalSecondMetricJet_metric_symm",
    "Cosmology1917.dGammaOfSecondMetricJet_spherical",
    "Cosmology1917.standardRicciZero_of_secondMetricJet",
    "Cosmology1917.standardRicciZero_spherical",
    "Cosmology1917.einsteinScalar_spherical",
    "Cosmology1917.fieldResiduals_zero_iff",
    "Cosmology1917.zero_lambda_incompatible_with_positive_dust",
    "Cosmology1917.mass_forms",
    "Waves1918.planeWave_vacuum",
    "Waves1918.ttAmplitude_harmonic",
    "Waves1918.ttAmplitude_spatial_trace",
    "Cosmology1917.ricci_factor_two_control",
    "Cosmology1917.einstein_source_sign_control",
    "Cosmology1917.positive_dust_zero_lambda_residual_control",
    "Waves1918.planeWaveSpeed_vacuum_residual",
    "Waves1918.speed_two_residual_control",
    "Waves1918.speed_two_residual_nonzero",
    "Waves1918.longitudinal_harmonic_control",
    "Waves1918.gaugeSignWitness_harmonic",
    "Waves1918.wrong_gauge_sign_control",
    "Waves1918.untracedAmplitude_harmonic",
    "Waves1918.untracedAmplitude_spatial_trace_control",
)
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}

def require(condition: bool, message: str) -> None:
    if not condition:
        raise AssertionError(message)

source_bytes = SOURCE.read_bytes()
actual_hash = sha256(source_bytes).hexdigest()
require(actual_hash == EXPECTED_SHA256, f"source hash changed: {actual_hash}")
text = LOG.read_text(encoding="utf-8")
require("Lean (version 4.35.0," in text, "active Lean version missing")
require("COMMAND lean -j 1 PalomarEinstein/E6/Cosmology.lean" in text,
        "exact focused command missing")
require("EXIT 0" in text, "successful compiler exit missing")
require("error:" not in text and "warning:" not in text,
        "errors or untriaged linter warnings in final receipt")
require("sorryAx" not in text, "sorryAx in final receipt")

blocks = re.findall(r"'([^']+)' depends on axioms: \[(.*?)\]", text, re.DOTALL)
axioms = {name: {item for item in re.split(r"[,\s]+", body.strip()) if item}
          for name, body in blocks}
expected = {PREFIX + name for name in SHORT_NAMES}
require(set(axioms) == expected,
        f"declaration coverage mismatch: missing={sorted(expected-set(axioms))}, "
        f"extra={sorted(set(axioms)-expected)}")
for name, used in sorted(axioms.items()):
    require(used <= ALLOWED, f"forbidden axioms for {name}: {sorted(used-ALLOWED)}")

source = source_bytes.decode("utf-8")
for token in ("sorryAx", "native_decide", "admit"):
    require(token not in source, f"forbidden token {token} in source")
require(not re.search(r"\bsorry\b", source), "sorry in source")
require(not re.search(r"^\s*axiom\s+", source, re.MULTILINE), "custom axiom declaration")

print(f"PASS: source SHA-256 {actual_hash}")
print("PASS: Lean 4.35.0, exact focused command, exit 0, no warnings/errors")
print(f"PASS: exact {len(expected)}-declaration receipt and permitted axioms only")
print("PASS: curvature factor/sign, positive-dust, speed, longitudinal, gauge-sign, and trace controls present")
