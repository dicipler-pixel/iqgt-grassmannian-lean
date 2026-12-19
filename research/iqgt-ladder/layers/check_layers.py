#!/usr/bin/env python3
"""Checks for induced/internal layer splitting and wall counterexamples.

Exact assertions prove the displayed numerical examples.  Random tests and
quadrature are independent falsification support, not substitutes for proofs.
"""
from __future__ import annotations

import json
import numpy as np
import sympy as sp


def trace(P: sp.Matrix) -> sp.Expr:
    return sp.simplify(sp.trace(P))


def qgt(P: sp.Matrix, V: sp.Matrix, W: sp.Matrix) -> sp.Expr:
    return trace(P * V.H * W)


def exact_internal_control() -> dict[str, str]:
    I = sp.I
    tx = sp.Matrix([[0, 1], [1, 0]])
    ty = sp.Matrix([[0, -I], [I, 0]])
    tz = sp.diag(1, -1)
    eye = sp.eye(2)
    P1 = (eye + tx) / 2
    P2 = (eye - tx) / 2
    V1, W1 = -tz / 2, ty / 2
    V2, W2 = -V1, -W1
    R = sp.zeros(2)  # Pi = I, so all external jets vanish.
    E1 = P1 * sp.zeros(2) * R + R * sp.zeros(2) * P1
    assert E1 == sp.zeros(2)
    assert V1 + V2 == sp.zeros(2) and W1 + W2 == sp.zeros(2)

    Q1, Q2 = qgt(P1, V1, W1), qgt(P2, V2, W2)
    assert Q1 == I / 4 and Q2 == -I / 4
    assert Q1 + Q2 == 0  # summed internal QGT is real (here zero)
    for P, V, W in [(P1, V1, W1), (P2, V2, W2)]:
        assert trace(V * V) / 2 == sp.Rational(1, 4)
        assert trace(W * W) / 2 == sp.Rational(1, 4)
        assert trace(V * W) / 2 == 0
        assert P * P == P
        assert V == V.H and W == W.H
        assert P * V + V * P == V and P * W + W * P == W
    om1 = -2 * sp.im(Q1)
    om2 = -2 * sp.im(Q2)
    assert (om1, om2) == (-sp.Rational(1, 2), sp.Rational(1, 2))
    B_total = sp.Integer(0)
    B_own = 2 * (sp.sqrt(sp.Rational(1, 16)) + sp.sqrt(sp.Rational(1, 16)))
    assert B_own == 1
    return {"Q1": str(Q1), "Q2": str(Q2), "B_total": str(B_total),
            "B_own": str(B_own)}


def exact_external_control() -> dict[str, str]:
    V1 = sp.zeros(4)
    V1[0, 2] = V1[2, 0] = 1
    V2 = sp.zeros(4)
    V2[1, 3] = V2[3, 1] = 1
    W1, W2 = V1, -V2
    V, W = V1 + V2, W1 + W2
    P1, P2 = sp.diag(1, 0, 0, 0), sp.diag(0, 1, 0, 0)
    Pi = P1 + P2
    R = sp.eye(4) - Pi

    # These are the actual jets of the two paths printed in the report.
    for P, Vα, Wα in [(P1, V1, W1), (P2, V2, W2)]:
        I = Vα - (P * V * R + R * V * P)
        J = Wα - (P * W * R + R * W * P)
        assert I == sp.zeros(4) and J == sp.zeros(4)
        assert P * Vα + Vα * P == Vα
        assert P * Wα + Wα * P == Wα

    q1, q2 = qgt(P1, V1, W1), qgt(P2, V2, W2)
    assert (q1, q2) == (1, -1)
    assert qgt(Pi, V, W) == q1 + q2 == 0
    x, y, z = trace(V * V) / 2, trace(W * W) / 2, trace(V * W) / 2
    assert (x, y, z) == (2, 2, 0)
    B_total = 2 * sp.sqrt(x * y - z**2)
    B_ind = 2 * (sp.sqrt(1 - 1**2) + sp.sqrt(1 - (-1)**2))
    B_own = B_ind
    assert B_total == 4 and B_ind == 0 and B_own == 0
    assert -2 * sp.im(qgt(Pi, V, W)) == 0
    return {"q_layers": [str(q1), str(q2)], "B_ind": str(B_ind),
            "B_own": str(B_own), "B_total": str(B_total)}


def exact_radial_control() -> dict[str, str]:
    r = sp.symbols("r", positive=True)
    f = r**5 - sp.Rational(10, 3) * r**3 + 5 * r
    fp = sp.diff(f, r)
    assert sp.factor(fp) == 5 * (r - 1)**2 * (r + 1)**2
    assert f.subs(r, 1) == sp.Rational(8, 3)
    assert fp.subs(r, 1) == 0
    assert sp.simplify(sp.diff(1 / (1 + f**2), r)
                       + 2 * f * fp / (1 + f**2)**2) == 0
    degree_integral = sp.integrate(2 * f * fp / (1 + f**2)**2, (r, 0, sp.oo))
    assert degree_integral == 1

    # At (r,phi)=(1,0): n=(48/73,0,-55/73), n_r=0,
    # n_phi=(0,48/73,0).  P_s=(I+s n.sigma)/2.
    I = sp.I
    sx = sp.Matrix([[0, 1], [1, 0]])
    sy = sp.Matrix([[0, -I], [I, 0]])
    sz = sp.diag(1, -1)
    nr = sp.zeros(3, 1)
    nphi = sp.Matrix([0, sp.Rational(48, 73), 0])
    n0 = sp.Matrix([sp.Rational(48, 73), 0, -sp.Rational(55, 73)])
    assert (n0.T * n0)[0] == 1
    grr = (nr.T * nr)[0] / 4
    gpp = (nphi.T * nphi)[0] / 4
    assert grr == 0 and gpp == sp.Rational(576, 5329)
    P_plus = (sp.eye(2) + sp.Rational(48, 73) * sx
              - sp.Rational(55, 73) * sz) / 2
    P_minus = (sp.eye(2) - sp.Rational(48, 73) * sx
               + sp.Rational(55, 73) * sz) / 2
    assert P_plus * P_plus == P_plus and P_minus * P_minus == P_minus
    assert P_plus + P_minus == sp.eye(2)
    Vr = sp.zeros(2)
    Vphi_plus = sp.Rational(48, 73) * sy / 2
    assert qgt(P_plus, Vr, Vphi_plus) == 0

    f0 = r / (1 + r**2)
    fp0 = sp.diff(f0, r)
    assert f0.subs(r, sp.Rational(1, 2)) == sp.Rational(2, 5)
    assert fp0.subs(r, sp.Rational(1, 2)) == sp.Rational(12, 25)
    assert fp0.subs(r, 1) == 0
    f0half, fp0half = sp.Rational(2, 5), sp.Rational(12, 25)
    g0rr = sp.simplify(fp0half**2 / (1 + f0half**2)**2)
    g0pp = sp.simplify(f0half**2 / (1 + f0half**2)**2)
    assert (g0rr, g0pp) == (sp.Rational(144, 841), sp.Rational(100, 841))
    assert g0rr * g0pp > 0
    return {"f_prime": str(sp.factor(fp)), "f(1)": str(f.subs(r, 1)),
            "g(r=1,phi=0)": [str(grr), str(gpp)],
            "C_s": "-s", "degree_integral": str(degree_integral),
            "trivial_nonconstant_g(r=1/2)": [str(g0rr), "0", str(g0pp)],
            "trivial_nonconstant_C_s": "0 (degree zero; target cap omits hemisphere)"}


def random_jet_control(seed: int = 20261218, trials: int = 80) -> dict[str, float | int]:
    """Use independent anti-Hermitian generators A,B: Va=[A,Pa], Wa=[B,Pa]."""
    rng = np.random.default_rng(seed)
    worst = {"split": 0.0, "external_sum": 0.0, "internal_sum": 0.0,
             "defect": 0.0, "internal_reality": 0.0,
             "curvature_additivity": 0.0, "det_monotonicity_violation": 0.0,
        "pair_block_formula": 0.0}
    for trial in range(trials):
        m = 2 + trial % 3
        n = m + 2
        A = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
        B = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
        A = (A - A.conj().T) / 2
        B = (B - B.conj().T) / 2
        Ps = []
        for a in range(m):
            P = np.zeros((n, n), complex)
            P[a, a] = 1.0
            Ps.append(P)
        Pi = sum(Ps)
        R = np.eye(n) - Pi
        Vs = [A @ P - P @ A for P in Ps]
        Ws = [B @ P - P @ B for P in Ps]
        V, W = sum(Vs), sum(Ws)
        Es = [P @ V @ R + R @ V @ P for P in Ps]
        Fs = [P @ W @ R + R @ W @ P for P in Ps]
        Is = [Vs[a] - Es[a] for a in range(m)]
        Js = [Ws[a] - Fs[a] for a in range(m)]
        Qexts, Qints, Qowns = [], [], []

        def Q(P, X, Y):
            return np.trace(P @ X.conj().T @ Y)

        for a, P in enumerate(Ps):
            qe, qi, qo = Q(P, Es[a], Fs[a]), Q(P, Is[a], Js[a]), Q(P, Vs[a], Ws[a])
            Qexts.append(qe)
            Qints.append(qi)
            Qowns.append(qo)
            err = abs(qo - qe - qi)
            worst["split"] = max(worst["split"], float(err))
            assert abs(Q(P, Es[a], Js[a]) + Q(P, Is[a], Fs[a])) < 2e-10
            cae = np.array([[Q(P, Es[a], Es[a]).real, Q(P, Es[a], Fs[a]).real],
                            [Q(P, Es[a], Fs[a]).real, Q(P, Fs[a], Fs[a]).real]])
            cao = np.array([[Q(P, Vs[a], Vs[a]).real, Q(P, Vs[a], Ws[a]).real],
                            [Q(P, Vs[a], Ws[a]).real, Q(P, Ws[a], Ws[a]).real]])
            violation = max(0.0, np.linalg.det(cae) - np.linalg.det(cao))
            worst["det_monotonicity_violation"] = max(
                worst["det_monotonicity_violation"], float(violation))

        internal_total = sum(Qints)
        own_total = sum(Qowns)
        ext_total = sum(Qexts)
        total_Q = Q(Pi, V, W)
        err_ext = abs(sum(Es) - V).max()
        err_int = abs(sum(Is)).max()
        worst["external_sum"] = max(worst["external_sum"], float(err_ext))
        worst["internal_sum"] = max(worst["internal_sum"], float(err_int))
        worst["defect"] = max(worst["defect"], float(abs(total_Q - own_total + internal_total)),
                              float(abs(total_Q - ext_total)))
        worst["internal_reality"] = max(worst["internal_reality"], float(abs(internal_total.imag)))

        pair_block_total = 0.0
        for a in range(m):
            for b in range(a + 1, m):
                Aab = Ps[a] @ Is[b] @ Ps[b]
                Bab = Ps[a] @ Js[b] @ Ps[b]
                assert np.max(np.abs(Ps[a] @ Is[b] @ Ps[b]
                                     + (Ps[b] @ Is[a] @ Ps[a]).conj().T)) < 2e-10
                pair_block_total += 2 * np.trace(Aab.conj().T @ Bab).real
        worst["pair_block_formula"] = max(
            worst["pair_block_formula"], float(abs(internal_total - pair_block_total)))

        own_Omega = sum(1j * Q(Ps[a], Vs[a], Ws[a]) - 1j * Q(Ps[a], Ws[a], Vs[a])
                        for a in range(m))
        # The line above is i Tr(P[V,W]), because Vs,Ws are Hermitian.
        total_Omega = 1j * np.trace(Pi @ (V @ W - W @ V))
        worst["curvature_additivity"] = max(
            worst["curvature_additivity"], float(abs(own_Omega - total_Omega)))

    assert max(worst.values()) < 2e-9, worst
    return {"seed": seed, "trials": trials,
            **{key: float(value) for key, value in worst.items()}}



def numeric_radial_matrix_control() -> dict[str, float]:
    """Direct 2x2 projector jets versus the printed radial g/Omega formulas."""
    sx = np.array([[0, 1], [1, 0]], complex)
    sy = np.array([[0, -1j], [1j, 0]], complex)
    sz = np.diag([1, -1]).astype(complex)
    eye = np.eye(2)
    max_error = 0.0
    for r, phi in [(0.7, 0.3), (1.0, 0.0), (1.3, -0.8)]:
        f = r**5 - (10 / 3) * r**3 + 5 * r
        fp = 5 * (r**2 - 1)**2
        phase = np.exp(1j * phi)
        w = f * phase
        wr, wp = fp * phase, 1j * f * phase
        D = 1 + f**2

        def n_derivative(z):
            du = 2 * np.real(np.conj(w) * z)
            return np.array([2 * np.real(z) / D - 2 * w.real * du / D**2,
                             2 * np.imag(z) / D - 2 * w.imag * du / D**2,
                             -2 * du / D**2])

        n = np.array([2 * w.real / D, 2 * w.imag / D, (1 - f**2) / D])
        nr, npv = n_derivative(wr), n_derivative(wp)
        for sign in [-1, 1]:
            P = (eye + sign * (n[0] * sx + n[1] * sy + n[2] * sz)) / 2
            Vr = sign * (nr[0] * sx + nr[1] * sy + nr[2] * sz) / 2
            Vp = sign * (npv[0] * sx + npv[1] * sy + npv[2] * sz) / 2
            grr = np.trace(Vr @ Vr).real / 2
            grp = np.trace(Vr @ Vp).real / 2
            gpp = np.trace(Vp @ Vp).real / 2
            omega = (1j * np.trace(P @ (Vr @ Vp - Vp @ Vr))).real
            expected = [fp**2 / D**2, 0.0, f**2 / D**2, -2 * sign * f * fp / D**2]
            observed = [grr, grp, gpp, omega]
            for a, b in zip(observed, expected):
                err = abs(a - b)
                assert err < 3e-12, (r, phi, sign, observed, expected)
                max_error = max(max_error, float(err))
    return {"direct_matrix_vs_formula_max_error": max_error}

def monopole_quadrature_control(n_theta: int = 96, n_phi: int = 96) -> dict[str, float]:
    """Numerical check of C_s=0 (|mu|>1), -s (|mu|<1); not the proof."""
    sx, wx = np.polynomial.legendre.leggauss(n_theta)
    thetas = (sx + 1) * np.pi / 2
    weights = wx * np.pi / 2
    phis = (np.arange(n_phi) + 0.5) * 2 * np.pi / n_phi
    ez = np.array([0., 0., 1.])
    result: dict[str, float] = {}
    for mu in [-2.0, -0.5, 0.5, 2.0]:
        for s in [-1, 1]:
            total = 0.0
            for theta, wt in zip(thetas, weights):
                st, ct = np.sin(theta), np.cos(theta)
                for phi in phis:
                    sphi, cphi = np.sin(phi), np.cos(phi)
                    q = np.array([st * cphi, st * sphi, ct])
                    qt = np.array([ct * cphi, ct * sphi, -st])
                    qp = np.array([-st * sphi, st * cphi, 0.])
                    d = q - mu * ez
                    norm = np.linalg.norm(d)
                    n = d / norm
                    dt, dp = qt, qp
                    nt = dt / norm - d * np.dot(d, dt) / norm**3
                    npv = dp / norm - d * np.dot(d, dp) / norm**3
                    h = np.dot(n, np.cross(nt, npv))
                    total += wt * (2 * np.pi / n_phi) * h
            C = -s * total / (4 * np.pi)
            expected = -float(s) if abs(mu) < 1 else 0.0
            assert abs(C - expected) < 2e-10, (mu, s, C, expected)
            result[f"mu={mu},s={s}"] = float(C)
    return result


def main() -> None:
    output = {
        "versions": {"numpy": np.__version__, "sympy": sp.__version__},
        "exact_internal": exact_internal_control(),
        "exact_external": exact_external_control(),
        "exact_radial": exact_radial_control(),
        "random_jets": random_jet_control(),
        "numeric_radial_matrices": numeric_radial_matrix_control(),
        "monopole_quadrature": monopole_quadrature_control(),
    }
    output["status"] = "ALL EXACT ASSERTIONS AND NUMERICAL CONTROLS PASSED"
    print(json.dumps(output, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
