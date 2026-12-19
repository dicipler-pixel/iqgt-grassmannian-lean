#!/usr/bin/env python3
"""Audit final E2 compile logs; only the three accepted axioms are allowed."""

from pathlib import Path
import csv
import re
import sys

if len(sys.argv) not in (2, 3):
    raise SystemExit("usage: verify_build.py LOG_DIRECTORY [COVERAGE.tsv]")
log_dir = Path(sys.argv[1])
allowed = {"propext", "Classical.choice", "Quot.sound"}
required = {
    "E2.Historical.LightQuanta.log": [
        "perElectronStoppingEnergy_eq", "gramEquivalentStoppingEnergy_eq",
        "stokes_frequency_le", "stoppingEnergy_sub", "perElectronStoppingEnergy_sub",
        "gramEquivalentStoppingEnergy_sub",
        "frequency_eq_work_div_of_stoppingEnergy_eq_zero", "stoppingEnergy_pos_iff",
    ],
    "E2.Historical.BrownianMotion.log": [
        "preBrownian_variance", "mean_displacement", "meanSquare_displacement",
        "integrable_displacement_sq", "meanSquare_radius3", "stokesDenominator_ne_zero",
        "diffusionCoefficient_of_equilibria", "diffusionCoefficient_pos",
        "rms_displacement_elimination",
    ],
    "E2.Historical.MassEnergy.log": [
        "lorentzFactor_sub_second_order", "lorentzFactor_secondOrderResidual_pos",
        "opposite_pulse_transformedEnergy", "emission_energy_difference",
        "kineticEnergy_drop_of_same_offset", "mass_loss_of_truncated_drop",
    ],
    "E2.Integrated.log": [
        "rms_displacement_of_equilibria", "rms_preBrownian_displacement_of_equilibria",
        "rms_preBrownian_displacement_of_positive_equilibria",
    ],
    "E2.Controls.log": [
        "stokes_zero_scale_counterexample", "wrong_work_sign_counterexample",
        "missing_perElectron_N_counterexample",
        "diffusionCoefficient_underdetermined_at_zero_gradient",
        "badRmsD_matches_diffusion_formula", "badRmsD_ne_zero",
        "rms_displacement_negative_time_counterexample",
        "mass_loss_zero_speed_counterexample",
    ],
}

with (log_dir / "BUILDS.tsv").open(newline="") as handle:
    rows = list(csv.DictReader(handle, delimiter="\t"))
if len(rows) != 7:
    raise AssertionError(f"expected seven compiled modules, found {len(rows)}")
for row in rows:
    if row["exit_status"] != "0":
        raise AssertionError(f"failed compile row: {row}")

seen = set()
axiom_pattern = re.compile(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]")
for log_name, short_names in required.items():
    text = (log_dir / log_name).read_text()
    if re.search(r"\bwarning:|\berror(?:\(|:)|sorryAx", text):
        raise AssertionError(f"warning, error, or forbidden axiom in {log_name}")
    for short in short_names:
        namespace = "PalomarEinstein.E2.Controls" if log_name == "E2.Controls.log" else "PalomarEinstein.E2"
        full = f"{namespace}.{short}"
        if f"'{full}' depends on axioms:" not in text and f"'{full}' does not depend on any axioms" not in text:
            raise AssertionError(f"missing axiom report for {full} in {log_name}")
        seen.add(full)

all_found = set()
for path in log_dir.glob("*.log"):
    text = path.read_text()
    for declaration, axiom_text in axiom_pattern.findall(text):
        axioms = {item.strip() for item in axiom_text.split(",") if item.strip()}
        if not axioms <= allowed:
            raise AssertionError(f"disallowed axioms for {declaration}: {sorted(axioms - allowed)}")
        all_found.add(declaration)
if all_found != seen:
    raise AssertionError(f"unexpected or missing reports: symmetric difference {sorted(all_found ^ seen)}")
if len(seen) != 34:
    raise AssertionError(f"expected 34 public axiom reports, found {len(seen)}")
controls = {name for name in seen if name.startswith("PalomarEinstein.E2.Controls.")}
if len(controls) != 8 or len(seen - controls) != 26:
    raise AssertionError("expected 26 positive theorems and eight controls")
baseline_short = {
    "stokes_frequency_le", "stoppingEnergy_sub",
    "frequency_eq_work_div_of_stoppingEnergy_eq_zero", "stoppingEnergy_pos_iff",
    "lorentzFactor_sub_second_order", "opposite_pulse_transformedEnergy",
    "emission_energy_difference", "kineticEnergy_drop_of_same_offset",
    "mass_loss_of_truncated_drop", "preBrownian_variance", "meanSquare_displacement",
    "diffusionCoefficient_of_equilibria", "rms_displacement_elimination",
}
baseline = {f"PalomarEinstein.E2.{name}" for name in baseline_short}
if not baseline <= seen:
    raise AssertionError(f"accepted baseline declarations missing: {sorted(baseline - seen)}")
print("PASS: all 13 accepted theorem names preserved; 26 positive results and eight controls audited")
if len(sys.argv) == 3:
    with Path(sys.argv[2]).open(newline="") as handle:
        coverage_rows = [dict((key, value.strip()) for key, value in row.items())
                         for row in csv.DictReader(handle, delimiter="\t")]
    covered = {row["declaration"] for row in coverage_rows
               if row["kind"] == "theorem" and row["status"] == "proved"}
    if covered != seen:
        raise AssertionError(f"coverage/compiled declaration mismatch: {sorted(covered ^ seen)}")
    definitions = {row["declaration"] for row in coverage_rows
                   if row["kind"] == "definition" and row["status"] == "defined"}
    if len(definitions) != 7:
        raise AssertionError(f"expected seven explicit definitions, found {len(definitions)}")
    e2_dir = Path(sys.argv[2]).resolve().parent
    sources = [e2_dir / "E2.lean"] + sorted((e2_dir / "E2").rglob("*.lean"))
    forbidden = re.compile(r"\bsorryAx\b|\bsorry\b|\bnative_decide\b|\badmit\b|^\s*axiom\s", re.M)
    for source in sources:
        match = forbidden.search(source.read_text())
        if match:
            raise AssertionError(f"forbidden construct {match.group(0)!r} in {source}")
    if len(sources) != 7:
        raise AssertionError(f"expected seven Lean sources, found {len(sources)}")
    print(f"PASS: coverage ledger matches {len(covered)} proved declarations and seven definitions")
    print(f"PASS: scanned {len(sources)} Lean sources for forbidden proof constructs")
print(f"PASS: {len(rows)} modules exited 0; {len(seen)} declarations use only {sorted(allowed)}")
print("PASS: no warnings, compile errors, sorryAx, native_decide, admit, or custom axiom declarations detected")
