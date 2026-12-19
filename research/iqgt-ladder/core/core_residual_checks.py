#!/usr/bin/env python3
"""Exact checks for the IQGT residual identity and its domain boundaries.

All assertions in the main proof/counterexample fixtures use SymPy exact
arithmetic.  Seeded integer-matrix fixtures are independent exact checks, not
numerical evidence for a universal statement and not a replacement for Lean.
"""
from __future__ import annotations

import json
import random
from pathlib import Path
import sympy as sp

I = sp.I
Z0 = sp.zeros


def tr(a):
    return sp.simplify(sp.trace(a))


def dag(a):
    return a.conjugate().T


def projector_q(P, A, B):
    return sp.simplify(tr(P * dag(A) * B))


def metric(V, W):
    return sp.simplify(tr(V * W) / 2)


def curvature(P, V, W):
    return sp.simplify(I * tr(P * (V * W - W * V)))


def jtangent(P, V):
    return sp.simplify(I * (P * V - V * P))


def eij(n, i, j, value=1):
    out = Z0(n)
    out[i, j] = value
    return out


def projector(n, k):
    return sp.diag(*([1] * k + [0] * (n - k)))


def same(a, b):
    return sp.simplify(a - b) == Z0(a.rows, a.cols)


def residual(P, V, W):
    X = jtangent(P, V)
    r = metric(V, V)
    y = metric(V, W)
    x = metric(X, W)
    return sp.simplify(r * W - y * V - x * X)


def real_tangent(n, k, rng):
    S = Z0(n)
    for i in range(k):
        for j in range(k, n):
            # Small Gaussian integers make every subsequent trace exact.
            S[j, i] = rng.randint(-2, 2) + I * rng.randint(-2, 2)
    return sp.simplify(S + dag(S))


def main():
    out = {}

    # Signed qubit calibration and general residual identity on the full real
    # tangent at P.  This also checks the orientation x = Omega/2.
    P = sp.diag(1, 0)
    R = sp.diag(0, 1)
    sx = sp.Matrix([[0, 1], [1, 0]])
    sy = sp.Matrix([[0, -I], [I, 0]])
    assert jtangent(P, sx) == -sy
    assert projector_q(P, sx, sy) == I
    assert curvature(P, sx, sy) == -2
    assert curvature(P, sx, jtangent(P, sx)) == 2
    vx, vy, wx, wy = sp.symbols("v_x v_y w_x w_y", real=True)
    V = vx * sx + vy * sy
    W = wx * sx + wy * sy
    X = jtangent(P, V)
    Z = residual(P, V, W)
    r, y, x = metric(V, V), metric(V, W), metric(X, W)
    deficit = sp.simplify(r * metric(W, W) - y**2 - x**2)
    assert sp.factor(metric(Z, Z) - r * deficit) == 0
    assert sp.simplify(curvature(P, V, W) - 2 * x) == 0
    out["symbolic_qubit_residual"] = {
        "r": sp.factor(r),
        "curvature_coordinate_x": sp.factor(x),
        "deficit": sp.factor(deficit),
        "identity": "g(Z,Z) = r*(r*g(W,W)-g(V,W)^2-g(JV,W)^2)",
    }

    # Parametric saturation: the unscaled residual vanishes for a V + b JV.
    a, b = sp.symbols("a b", real=True)
    Wsat = a * V + b * X
    assert same(residual(P, V, Wsat), Z0(2))
    Omega_sat = sp.factor(curvature(P, V, Wsat))
    assert sp.factor(Omega_sat - 2 * b * r) == 0
    zero = Z0(2)
    assert curvature(P, zero, W) == 0
    assert residual(P, zero, W) == zero
    out["saturation_and_zero_case"] = {
        "Omega(V,aV+bJV)": Omega_sat,
        "residual_for_every_a_b": "zero matrix",
        "V=0": "0=0 for every real W; W=aV+bJV is not a necessary representation",
    }

    # Independent seeded exact fixtures in two different rank/sector shapes.
    rng = random.Random(20261218)
    tested = 0
    nonzero_deficit = 0
    saturating = 0
    for n, k, count in [(3, 1, 8), (4, 2, 8)]:
        Pn = projector(n, k)
        for _ in range(count):
            Vn = real_tangent(n, k, rng)
            Wn = real_tangent(n, k, rng)
            Xn = jtangent(Pn, Vn)
            rn = metric(Vn, Vn)
            yn = metric(Vn, Wn)
            xn = metric(Xn, Wn)
            Zn = residual(Pn, Vn, Wn)
            Dn = sp.simplify(rn * metric(Wn, Wn) - yn**2)
            identity_residual = sp.simplify(metric(Zn, Zn) - rn * (Dn - xn**2))
            assert identity_residual == 0
            assert sp.simplify(curvature(Pn, Vn, Wn) - 2 * xn) == 0
            if rn != 0:
                assert bool(Dn - xn**2 >= 0)
                assert (same(Zn, Z0(n))) == bool(Dn - xn**2 == 0)
            tested += 1
            if Dn - xn**2 != 0:
                nonzero_deficit += 1
            elif rn != 0:
                saturating += 1
    out["seeded_exact_residual_fixtures"] = {
        "seed": 20261218,
        "shapes": [[3, 1, 8], [4, 2, 8]],
        "pairs_tested": tested,
        "nonzero_deficit": nonzero_deficit,
        "zero_deficit_with_nonzero_V": saturating,
    }

    # Rank-one selected space alone is insufficient for universal saturation.
    P3 = projector(3, 1)
    V3 = eij(3, 0, 1) + eij(3, 1, 0)
    W3 = eij(3, 0, 2) + eij(3, 2, 0)
    D3 = metric(V3, V3) * metric(W3, W3) - metric(V3, W3) ** 2
    assert metric(V3, V3) == metric(W3, W3) == 1
    assert metric(V3, W3) == 0 and curvature(P3, V3, W3) == 0
    assert D3 == 1
    out["rank_scope_counterexample"] = {
        "projector": P3.tolist(),
        "V": V3.tolist(),
        "W": W3.tolist(),
        "Omega": 0,
        "det_metric_Gram": D3,
        "conclusion": "rank Pi = 1 in dimension 3 does not force every pair to saturate",
    }

    # On the complexification the raw commutator is not the imaginary part of
    # Q.  A is Q-null although nonzero.  This is a domain counterexample, not
    # a counterexample to the real-tangent theorem.
    A = eij(2, 0, 1)
    B = eij(2, 1, 0)
    assert P * A * P == Z0(2) and R * A * R == Z0(2)
    assert R * A * P == Z0(2)
    raw_omega = sp.simplify(I * tr(P * (A * B - B * A)))
    qab = projector_q(P, A, B)
    assert qab == 0 and raw_omega == I
    assert sp.simplify(raw_omega - (-2 * sp.im(qab))) == I
    assert projector_q(P, A, A) == 0 and A != Z0(2)
    out["complexification_counterexample"] = {
        "A": A.tolist(),
        "B": B.tolist(),
        "S_A=R*A*P": (R * A * P).tolist(),
        "Q(A,B)": qab,
        "i*Tr(P*[A,B])": raw_omega,
        "-2*Im(Q(A,B))": 0,
        "Q(A,A)": 0,
    }

    # Real layer zero versus total zero, followed by a complexified nonzero
    # induced layer in the kernel of its own Q form.
    Pt = projector(3, 2)
    P1 = projector(3, 1)
    Rt = sp.eye(3) - Pt
    Vreal = eij(3, 1, 2) + eij(3, 2, 1)
    Lreal = P1 * Vreal * Rt + Rt * Vreal * P1
    q1real = projector_q(P1, Lreal, Lreal)
    assert q1real == 0 and Lreal == Z0(3) and Vreal != Z0(3)
    Ac = eij(3, 0, 2) + eij(3, 2, 1)
    Lc = P1 * Ac * Rt + Rt * Ac * P1
    q1c = projector_q(P1, Lc, Lc)
    qtotalc = projector_q(Pt, Ac, Ac)
    assert q1c == 0 and Lc != Z0(3) and qtotalc == 1
    out["layer_zero_boundaries"] = {
        "real": {"q1": q1real, "L1_zero": True, "total_V_zero": False},
        "complexified": {
            "A": Ac.tolist(),
            "L1": Lc.tolist(),
            "q1": q1c,
            "L1_zero": False,
            "total_Q(A,A)": qtotalc,
        },
    }

    # Negative control for dropping the equal-norm condition in the abstract
    # residual lemma: vectors in R^2 with x scaled by two do not satisfy it.
    vv = sp.Matrix([1, 0])
    xx = sp.Matrix([0, 2])
    ww = sp.Matrix([1, 1])
    ip = lambda u, v: sp.simplify((u.T * v)[0])
    zz = ip(vv, vv) * ww - ip(vv, ww) * vv - ip(xx, ww) * xx
    lhs = ip(zz, zz)
    rhs = ip(vv, vv) * (ip(vv, vv) * ip(ww, ww) - ip(vv, ww)**2 - ip(xx, ww)**2)
    assert sp.simplify(lhs - rhs) != 0
    out["equal_norm_negative_control"] = {"lhs": lhs, "rhs": rhs, "difference": lhs-rhs}

    out["status"] = "PASS: all exact assertions; no floating-point proof claim"
    Path("core_residual_checks.json").write_text(json.dumps(out, indent=2, default=str) + "\n")
    print(json.dumps(out, indent=2, default=str))
    print("ALL CORE RESIDUAL CHECKS PASSED")


if __name__ == "__main__":
    main()
