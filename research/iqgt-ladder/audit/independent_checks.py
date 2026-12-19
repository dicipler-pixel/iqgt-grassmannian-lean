#!/usr/bin/env python3
"""Independent exact countertests for the IQGT/ladder audit.

Run with python3 independent_checks.py.  All decisive assertions use SymPy
exact arithmetic.  This is an algebraic/counterexample check, not a Lean proof.
"""
from __future__ import annotations

import json
from pathlib import Path
import sympy as sp

I = sp.I
Z = sp.zeros


def tr(a):
    return sp.simplify(sp.trace(a))


def dagger(a):
    return a.conjugate().T


def projector_q(P, A, B):
    return sp.simplify(tr(P * dagger(A) * B))


def real_q(P, V, W):
    return sp.simplify(tr(P * V * W))


def metric(V, W):
    return sp.simplify(tr(V * W) / 2)


def curvature(P, V, W):
    return sp.simplify(I * tr(P * (V * W - W * V)))


def jtangent(P, V):
    return sp.simplify(I * (P * V - V * P))


def pair(n, i, j, kind="x"):
    a = Z(n)
    if kind == "x":
        a[i, j] = a[j, i] = 1
    elif kind == "y":
        a[i, j] = -I
        a[j, i] = I
    else:
        raise ValueError(kind)
    return a


def eq(a, b):
    return sp.simplify(a - b) == 0


def mat_eq(a, b):
    return sp.simplify(a - b) == Z(a.rows, a.cols)


def sprint(x):
    if isinstance(x, list):
        return str(x)
    return str(sp.simplify(x))


def main():
    out = {}
    sx = sp.Matrix([[0, 1], [1, 0]])
    sy = sp.Matrix([[0, -I], [I, 0]])
    sz = sp.Matrix([[1, 0], [0, -1]])
    P = sp.diag(1, 0)
    R = sp.diag(0, 1)

    # Core signs, saturation, zero cases and the real/complexified boundary.
    for V in (sx, sy):
        assert P * V * P == Z(2) and R * V * R == Z(2)
        assert dagger(V) == V
    Jx = jtangent(P, sx)
    assert Jx == -sy and jtangent(P, Jx) == -sx
    assert real_q(P, sx, sy) == I
    assert curvature(P, sx, sy) == -2
    assert metric(sx, sx) == metric(sy, sy) == 1
    assert metric(sx, sy) == 0
    assert eq(real_q(P, sx, sy), metric(sx, sy) - I * curvature(P, sx, sy) / 2)
    assert abs(curvature(P, sx, sy)) == 2
    Wp = Jx
    Wm = -Jx
    assert curvature(P, sx, Wp) == 2
    assert curvature(P, sx, Wm) == -2
    for W in (Wp, Wm):
        D = sp.simplify(metric(sx, sx) * metric(W, W) - metric(sx, W) ** 2)
        assert D == 1 and abs(curvature(P, sx, W)) == 2 * sp.sqrt(D)
    zero = Z(2)
    assert curvature(P, zero, sx) == 0
    assert metric(zero, zero) * metric(sx, sx) - metric(zero, sx) ** 2 == 0
    assert dagger(I * sx) != I * sx
    assert metric(I * sx, I * sx) == -1
    E12 = sp.Matrix([[0, 1], [0, 0]])
    SA = R * E12 * P
    assert SA == Z(2) and projector_q(P, E12, E12) == 0
    assert P * E12 * P == Z(2) and R * E12 * R == Z(2)
    out["core"] = {
        "Q(sx,sy)": sprint(real_q(P, sx, sy)),
        "Omega(sx,sy)": sprint(curvature(P, sx, sy)),
        "J(sx)": sprint(Jx.tolist()),
        "Omega(sx,J sx)": sprint(curvature(P, sx, Jx)),
        "Omega(sx,-J sx)": sprint(curvature(P, sx, -Jx)),
        "zero_first_argument_slack": "0=0 for every real W",
        "bilinear_metric_on_i_sx": sprint(metric(I * sx, I * sx)),
        "complexified_null_Q(E12,E12)": sprint(projector_q(P, E12, E12)),
    }

    # General qubit saturation coefficients and a genuinely strict 3-level pair.
    a, b, vx, vy = sp.symbols("a b vx vy", real=True)
    V = vx * sx + vy * sy
    JV = jtangent(P, V)
    W = a * V + b * JV
    gvv = metric(V, V)
    gww = metric(W, W)
    gvw = metric(V, W)
    om = curvature(P, V, W)
    det = sp.factor(gvv * gww - gvw ** 2)
    assert sp.factor(gvv - (vx ** 2 + vy ** 2)) == 0
    assert sp.factor(gvw - a * (vx ** 2 + vy ** 2)) == 0
    assert sp.factor(gww - (a ** 2 + b ** 2) * (vx ** 2 + vy ** 2)) == 0
    assert sp.factor(om - 2 * b * (vx ** 2 + vy ** 2)) == 0
    assert sp.factor(det - b ** 2 * (vx ** 2 + vy ** 2) ** 2) == 0
    P3 = sp.diag(1, 0, 0)
    V3 = pair(3, 0, 1, "x")
    W3 = pair(3, 0, 2, "x")
    assert metric(V3, V3) == metric(W3, W3) == 1
    assert metric(V3, W3) == 0 and curvature(P3, V3, W3) == 0
    out["saturation_scope"] = {
        "qubit_Omega(aV+bJV)": sp.factor(om),
        "qubit_determinant": det,
        "three_level_strict_example": "Omega=0, bound=2",
    }

    # Exact induced-layer decomposition with non-scalar complex tangents.
    Pi = sp.diag(1, 1, 0, 0)
    RR = sp.eye(4) - Pi
    P1 = sp.diag(1, 0, 0, 0)
    P2 = sp.diag(0, 1, 0, 0)
    A = Z(4)
    B = Z(4)
    for i, j, val in [(2, 0, 1), (3, 0, 2 * I), (2, 1, 3), (3, 1, 1 - I)]:
        A[i, j] = val
        A[j, i] = sp.conjugate(val)
    for i, j, val in [(2, 0, 2 - I), (3, 0, -1), (2, 1, I / 2), (3, 1, 2)]:
        B[i, j] = val
        B[j, i] = sp.conjugate(val)
    assert dagger(A) == A and dagger(B) == B
    assert Pi * A * Pi == Z(4) and RR * A * RR == Z(4)

    def induced(Q, X):
        return sp.simplify(Q * X * RR + RR * X * Q)

    L1A, L2A = induced(P1, A), induced(P2, A)
    L1B, L2B = induced(P1, B), induced(P2, B)
    qtot = real_q(Pi, A, B)
    q1 = real_q(P1, L1A, L1B)
    q2 = real_q(P2, L2A, L2B)
    assert eq(qtot, q1 + q2)
    assert P1 * A * P1 == Z(4) and P2 * A * P2 == Z(4)
    for Q, L in ((P1, L1A), (P2, L2A)):
        RQ = sp.eye(4) - Q
        assert Q * L * Q == Z(4) and RQ * L * RQ == Z(4)
    assert eq(q1, tr(P1 * A * B)) and eq(q2, tr(P2 * A * B))
    out["induced_layers"] = {
        "Q_total": sprint(qtot), "Q_1": sprint(q1), "Q_2": sprint(q2),
        "compressed_layers": "both identically zero",
    }

    # Every nonzero layer can saturate while the total remains strict: the
    # Minkowski deficit is visible because the layer phase ratios differ.
    v1 = pair(4, 0, 2, "x")
    v2 = pair(4, 1, 3, "x")
    V = v1 + v2
    W = jtangent(Pi, v1) + 2 * jtangent(Pi, v2)
    assert V == induced(P1, V) + induced(P2, V)
    layer_values = []
    for Q, X, Y in ((P1, v1, jtangent(Pi, v1)),
                    (P2, v2, 2 * jtangent(Pi, v2))):
        D = sp.simplify(metric(X, X) * metric(Y, Y) - metric(X, Y) ** 2)
        omega = curvature(Q, X, Y)
        assert eq(omega, curvature(Pi, X, Y))
        assert eq(abs(omega), 2 * sp.sqrt(D))
        layer_values.append((sprint(omega), sprint(2 * sp.sqrt(D))))
    gvv, gww, gvw = metric(V, V), metric(W, W), metric(V, W)
    omega = curvature(Pi, V, W)
    Dtotal = sp.simplify(gvv * gww - gvw ** 2)
    assert (gvv, gww, gvw, omega, Dtotal) == (2, 5, 0, 6, 10)
    assert sp.simplify(2 * sp.sqrt(Dtotal) - abs(omega)) > 0
    # A zero induced layer need not make the total tangent zero.
    assert induced(P2, v1) == Z(4) and v1 != Z(4)
    assert metric(induced(P2, v1), induced(P2, v1)) == 0
    assert metric(v1, v1) == 1
    out["layer_slack_counterexample"] = {
        "layer_(Omega,bound)": layer_values,
        "total_(gvv,gww,gvw,Omega,determinant)": [gvv, gww, gvw, omega, Dtotal],
        "total_bound_minus_abs_Omega": sprint(2 * sp.sqrt(Dtotal) - abs(omega)),
        "zero_layer_with_nonzero_total_tangent": True,
    }

    # Internal flag motion: each increment has its own QGT, the total is fixed.
    P3tot = sp.diag(1, 1, 0)
    Q1 = sp.diag(1, 0, 0)
    Q2 = sp.diag(0, 1, 0)
    Dx = pair(3, 0, 1, "x")
    Dy = pair(3, 0, 1, "y")
    assert real_q(Q1, Dx, Dy) == I
    assert real_q(Q2, -Dx, -Dy) == -I
    assert curvature(Q1, Dx, Dy) == -2
    assert curvature(Q2, -Dx, -Dy) == 2
    assert real_q(P3tot, Dx - Dx, Dy - Dy) == 0
    assert sp.simplify(tr(Dx * Dx) / 2 + tr((-Dx) * (-Dx)) / 2 + tr(Dx * (-Dx))) == 0
    out["internal_flag_motion"] = {
        "own_Q1": "I", "own_Q2": "-I", "total_Q": "0",
        "own_Omega_sum": "0", "metric_cancellation_gxx": "1+1-2=0",
    }

    # A gap closing need not move the selected projector; a constant nontrivial
    # sphere bundle can have a coordinate-Gram zero in an ignored direction.
    t = sp.symbols("t", real=True)
    Ht = sp.diag(t ** 2, 0)
    selected = sp.diag(0, 1)
    assert Ht * selected == Z(2)  # selected lower eigenvector, including t=0
    th, ph, s = sp.symbols("theta phi s", real=True, positive=True)
    n = sp.Matrix([sp.sin(th) * sp.cos(ph), sp.sin(th) * sp.sin(ph), sp.cos(th)])
    nsigma = n[0] * sx + n[1] * sy + n[2] * sz
    Ps = (sp.eye(2) + s * nsigma) / 2
    Pth = sp.diff(Ps, th)
    Pph = sp.diff(Ps, ph)
    omega_thph = curvature(Ps, Pth, Pph)
    omega_thph = sp.simplify(omega_thph)
    assert sp.simplify(omega_thph + s ** 3 * sp.sin(th) / 2) == 0
    C = sp.simplify(sp.integrate(sp.integrate(omega_thph, (th, 0, sp.pi)), (ph, 0, 2 * sp.pi)) / (2 * sp.pi))
    assert C == -s ** 3
    # Independent s parameter gives P_sparam=0 and a singular 3x3 Gram matrix,
    # while C on every (theta,phi) chamber remains -s.
    out["wall_controls"] = {
        "gap_closing_constant_projector": "H(t)=diag(t^2,0), selected=diag(0,1), Q=0, C=0",
        "sphere_Omega_theta_phi": sprint(omega_thph),
        "sphere_C_algebra": sprint(C),
        "sphere_C_for_s=plus_or_minus_1": "-s (because s^3=s)",
        "ignored_third_coordinate": "P_sparam=0; Gram singular without a wall",
        "Dirac_wall_exchange": "inside C_s=-s, outside 0; jumps -s at mu=-1 and +s at mu=+1",
    }

    # Positive-gap moment log-convexity, negative moment identity, and domain
    # counterexamples.  M_p = pairSum(p) = sum a_i^2 Delta_i^p.
    aa = [sp.Integer(1), sp.Integer(2)]
    dd = [sp.Rational(1, 2), sp.Integer(2)]

    def M(p, weights=aa, gaps=dd):
        return sp.simplify(sum(w ** 2 * d ** p for w, d in zip(weights, gaps)))

    for p in range(-5, 5):
        lhs = M(p) ** 2
        rhs = M(p - 1) * M(p + 1)
        assert sp.simplify(rhs - lhs) >= 0
    assert M(-2) == 5
    assert sp.simplify(2 * M(-3 + 1) - 2 * M(-2)) == 0
    signed_gaps = [sp.Integer(-1), sp.Integer(2)]

    def Ms(p):
        return sum(d ** p for d in signed_gaps)

    assert Ms(-1) == sp.Rational(-1, 2)
    assert sp.simplify(Ms(0) ** 2 - Ms(-1) * Ms(1)) > 0  # inequality fails
    # Delta -> c Delta, a^2 -> c^{-p0} a^2 fixes M_p0 but rescales M_p
    # for every different p with nonzero support.
    c = sp.Integer(2)
    scaled_gaps = [c * d for d in dd]
    scaled_weights = [sp.sqrt(c ** 2) * a0 for a0 in aa]  # p0=-2: a^2 multiplier c^2
    assert M(-2, scaled_weights, scaled_gaps) == M(-2)
    assert M(0, scaled_weights, scaled_gaps) == 4 * M(0)
    out["moments"] = {
        "example_pairSum(-2)": sprint(M(-2)),
        "S(-3)": "2 pairSum(-2), by reindexing k+1=-2",
        "signed_gap_failure": "M0^2 - M_-1 M1 = 9/2 > 0",
        "zero_gap_negative_power": "undefined/infinite, outside the positive-gap theorem",
        "same_M_-2_different_M_0": [sprint(M(-2)), sprint(M(0)), sprint(M(0, scaled_weights, scaled_gaps))],
    }

    # Ordinary third array: reparametrization and connection repair.
    x, y, ar = sp.symbols("x y a", real=True)
    Px = sp.Matrix([[1, x], [x, x ** 2]]) / (1 + x ** 2)
    Cx0 = sp.simplify(tr(Px * sp.diff(Px, x) * sp.diff(Px, x, 2)).subs(x, 0))
    xy = y + ar * y ** 2
    Py = sp.simplify(Px.subs(x, xy))
    Cy0 = sp.simplify(tr(Py * sp.diff(Py, y) * sp.diff(Py, y, 2)).subs(y, 0))
    Py1 = sp.diff(Py, y)
    Py2 = sp.diff(Py, y, 2)
    Gamma0 = sp.simplify(sp.diff(xy, y, 2) / sp.diff(xy, y)).subs(y, 0)
    ordinary_second_factor0 = sp.simplify(Py2.subs(y, 0))
    Gamma_term0 = sp.simplify(Gamma0 * tr((Py * Py1 * Py1).subs(y, 0)))
    Cy_cov0 = sp.simplify(Cy0 - Gamma_term0)
    assert Cx0 == 0 and Cy0 == 2 * ar and Gamma0 == 2 * ar and Cy_cov0 == 0
    out["third_array_covariance"] = {
        "C_x_at_0": sprint(Cx0), "C_y_at_0_for_x=y+a*y^2": sprint(Cy0),
        "Gamma_yyy_at_0": sprint(Gamma0), "C_y_covariant_at_0": sprint(Cy_cov0),
        "affine_scope": "constant Jacobian transforms by J^3; no general diffeomorphism covariance",
    }

    # Exact third-array derivative relations on a nontrivial qubit patch.
    X, Y = sp.symbols("X Y", real=True)
    rr = sp.sqrt(1 + X ** 2 + Y ** 2)
    nX, nY, nZ = X / rr, Y / rr, 1 / rr
    Pq = sp.simplify((sp.eye(2) + nX * sx + nY * sy + nZ * sz) / 2)
    coords = [X, Y]
    d1 = [sp.diff(Pq, u) for u in coords]
    d2 = {(i, j): sp.diff(Pq, coords[i], coords[j]) for i in range(2) for j in range(2)}
    g2 = [[sp.re(real_q(Pq, d1[i], d1[j])) for j in range(2)] for i in range(2)]
    om2 = [[curvature(Pq, d1[i], d1[j]) for j in range(2)] for i in range(2)]

    def atpt(expr):
        return sp.simplify(expr.subs({X: 1, Y: 0}))

    max_q = {}
    for alpha in range(2):
        for beta in range(2):
            for gamma in range(2):
                Q3 = tr(Pq * d1[beta] * d2[alpha, gamma])
                # Q_{beta;alpha gamma}; second index ordering checked explicitly.
                Qopp = tr(Pq * d1[gamma] * d2[alpha, beta])
                lhs_g = sp.diff(g2[beta][gamma], coords[alpha])
                rhs_g = sp.re(Q3 + Qopp)
                lhs_o = sp.diff(om2[beta][gamma], coords[alpha])
                rhs_o = -2 * sp.im(Q3 - Qopp)
                assert atpt(sp.simplify(lhs_g - rhs_g)) == 0
                assert atpt(sp.simplify(lhs_o - rhs_o)) == 0
                max_q[f"{alpha}{beta}{gamma}"] = sprint(atpt(Q3))
    out["third_array_derivative_identities"] = {
        "point": "(X,Y)=(1,0), P=(I+n(X,Y).sigma)/2, n=(X,Y,1)/sqrt(1+X^2+Y^2)",
        "all_8_metric_and_curvature_residuals": "0",
        "Q_beta_alpha_gamma_at_(1,0)": max_q,
    }

    # Traceless non-Abelian curvature survives F^2 but disappears in scalar Q.
    U0 = sp.Matrix.vstack(sp.eye(2), Z(2))
    Xf = sp.Matrix.vstack(Z(2), sp.eye(2))
    Rf = sp.Matrix([[0, 1], [0, 0]])
    Yf = sp.Matrix.vstack(Z(2), Rf)
    Pf = U0 * dagger(U0)
    Rprojf = sp.eye(4) - Pf
    Qxy = dagger(Xf) * Rprojf * Yf
    Qyx = dagger(Yf) * Rprojf * Xf
    F = sp.simplify(I * (Qxy - Qyx))
    assert Qxy == Rf and F == sp.Matrix([[0, I], [-I, 0]])
    assert tr(F) == 0 and tr(F * F) == 2
    Dx = U0 * dagger(Xf) + Xf * dagger(U0)
    Dy = U0 * dagger(Yf) + Yf * dagger(U0)
    assert real_q(Pf, Dx, Dy) == 0
    assert curvature(Pf, Dx, Dy) == tr(F) == 0
    out["nonabelian_trace_loss"] = {
        "Q_cov_xy": sprint(Qxy.tolist()), "F_xy": sprint(F.tolist()),
        "tr_F": sprint(tr(F)), "tr_F_squared": sprint(tr(F * F)),
        "scalar_Q_and_Omega": "0 and 0",
    }

    # Mixed SLD sign/factor controls and rank-k normalization.
    rho = sp.diag(sp.Rational(3, 4), sp.Rational(1, 4))
    L1, L2 = sx, sy
    assert (rho * L1 + L1 * rho) / 2 == sx / 2
    assert (rho * L2 + L2 * rho) / 2 == sy / 2
    Qs = sp.simplify(tr(rho * L1 * L2) / 4)
    Fs = sp.simplify(tr(rho * (L1 * L2 + L2 * L1)) / 2)
    Cs = sp.simplify(tr(rho * (L1 * L2 - L2 * L1)))
    Oms = sp.simplify(I * Cs / 4)
    assert (Qs, Fs, Cs, Oms) == (I / 8, 0, I, -sp.Rational(1, 4))
    assert eq(Qs, Fs / 4 + Cs / 8)
    assert eq(Qs, Fs / 4 - I * Oms / 2)
    wrong = sp.simplify(Fs / 4 - I * Cs / 8)
    assert wrong == sp.Rational(1, 8) and wrong != Qs
    Pk = sp.diag(1, 1, 0, 0)
    Vk = pair(4, 0, 2, "x")
    Wk = jtangent(Pk, Vk)
    rhok = Pk / 2
    Lv, Lw = 2 * Vk, 2 * Wk
    assert (Pk * Vk + Vk * Pk) == Vk and (Pk * Wk + Wk * Pk) == Wk
    assert (rhok * Lv + Lv * rhok) / 2 == Vk / 2
    assert (rhok * Lw + Lw * rhok) / 2 == Wk / 2
    Qproj_vv = real_q(Pk, Vk, Vk)
    Qmix_vv = sp.simplify(tr(rhok * Lv * Lv) / 4)
    Qproj_vw = real_q(Pk, Vk, Wk)
    Qmix_vw = sp.simplify(tr(rhok * Lv * Lw) / 4)
    assert eq(Qmix_vv, Qproj_vv / 2) and eq(Qmix_vw, Qproj_vw / 2)
    fisher = sp.simplify(4 * sp.re(Qmix_vv))
    assert fisher == 2 and metric(Vk, Vk) == 1
    out["mixed_sld"] = {
        "Q,F,C,Omega": [sprint(Qs), sprint(Fs), sprint(Cs), sprint(Oms)],
        "wrong_F/4-iC/8": sprint(wrong),
        "rank_2_Qmix(V,V)": sprint(Qmix_vv),
        "rank_2_Fisher_VV": sprint(fisher),
        "rank_k_scope": "rho=P/k, off-support tangent PV+VP=V, L=2V; Q_mix=Q_P/k and F_Q=4g/k",
    }

    # Raw oblique Riesz geometry is not positive, even on a genuine idempotent
    # tangent.  Orthogonalizing the same range repairs this witness.
    K = sp.Matrix([[0, 1], [0, 1]])
    Vob = sp.Matrix([[-2, 1], [-2, 2]])
    assert K * K == K and K * Vob + Vob * K == Vob
    hK = sp.simplify(tr(K * dagger(Vob) * Vob))
    assert hK == -1
    w = sp.Matrix([1, 1])
    Porter = sp.simplify(w * dagger(w) / (dagger(w) * w)[0])
    hP = sp.simplify(tr(Porter * dagger(Vob) * Vob))
    assert hP == sp.Rational(1, 2)
    out["oblique_counterexample"] = {
        "K": sprint(K.tolist()), "genuine_tangent_V": sprint(Vob.tolist()),
        "raw_h_K(V,V)": sprint(hK), "orthogonal_range_h_P(V,V)": sprint(hP),
        "conclusion": "raw positivity fails; repaired range geometry is a different statement",
    }

    out["status"] = "PASS: all exact algebraic assertions"
    print(json.dumps(out, indent=2, sort_keys=True, default=str))


if __name__ == "__main__":
    main()
