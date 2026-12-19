#!/usr/bin/env python3
"""Exact falsification checks for the trigonometric two-band torus model.

The ordinary proof is in TRIGONOMETRIC_QWZ.md and ../metric/TWO_BAND_RANK.md.
This script uses exact SymPy algebra only; it does not numerically integrate a
Chern number and it is not a substitute for the regular-value degree proof.
Run from the project root:
  PYTHONDONTWRITEBYTECODE=1 python3 research/chern-lattice/model/check_qwz.py
"""
from __future__ import annotations

import json
import platform
from pathlib import Path

import sympy as sp

x, y = sp.symbols("x y", real=True)
sx, sy = sp.sin(x), sp.sin(y)
cx, cy = sp.cos(x), sp.cos(y)
I2 = sp.eye(2)
ZI = sp.zeros(2)
sigma_x = sp.Matrix([[0, 1], [1, 0]])
sigma_y = sp.Matrix([[0, -sp.I], [sp.I, 0]])
sigma_z = sp.Matrix([[1, 0], [0, -1]])

d = sp.Matrix([sx, sy, cx + cy - 1])
a = sp.diff(d, x)
b = sp.diff(d, y)
R = 3 - 2 * cx - 2 * cy + 2 * cx * cy
r = sp.sqrt(R)
T = cx + cy - cx * cy
H = d[0] * sigma_x + d[1] * sigma_y + d[2] * sigma_z
h = H / r

checks: list[str] = []


def simp(expr: sp.Expr) -> sp.Expr:
    return sp.trigsimp(sp.simplify(sp.expand(expr)))


def check(condition: bool, label: str) -> None:
    if not condition:
        raise AssertionError(label)
    checks.append(label)


def check_zero(expr: sp.Expr, label: str) -> None:
    check(simp(expr) == 0, label)


def check_matrix_zero(matrix: sp.Matrix, label: str) -> None:
    check(all(simp(entry) == 0 for entry in matrix), label)


def normalized_derivative(v: sp.Matrix) -> sp.Matrix:
    """Derivative of n=d/r in the direction with d-derivative v."""
    return sp.simplify((v - d * ((d.dot(v)) / R)) / r)


# A: explicit matrix, separate two-periodicity and orthogonal projectors.
check_matrix_zero(H - sp.Matrix([[d[2], d[0] - sp.I * d[1]],
                                 [d[0] + sp.I * d[1], -d[2]]]),
                  "explicit Hermitian 2x2 Hamiltonian")
check(H.adjoint() == H, "H is Hermitian")
check_matrix_zero(H.subs(x, x + 2 * sp.pi) - H, "H(x+2pi,y)=H(x,y)")
check_matrix_zero(H.subs(y, y + 2 * sp.pi) - H, "H(x,y+2pi)=H(x,y)")
check_matrix_zero(H * H - R * I2, "H^2=R I after trigonometric reduction")
check_zero(d.dot(d) - R, "R equals |d|^2")
check_zero(R - (1 + 2 * (1 - cx) * (1 - cy)),
           "R=1+2(1-cos x)(1-cos y)")
check_zero(d.dot(a.cross(b)) - T, "degree numerator Delta")

A, B = normalized_derivative(a), normalized_derivative(b)
check_matrix_zero(A - sp.diff(d / r, x), "finite-chart D_x n formula")
check_matrix_zero(B - sp.diff(d / r, y), "finite-chart D_y n formula")
check_matrix_zero(A.dot(d) * I2, "D_x n is perpendicular to d")
check_matrix_zero(B.dot(d) * I2, "D_y n is perpendicular to d")
check_zero(d.dot(A.cross(B)) / r - T / (R * r),
           "n dot (D_x n cross D_y n)=Delta/r^3")

# General QGT formulas derived from the actual projectors and checked directly
# for both selected bands.  Curvature uses the project's Omega=-2 Im Q rule.
rho = sp.symbols("rho", positive=True)
for s in (1, -1):
    P = (I2 + s * h) / 2
    Px, Py = sp.diff(P, x), sp.diff(P, y)
    check_matrix_zero(P * P - P, f"P_{s:+d} idempotent")
    P_positive_r = P.subs(r, rho)
    check_matrix_zero(P_positive_r.adjoint() - P_positive_r,
                      f"P_{s:+d} Hermitian for the positive normalization")
    check(simp(sp.trace(P) - 1) == 0, f"P_{s:+d} has rank/trace one")
    check_matrix_zero(H * P - s * r * P, f"P_{s:+d} selects eigenvalue s*r")
    check_matrix_zero(H * (I2 - P) + s * r * (I2 - P),
                      f"complement of P_{s:+d} has eigenvalue -s*r")
    # Full generic matrix products are intentionally avoided: direct exact
    # projector evaluation at a regular point, a rank-one null point, and a
    # second null point is fast falsification support for the proved formulas.
    for X, Y in ((0, 0), (sp.pi / 2, sp.pi / 2), (sp.pi / 3, sp.pi)):
        point = {x: X, y: Y}
        P0 = sp.simplify(P.subs(point))
        Px0, Py0 = sp.simplify(Px.subs(point)), sp.simplify(Py.subs(point))
        A0q, B0q = sp.simplify(A.subs(point)), sp.simplify(B.subs(point))
        n0 = sp.simplify((d / r).subs(point))
        direct = (sp.trace(P0 * Px0 * Px0), sp.trace(P0 * Px0 * Py0),
                  sp.trace(P0 * Py0 * Py0))
        expected = (A0q.dot(A0q) / 4,
                    A0q.dot(B0q) / 4 + sp.I * s * n0.dot(A0q.cross(B0q)) / 4,
                    B0q.dot(B0q) / 4)
        for name, actual, wanted in zip(("Q_xx", "Q_xy", "Q_yy"), direct, expected):
            check_zero(actual - wanted,
                       f"{name} projector formula s={s:+d} at ({X},{Y})")

# Determinant formula and signed project-convention curvature.
gxx = (R * a.dot(a) - (d.dot(a)) ** 2) / (4 * R**2)
gxy = (R * a.dot(b) - d.dot(a) * d.dot(b)) / (4 * R**2)
gyy = (R * b.dot(b) - (d.dot(b)) ** 2) / (4 * R**2)
g = sp.Matrix([[gxx, gxy], [gxy, gyy]])
check_matrix_zero(g[0, 0] * I2 - A.dot(A) * I2 / 4, "g_xx in d coordinates")
check_matrix_zero(g[0, 1] * I2 - A.dot(B) * I2 / 4, "g_xy in d coordinates")
check_matrix_zero(g[1, 1] * I2 - B.dot(B) * I2 / 4, "g_yy in d coordinates")
check_zero(sp.det(g) - T**2 / (16 * R**3),
           "det g=Delta^2/(16*R^3)")
check_zero(T - (1 - (1 - cx) * (1 - cy)),
           "Delta=1-(1-cos x)(1-cos y)")

# C: north pole has only one preimage and its differential is oriented +1.
trim_values = {(X, Y): sp.simplify(d[2].subs({x: X, y: Y}))
               for X in (0, sp.pi) for Y in (0, sp.pi)}
check(trim_values == {(0, 0): 1, (sp.pi, 0): -1,
                      (0, sp.pi): -1, (sp.pi, sp.pi): -3},
      "north-pole preimage filtering at the four TRIM")
A0, B0 = A.subs({x: 0, y: 0}), B.subs({x: 0, y: 0})
check(A0 == sp.Matrix([1, 0, 0]) and B0 == sp.Matrix([0, 1, 0]),
      "north-pole differential is the oriented identity")

# D: a regular, exactly located rank-one QGT point, with no coordinate pole.
pstar = {x: sp.pi / 2, y: sp.pi / 2}
gstar = sp.simplify(g.subs(pstar))
Astar, Bstar = sp.simplify(A.subs(pstar)), sp.simplify(B.subs(pstar))
dstar = d.subs(pstar)
check(dstar == sp.Matrix([1, 1, -1]), "singular-point d vector")
check(gstar == sp.Matrix([[sp.Rational(1, 18), sp.Rational(1, 18)],
                          [sp.Rational(1, 18), sp.Rational(1, 18)]]),
      "exact QGT Gram matrix at (pi/2,pi/2)")
check(gstar.det() == 0 and gstar.rank() == 1, "QGT Gram rank at pstar")
check(Astar - Bstar == sp.zeros(3, 1), "null tangent is d_x-d_y")
check(Astar != sp.zeros(3, 1) and Astar.dot(Astar) == sp.Rational(2, 9),
      "independent retained tangent at pstar")
check(Bstar == Astar, "two coordinate tangent rows are equal, not zero")
check(simp(R.subs(pstar) - 3) == 0, "R=3 at pstar")
check(simp(T.subs(pstar)) == 0, "Delta=0 at pstar")

# On the entire claimed singular locus uv=1 gives R=3; this is exact algebra,
# not a finite-grid statement about the location of the full locus.
u, v = sp.symbols("u v", real=True)
check(simp((1 + 2 * u * v).subs(u, 1 / v) - 3) == 0,
      "Delta=0 implies R=3 on the exact singular locus")

result = {
    "status": "PASS",
    "exact_assertions_passed": len(checks),
    "python": platform.python_version(),
    "sympy": sp.__version__,
    "base": "(R/2*pi*Z)^2, oriented by dx wedge dy",
    "R": "3 - 2*cos(x) - 2*cos(y) + 2*cos(x)*cos(y)",
    "Delta": "cos(x) + cos(y) - cos(x)*cos(y)",
    "gap": "2*sqrt(R), globally in [2,6]",
    "degree_n": 1,
    "Chern_project_convention": {"s=+1": -1, "s=-1": 1},
    "det_g": "Delta^2/(16*R^3)",
    "singular_locus": "(1-cos(x))*(1-cos(y)) = 1",
    "pstar": "(pi/2,pi/2)",
    "g_pstar": "[[1/18,1/18],[1/18,1/18]]",
    "gap_pstar": "2*sqrt(3)",
    "retained_tangent": "D_x n != 0; D_y n = D_x n; D_x n-D_y n=0",
    "checks": checks,
    "scope": "Exact algebra support; degree is proved separately by a regular preimage, not by integration here.",
}
print(json.dumps(result, indent=2, sort_keys=True))
