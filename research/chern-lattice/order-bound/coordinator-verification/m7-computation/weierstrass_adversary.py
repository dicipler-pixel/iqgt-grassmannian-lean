#!/usr/bin/env python3
"""Exact and finite-truncation checks for the genuine Weierstrass definition.

The exact section checks square-lattice reindexing and cell translation algebra.
The numerical section evaluates DIRECT truncations of the same series used by
Mathlib.  Numerical PASS labels concern only the stated test tolerances.  No
quadrature, finite grid, or truncation asserts periodicity, a zero count,
valency, multiplicity, or degree.
"""
from __future__ import annotations

import hashlib
import json
import platform
from fractions import Fraction
from pathlib import Path
from typing import Any

import mpmath as mp
import sympy as sp

MP_DPS = 50
mp.mp.dps = MP_DPS
I = mp.j
checks: list[str] = []


def check(condition: bool, label: str) -> None:
    if not condition:
        raise AssertionError(label)
    checks.append(label)


def ctext(z: mp.mpc) -> str:
    return mp.nstr(z, 30)


def atext(z: Any) -> str:
    return mp.nstr(abs(z), 12)


# Exact algebra for rotation of one regularized summand.  This identity is also
# proved for the actual tsum in SquareLattice.lean; SymPy is only a cross-check.
z, ell = sp.symbols("z ell")
summand = 1 / (z - ell) ** 2 - 1 / ell**2
rotated = summand.subs({z: sp.I * z, ell: sp.I * ell})
check(sp.simplify(sp.expand(rotated + summand)) == 0,
      "exact summand rotation F(Iz,I ell)+F(z,ell)=0")
rotation_rows = []
for m in range(-2, 3):
    for n in range(-2, 3):
        a, b = -n, m
        c, d = -b, a
        e, f = -d, c
        g, h = -f, e
        check((c, d) == (-m, -n) and (e, f) == (n, -m) and (g, h) == (m, n),
              f"square rotation inverse/fourfold at ({m},{n})")
        rotation_rows.append([m, n, a, b, c, d, e, f, g, h])
p = (1 + sp.I) / 2
check(sp.simplify(sp.I * p - (p - 1)) == 0,
      "diagonal half period satisfies I*p=p-1")

# A translated CLOSED parallelogram has no lattice point on its boundary when
# both fixed edge coordinates alpha,alpha+1,beta,beta+1 are nonintegral.  This
# is a pole-avoidance certificate only: it says nothing about zeros of wp-a.
translations = []
for a, b in [(Fraction(1, 3), Fraction(1, 5)),
             (Fraction(2, 7), Fraction(3, 11)),
             (Fraction(-1, 4), Fraction(5, 13))]:
    fixed = [a, a + 1, b, b + 1]
    check(all(q.denominator != 1 for q in fixed),
          f"translated square-cell edges avoid lattice poles at ({a},{b})")
    translations.append({"alpha": str(a), "beta": str(b),
                         "fixed_edge_coordinates": [str(q) for q in fixed],
                         "zero_boundary_certificate": False})


def lattice_terms(w1: mp.mpc, w2: mp.mpc, radius: int):
    for m in range(-radius, radius + 1):
        for n in range(-radius, radius + 1):
            if m != 0 or n != 0:
                yield m * w1 + n * w2


def wp(zz: mp.mpc, w1: mp.mpc, w2: mp.mpc, radius: int) -> mp.mpc:
    # At the l=0 term 1/l^2 has Mathlib's meaning zero, leaving precisely 1/z^2.
    total = 1 / zz**2
    for l in lattice_terms(w1, w2, radius):
        total += 1 / (zz - l)**2 - 1 / l**2
    return total


def dwp(zz: mp.mpc, w1: mp.mpc, w2: mp.mpc, radius: int) -> mp.mpc:
    total = -2 / zz**3
    for l in lattice_terms(w1, w2, radius):
        total += -2 / (zz - l)**3
    return total


def invariant(w1: mp.mpc, w2: mp.mpc, radius: int, degree: int) -> mp.mpc:
    return mp.fsum(l**(-degree) for l in lattice_terms(w1, w2, radius))


def numeric_case(name: str, w1: Any, w2: Any, zz: Any) -> dict[str, Any]:
    w1, w2, zz = mp.mpc(w1), mp.mpc(w2), mp.mpc(zz)
    values = {r: wp(zz, w1, w2, r) for r in (40, 80)}
    periodic_1 = wp(zz + w1, w1, w2, 80) - values[80]
    periodic_2 = wp(zz + w2, w1, w2, 80) - values[80]
    g2 = 60 * invariant(w1, w2, 80, 4)
    g3 = 140 * invariant(w1, w2, 80, 6)
    relation = dwp(zz, w1, w2, 80)**2 - (
        4 * values[80]**3 - g2 * values[80] - g3)
    # These generous tolerances are regression tests for a truncated-series
    # implementation, NOT certified estimates for omission of the tail.
    check(abs(periodic_1) < mp.mpf("0.03"), f"{name} period-one diagnostic")
    check(abs(periodic_2) < mp.mpf("0.03"), f"{name} period-two diagnostic")
    check(abs(relation) < mp.mpf("0.12"), f"{name} differential-relation diagnostic")
    check(abs(values[40] - values[80]) < mp.mpf("0.01"),
          f"{name} radius-40/80 truncation difference diagnostic")
    return {
        "periods": [ctext(w1), ctext(w2)], "z": ctext(zz),
        "radius_40_wp": ctext(values[40]), "radius_80_wp": ctext(values[80]),
        "abs_radius_40_minus_80": atext(values[40] - values[80]),
        "abs_period_one_residual": atext(periodic_1),
        "abs_period_two_residual": atext(periodic_2),
        "radius_80_g2": ctext(g2), "radius_80_g3": ctext(g3),
        "abs_differential_relation_residual": atext(relation),
        "test_tolerances": {"periodic": "0.03", "relation": "0.12",
                            "truncation_difference": "0.01"},
        "formal_scope": "finite truncations only; no tail bound or global theorem",
    }


square = numeric_case("square", 1, I, mp.mpc("0.23", "0.17"))
skew = numeric_case("skew", 1, mp.mpc("0.31", "1.27"),
                    mp.mpc("0.23", "0.17"))

half_square: dict[str, Any] = {}
for label, hh in (("omega1_half", mp.mpf("0.5")),
                  ("omega2_half", I / 2), ("diagonal_half", (1 + I) / 2)):
    value = wp(hh, 1, I, 80)
    half_square[label] = {"z": ctext(hh), "wp_radius_80": ctext(value),
                          "abs_value": atext(value)}
rotation_error = wp(I / 2, 1, I, 80) + wp(mp.mpf("0.5"), 1, I, 80)
diagonal_error = wp((1 + I) / 2, 1, I, 80)
g3_square = 140 * invariant(1, I, 80, 6)
check(abs(rotation_error) < mp.mpf("1e-30"),
      "square axial half values are paired in the finite symmetric truncation")
check(abs(diagonal_error) < mp.mpf("0.003"),
      "square diagonal half value is near zero at radius 80")
check(abs(g3_square) < mp.mpf("1e-30"),
      "square g3 vanishes in the finite symmetric truncation")

source = Path("/opt/mathlib/Mathlib/Analysis/SpecialFunctions/Elliptic/Weierstrass.lean")
result = {
    "status": "CHECKS_PASSED_NON_THEOREM",
    "python": platform.python_version(), "mpmath": mp.__version__, "sympy": sp.__version__,
    "mp_dps": MP_DPS,
    "exact_assertions_and_numerical_diagnostics_passed": len(checks),
    "exact": {
        "summand_rotation": "F(Iz,I ell)=-F(z,ell)",
        "square_rotation_rows_mn_a_b_negpair_fourfold": rotation_rows,
        "translated_closed_cell_pole_avoidance": translations,
        "warning": "No zero-boundary avoidance or zero count is supplied.",
    },
    "numeric": {"square_generic": square, "skew_generic": skew,
                "square_half_periods": half_square,
                "abs_axial_pair_sum": atext(rotation_error),
                "abs_diagonal_value": atext(diagonal_error),
                "abs_square_g3": atext(g3_square)},
    "mathlib_source": str(source),
    "mathlib_source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
    "mathlib_definition_checked": "sum over l of (1/(z-l)^2 - 1/l^2), with l=0 giving 1/z^2",
    "not_proved": [
        "no argument-principle or quadrature computation was performed",
        "no finite truncation error is a formal bound",
        "no upper or exact valency statement, no cell zero-order sum, no degree theorem",
        "numeric nonvanishing is never used to discharge a Lean hypothesis",
    ],
    "labels": checks,
}
print(json.dumps(result, indent=2, sort_keys=True))
