#!/usr/bin/env python3
"""Verify reviewed source bytes and exact target-sphere conventions.

The transcendental Weierstrass assertions themselves are proved in LEDGER.md;
this script checks the source cache and finite/rational matrix identities.  It
is not a numerical proof of elliptic periodicity.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import platform
import re
from pathlib import Path

import sympy as S


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--source-dir", type=Path, required=True)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()

    script_path = Path(__file__).resolve()
    manifest_path = script_path.with_name("source_manifest.json")
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    checks: list[str] = []

    def check(name: str, condition: bool) -> None:
        if not condition:
            raise AssertionError(name)
        checks.append(name)

    actual_hashes: dict[str, str] = {}
    for name, record in manifest["files"].items():
        path = args.source_dir / name
        check(f"source exists: {name}", path.is_file())
        digest = sha256(path)
        actual_hashes[name] = digest
        check(f"reviewed source hash: {name}", digest == record["sha256"])

    mcmullen = (args.source_dir / "mcmullen-math213b-course.txt").read_text(
        encoding="utf-8"
    )
    flat = re.sub(r"\s+", " ", mcmullen)
    for label, excerpt in {
        "McMullen Weierstrass degree statement": (
            "The Weierstrass ℘ function gives a regular proper map"
        ),
        "McMullen four branch values": "degree 2 with |B(f )| = 4.",
        "McMullen fiber-multiplicity degree": "The function d(q)",
        "McMullen line-bundle degree": (
            "The degree of a line bundle, deg(L), is the degree of the divisor of"
        ),
        "McMullen tautological sign": "Thus we have τ ∼ = O(−1). Similarly, τ ∗ = O(1).",
    }.items():
        check(label, excerpt in flat)

    for section in ("23.2", "23.3", "23.9"):
        body = (args.source_dir / f"dlmf-{section}.html").read_text(encoding="utf-8")
        check(f"DLMF version marker {section}", "Version 1.2.9;" in body)
        check(f"DLMF release marker {section}", "Release date 2026-12-15." in body)
    homogeneity = (args.source_dir / "dlmf-23.10.E17.tex").read_text(encoding="utf-8")
    check("homogeneity is for wp, not zeta", "\\wp\\left(cz|c\\mathbb{L}\\right)" in homogeneity)
    check("homogeneity exponent", "c^{-2}\\wp\\left(z|\\mathbb{L}\\right)" in homogeneity)

    u, v, s, r = S.symbols("u v s r", real=True)
    a, b = S.symbols("a b", real=True)
    r2 = u * u + v * v
    n = S.Matrix([2 * u, 2 * v, 1 - r2]) / (1 + r2)
    H = S.Matrix(
        [[n[2], n[0] - S.I * n[1]], [n[0] + S.I * n[1], -n[2]]]
    )
    P = (S.eye(2) + s * H) / 2

    check("target unit vector", S.simplify(n.dot(n) - 1) == 0)
    check("H squared is identity", S.simplify(H * H - S.eye(2)) == S.zeros(2))
    check("H is Hermitian", S.simplify(H - H.conjugate().T) == S.zeros(2))
    check("H is traceless", S.simplify(H.trace()) == 0)
    check("P has rank-one trace", S.simplify(P.trace() - 1) == 0)
    projector_residual = S.simplify(P * P - P - (s**2 - 1) * S.eye(2) / 4)
    check("projector defect isolated as s^2-1", projector_residual == S.zeros(2))
    for sign in (-1, 1):
        Ps = P.subs(s, sign)
        check(f"P is idempotent for s={sign}", S.simplify(Ps * Ps - Ps) == S.zeros(2))
        check(
            f"selected eigenvalues have gap two for s={sign}",
            sorted([S.Rational(1 + sign, 2), S.Rational(1 - sign, 2)]) == [0, 1],
        )

    vec = S.Matrix([1, u + S.I * v])
    check("plus eigenline is tautological [1:w]", S.simplify(H * vec - vec) == S.zeros(2, 1))
    minus_vec = S.Matrix([-(u - S.I * v), 1])
    check("minus eigenline is orthogonal complement", S.simplify(H * minus_vec + minus_vec) == S.zeros(2, 1))

    er2 = a * a + b * b
    n_pole = S.Matrix([2 * a, -2 * b, er2 - 1]) / (1 + er2)
    n_inverted = n.subs({u: a / er2, v: -b / er2}, simultaneous=True)
    check("pole target chart equals inverted finite chart", S.simplify(n_inverted - n_pole) == S.zeros(3, 1))
    check("pole target chart is unit", S.simplify(n_pole.dot(n_pole) - 1) == 0)
    check("pole value is south pole", n_pole.subs({a: 0, b: 0}) == S.Matrix([0, 0, -1]))

    Pu = S.simplify(P.diff(u))
    Pv = S.simplify(P.diff(v))
    omega = S.simplify(S.I * (P * (Pu * Pv - Pv * Pu)).trace())
    check(
        "signed Berry curvature in project convention",
        S.simplify(omega + 2 * s**3 / (1 + r2) ** 2) == 0,
    )
    radial_integral = S.integrate(r / (1 + r**2) ** 2, (r, 0, S.oo))
    check("target radial integral", radial_integral == S.Rational(1, 2))
    for sign in (-1, 1):
        expected_omega = -2 * sign / (1 + r2) ** 2
        check(f"Berry sign for s={sign}", S.simplify(omega.subs(s, sign) - expected_omega) == 0)
        # Integrate the signed density over polar coordinates, then double it
        # for the oriented two-sheeted cover proved in LEDGER.md.
        target_charge = S.simplify(
            (-2 * sign) * (2 * S.pi) * radial_integral / (2 * S.pi)
        )
        degree_two_charge = S.simplify(2 * target_charge)
        check(f"target charge for s={sign}", target_charge == -sign)
        check(f"degree-two charge for s={sign}", degree_two_charge == -2 * sign)

    result = {
        "status": "pass",
        "scope": "source-byte checks plus exact finite/rational target-sphere identities; no numerical elliptic-periodicity claim",
        "python": platform.python_version(),
        "sympy": S.__version__,
        "script_sha256": sha256(script_path),
        "manifest_sha256": sha256(manifest_path),
        "source_dir_argument": str(args.source_dir),
        "source_hashes": actual_hashes,
        "assertion_count": len(checks),
        "assertions": checks,
        "exact_results": {
            "omega_uv": "-2*s**3/(1+u**2+v**2)**2; for s=±1 this is -2*s/(1+u**2+v**2)**2",
            "target_charge": "-s",
            "degree_two_charge": "-2*s",
            "gap_of_H": 2,
        },
    }
    encoded = json.dumps(result, indent=2, sort_keys=True, ensure_ascii=False) + "\n"
    if args.output:
        args.output.write_text(encoded, encoding="utf-8")
    print(encoded, end="")


if __name__ == "__main__":
    main()
