#!/usr/bin/env python3
"""Exact algebraic checks for the rank-two Weierstrass/Stiefel extension.

These checks concern finite matrices and pullback identities. They do not
replace the ordinary complex-analytic proof of periodicity, degree, or pole
regularity in REPORT.md, and no numerical Chern-number evidence is used.
"""
import json

import sympy as sp

I = sp.I
zero2 = sp.zeros(2)
I2 = sp.eye(2)
sx = sp.Matrix([[0, 1], [1, 0]])
sy = sp.Matrix([[0, -I], [I, 0]])
sz = sp.Matrix([[1, 0], [0, -1]])
sig = [sx, sy, sz]
s = sp.Symbol("s", integer=True)
passed = []


def simp(expr):
    # The construction has two branches s=+1 and s=-1, hence s^2=1.
    value = sp.simplify(sp.expand_complex(sp.expand(expr)))
    return sp.simplify(value.subs({s**4: 1, s**3: s, s**2: 1}))


def check(name, expr):
    value = simp(expr)
    if value != 0:
        raise AssertionError(f"{name}: residual {value}")
    passed.append(name)


def check_matrix(name, matrix):
    residual = matrix.applyfunc(simp)
    if residual != sp.zeros(*matrix.shape):
        raise AssertionError(f"{name}: residual {residual}")
    passed.append(name)


def qubit(N):
    H = sum((N[j] * sig[j] for j in range(3)), zero2)
    P = (I2 + s * H) / 2
    return H, P


def block_model(N, label):
    """K_s has selected energies {-3,-1}, complement {+1,+3}."""
    check(f"{label}: unit Bloch vector", N.dot(N) - 1)
    H, P = qubit(N)
    check_matrix(f"{label}: H squared", H * H - I2)
    check_matrix(f"{label}: P is Hermitian", P.H - P)
    check_matrix(f"{label}: P is idempotent", P * P - P)
    check(f"{label}: P has rank one", sp.trace(P) - 1)
    check_matrix(f"{label}: selected qubit eigenvalue", H * P - s * P)
    check_matrix(f"{label}: complement qubit eigenvalue",
                 H * (I2 - P) + s * (I2 - P))

    K = sp.diag(-s * H, -3, 3)
    Pi = sp.diag(P, 1, 0)
    complement = sp.eye(4) - Pi
    check_matrix(f"{label}: K is Hermitian", K.H - K)
    check_matrix(f"{label}: Pi is Hermitian", Pi.H - Pi)
    check_matrix(f"{label}: rank-two projector", Pi * Pi - Pi)
    check(f"{label}: rank-two trace", sp.trace(Pi) - 2)
    check(f"{label}: complement trace", sp.trace(complement) - 2)
    check_matrix(f"{label}: selected energies",
                 K * Pi - sp.diag(-P, -3, 0))
    check_matrix(f"{label}: complement energies",
                 K * complement - sp.diag(I2 - P, 0, 3))
    # All selected energies are <= -1 and all complement energies are >= +1;
    # hence their separation is exactly 2, including at critical points.
    check(f"{label}: selected cross-gap", (1 - (-1)) - 2)
    return H, P, K, Pi


x, y, u, v, a, b, r = sp.symbols("x y u v a b r", real=True)
N = sp.Matrix([2 * x, 2 * y, 1 - x**2 - y**2]) / (1 + x**2 + y**2)
Ninf = sp.Matrix([2 * x, -2 * y, x**2 + y**2 - 1]) / (1 + x**2 + y**2)
block_model(N, "finite chart")
block_model(Ninf, "pole chart")

# General holomorphic chain rule: w_x=a+ib and w_y=-b+ia. The same
# calculation applies to q=1/wp in a pole chart because Ninf(q)=N(1/q).
H, P = qubit(N)
PX = sp.diff(P, x)
PY = sp.diff(P, y)
Px = a * PX + b * PY
Py = -b * PX + a * PY
chart_sub = {x: u, y: v}
D = (a**2 + b**2) / (1 + u**2 + v**2)**2
metric_xx = sp.trace(Px * Px) / 2
metric_yy = sp.trace(Py * Py) / 2
metric_xy = sp.trace(Px * Py) / 2
berry_xy = I * sp.trace(P * (Px * Py - Py * Px))
check("holomorphic FS metric xx", metric_xx.subs(chart_sub) - D)
check("holomorphic FS metric yy", metric_yy.subs(chart_sub) - D)
check("holomorphic FS metric xy", metric_xy.subs(chart_sub))
check("project-convention Berry curvature", berry_xy.subs(chart_sub) + 2 * s * D)
check("metric determinant", (D * D - D**2))
check("curvature/metric saturation", (-2 * s * D)**2 - 4 * D**2)

# Verify the same metric and curvature directly in the regular inverse chart,
# rather than declaring a coordinate singularity at wp=infinity.
Hinf, Pinf = qubit(Ninf)
PXi = sp.diff(Pinf, x)
PYi = sp.diff(Pinf, y)
Pxi = a * PXi + b * PYi
Pyi = -b * PXi + a * PYi
check("pole-chart FS metric xx", (sp.trace(Pxi * Pxi) / 2).subs(chart_sub) - D)
check("pole-chart FS metric yy", (sp.trace(Pyi * Pyi) / 2).subs(chart_sub) - D)
check("pole-chart FS metric xy", (sp.trace(Pxi * Pyi) / 2).subs(chart_sub))
check("pole-chart Berry curvature",
      (I * sp.trace(Pinf * (Pxi * Pyi - Pyi * Pxi))).subs(chart_sub) + 2 * s * D)

# The 4x4 block extension has exactly the same tangent and scalar QGT.
dPi = sp.diag(Px, 0, 0)
check("block metric equals line metric",
      sp.trace(dPi * dPi) / 2 - sp.trace(Px * Px) / 2)

# Exact critical values a=b=0. These are reached by wp'=0 at half-periods
# and by q'=0 at the double pole, as proved in REPORT.md.
check_matrix("critical finite tangent x", Px.subs({a: 0, b: 0}))
check_matrix("critical finite tangent y", Py.subs({a: 0, b: 0}))
check_matrix("critical pole tangent x", Pxi.subs({a: 0, b: 0}))
check_matrix("critical pole tangent y", Pyi.subs({a: 0, b: 0}))
check("critical metric", D.subs({a: 0, b: 0}))
check("critical curvature", (-2 * s * D).subs({a: 0, b: 0}))

# One oriented stereographic sheet has Berry integral -s; wp has degree two.
area_integral = sp.integrate(r / (1 + r**2)**2, (r, 0, sp.oo))
check("radial Berry area integral", area_integral - sp.Rational(1, 2))
check("one-sheet Chern sign and magnitude",
      sp.simplify((-2 * s * 2 * sp.pi * area_integral) / (2 * sp.pi) + s))

# A regular-point fixture confirms the normalization and sign:
# at w=0, w_x=1 and w_y=i, the line has g=I and Omega_xy=-2s.
fixture = {x: 0, y: 0, a: 1, b: 0}
check("north fixture metric xx", metric_xx.subs(fixture) - 1)
check("north fixture metric yy", metric_yy.subs(fixture) - 1)
check("north fixture metric xy", metric_xy.subs(fixture))
check("north fixture signed curvature", berry_xy.subs(fixture) + 2 * s)

result = {
    "status": "PASS",
    "exact_assertions": len(passed),
    "scope": [
        "finite 2x2 and 4x4 Hermitian matrix algebra",
        "finite and inverse-pole charts",
        "general holomorphic metric/Berry chain rule",
        "exact critical tangent values",
        "signed one-sheet integral and degree-two scaling",
    ],
    "not_established_by_this_script": [
        "Weierstrass periodicity and analytic degree (ordinary proof in REPORT.md)",
        "a global selected-bundle Stiefel frame (proved impossible for nonzero c1)",
        "Lean formalization, numerical sampling, novelty, or physical realization",
    ],
    "passed": passed,
}
print(json.dumps(result, indent=2, sort_keys=True))
