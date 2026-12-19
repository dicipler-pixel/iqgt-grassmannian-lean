#!/usr/bin/env python3
"""Exact controls for LADDER.md.  Run: python3 checks.py

Finite formulas use Fraction (not floating point).  The matrix counterexample
uses SymPy exact complex arithmetic.  These are executable checks of the stated
finite identities, not numerical evidence for a physical atomic model.
"""
from fractions import Fraction as F
from itertools import product
import sympy as sp


def ipow(x, p):
    """Exact integer power, rejecting a zero gap at a negative exponent."""
    if p >= 0:
        return x**p
    if x == 0:
        raise ZeroDivisionError("negative moments require strictly positive gaps")
    return 1 / x ** (-p)


def pair_sum(weights, gaps, p):
    assert len(weights) == len(gaps)
    assert all(g > 0 for g in gaps), "strictly positive support is required"
    return sum((w * ipow(g, p) for w, g in zip(weights, gaps)), F(0))


def oscillator_s(weights, gaps, k):
    # VOTKP convention f_i = 2 Delta_i |a_i|^2, with weights = |a_i|^2.
    return sum((2 * g * w * ipow(g, k) for w, g in zip(weights, gaps)), F(0))


def check_index_shift():
    weights = [F(1, 3), F(0), F(2), F(5, 7)]
    gaps = [F(1), F(2), F(3), F(9, 2)]
    for k in range(-8, 9):
        assert oscillator_s(weights, gaps, k) == 2 * pair_sum(weights, gaps, k + 1)
    assert oscillator_s(weights, gaps, -3) == 2 * pair_sum(weights, gaps, -2)
    print("PASS index shift S(k)=2M(k+1), k=-8,...,8 (including S(-3))")


def check_hydrogen_reported_rungs():
    # Values transcribed from VOTKP v3.4A section 37.  This script tests their
    # moment inequalities; it does NOT independently recompute a hydrogen atom.
    S = {
        -6: F(297541, 1728),
        -5: F(9673, 144),
        -4: F(319, 12),
        -3: F(43, 4),
        -2: F(9, 2),
        -1: F(2),
        0: F(1),
        1: F(2, 3),
        2: F(4, 3),
    }
    for k in range(-5, 2):
        assert S[k] ** 2 <= S[k - 1] * S[k + 1]
    rho = [S[k + 1] / S[k] for k in range(-6, 2)]
    assert all(rho[i] < rho[i + 1] for i in range(len(rho) - 1))
    assert S[-3] / 2 == F(43, 8)
    print("PASS reported hydrogen rungs: adjacent log-convexity, strict rho_k, Q=43/8")
    print("  reported-rung rho_k:", ", ".join(str(x) for x in rho))


def check_defects_and_staircase():
    examples = [
        ([F(1), F(1)], [F(1), F(2)]),
        ([F(1, 3), F(0), F(2)], [F(3, 2), F(7), F(5, 4)]),
        ([F(2), F(3), F(1, 7)], [F(5), F(5), F(5)]),
        ([F(0), F(0)], [F(1), F(2)]),
    ]
    for weights, gaps in examples:
        for p, r in product(range(-4, 5), range(0, 4)):
            lhs = pair_sum(weights, gaps, p - r) * pair_sum(weights, gaps, p + r) - pair_sum(weights, gaps, p) ** 2
            rhs = F(1, 2) * sum(
                wi * wj * ipow(di, p - r) * ipow(dj, p - r) * (ipow(di, r) - ipow(dj, r)) ** 2
                for wi, di in zip(weights, gaps)
                for wj, dj in zip(weights, gaps)
            )
            assert lhs == rhs >= 0
            slhs = oscillator_s(weights, gaps, p - r) * oscillator_s(weights, gaps, p + r) - oscillator_s(weights, gaps, p) ** 2
            srhs = F(1, 2) * sum(
                (2 * di * wi) * (2 * dj * wj) * ipow(di, p - r) * ipow(dj, p - r)
                * (ipow(di, r) - ipow(dj, r)) ** 2
                for wi, di in zip(weights, gaps)
                for wj, dj in zip(weights, gaps)
            )
            assert slhs == srhs >= 0
        if any(w > 0 for w in weights):
            rho = [oscillator_s(weights, gaps, k + 1) / oscillator_s(weights, gaps, k) for k in range(-5, 6)]
            active = [g for w, g in zip(weights, gaps) if w > 0]
            assert all(min(active) <= x <= max(active) for x in rho)
            if len(set(active)) > 1:
                assert all(rho[i] < rho[i + 1] for i in range(len(rho) - 1))
            else:
                assert all(x == active[0] for x in rho)
    # Exact two-gap adjacent defect at p=0, r=1: 9/2 - 4 = 1/2.
    assert pair_sum([F(1)] * 2, [F(1), F(2)], -1) * pair_sum([F(1)] * 2, [F(1), F(2)], 1) - F(4) == F(1, 2)
    print("PASS pairSum/S defect identities, zero-weight cases, ratio bounds/monotonicity")


def check_gap_cutoff():
    # Independently integrate dmu=x dx on [delta,1], rather than merely
    # evaluating algebra copied from the displayed result.
    x, delta = sp.symbols("x delta", positive=True)
    for k in [-5, -4, -3, -2, -1, 0, 2]:
        computed = sp.integrate(2 * x ** (k + 2), (x, delta, 1))
        expected = -2 * sp.log(delta) if k == -3 else 2 * (1 - delta ** (k + 3)) / (k + 3)
        assert sp.simplify(computed - expected) == 0
    assert sp.simplify(-2 * sp.log(sp.Rational(1, 1000)) - 6 * sp.log(10)) == 0
    assert sp.integrate(2, (x, delta, 1)) == 2 * (1 - delta)
    print("PASS independently integrated cutoff formulas: S_delta(-2)->2; S_delta(-3)=-2 log(delta)->+infinity")


def Q(P, V, W):
    return sp.simplify(sp.trace(P * V * W))


def metric(V, W):
    return sp.simplify(sp.re(sp.trace(V * W) / 2))


def curvature(P, V, W):
    return sp.simplify(sp.I * sp.trace(P * (V * W - W * V)))


def check_response_tangent_sign():
    # Exact two-level sign control for H(lambda) = H0 + lambda D and the
    # opposite parameter branch.  The rationalized y is regular at lambda=0.
    lam = sp.symbols("lambda", real=True)
    delta = sp.symbols("Delta", positive=True)
    sx = sp.Matrix([[0, 1], [1, 0]])
    H = sp.diag(0, delta) + lam * sx
    y = -2 * lam / (delta + sp.sqrt(delta**2 + 4 * lam**2))
    v = sp.Matrix([1, y])
    eigenvalue = lam * y
    residual = sp.simplify(H * v - eigenvalue * v)
    assert residual == sp.zeros(2, 1)
    assert sp.simplify(y.subs(lam, 0)) == 0
    P_lambda = sp.simplify(v * v.T / (1 + y**2))
    V_plus = sp.simplify(P_lambda.diff(lam).subs(lam, 0))
    V_minus = sp.simplify(P_lambda.subs(lam, -lam).diff(lam).subs(lam, 0))
    assert V_plus == -sx / delta
    assert V_minus == sx / delta
    P0 = sp.diag(1, 0)
    assert Q(P0, V_plus, V_plus) == Q(P0, V_minus, V_minus) == 1 / delta**2
    assert metric(V_plus, V_plus) == metric(V_minus, V_minus) == 1 / delta**2
    # A common global reversal also preserves mixed Q, g, and Omega.
    assert Q(P0, -V_plus, -V_plus) == Q(P0, V_plus, V_plus)
    print("PASS response sign: H0+lambda D gives -sigma_x/Delta; H0-lambda D gives +sigma_x/Delta")


def check_curvature_blindness():
    i = sp.I
    P = sp.diag(1, 0, 0)
    Vx = sp.Matrix([[0, 1, 1], [1, 0, 0], [1, 0, 0]])
    VyA = sp.Matrix([[0, -i, -i], [i, 0, 0], [i, 0, 0]])
    VyB = sp.Matrix([[0, -i, i], [i, 0, 0], [-i, 0, 0]])
    for Vy in (VyA, VyB):
        assert Vx == Vx.H and Vy == Vy.H
        assert metric(Vx, Vx) == 2 and metric(Vy, Vy) == 2 and metric(Vx, Vy) == 0
    assert Q(P, Vx, VyA) == 2 * i
    assert Q(P, Vx, VyB) == 0
    assert curvature(P, Vx, VyA) == -4
    assert curvature(P, Vx, VyB) == 0
    assert 2 * sp.sqrt(metric(Vx, Vx) * metric(VyA, VyA) - metric(Vx, VyA) ** 2) == 4

    c, s, k = sp.symbols("c s k", real=True)
    amplitudes = {
        "A": [c + i * s, c + i * s],
        "B": [c + i * s, c - i * s],
    }
    total_weight = {name: sp.simplify(sum(sp.expand_complex(sp.Abs(z) ** 2) for z in zs))
                    for name, zs in amplitudes.items()}
    assert total_weight["A"] == 2 * (c**2 + s**2)
    assert total_weight["B"] == total_weight["A"]
    # At the common unit gap, f_e Delta^k = 2 * total_weight = 4(c^2+s^2).
    assert sp.simplify(2 * total_weight["A"] - 4 * (c**2 + s**2)) == 0
    assert sp.simplify(2 * total_weight["B"] - 4 * (c**2 + s**2)) == 0
    print("PASS scalar-ladder blindness: same g and S_e(k), but Omega_A=-4, Omega_B=0")
    print("  active weights for arbitrary real c,s:", total_weight)


def main():
    check_index_shift()
    check_hydrogen_reported_rungs()
    check_defects_and_staircase()
    check_gap_cutoff()
    check_response_tangent_sign()
    check_curvature_blindness()
    print("ALL EXACT CONTROLS PASSED")


if __name__ == "__main__":
    main()
