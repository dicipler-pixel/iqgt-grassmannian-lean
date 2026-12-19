#!/usr/bin/env python3
"""Exact symbolic checks for MODEL.md; no floating-point lattice evidence."""
from __future__ import annotations

import json
import sympy as sp

I = sp.I
EYE = sp.eye(2)
u, v, p, q, c, d = sp.symbols("u v p q c d", real=True)
s = sp.Symbol("s", integer=True)


def H(w_re: sp.Expr, w_im: sp.Expr) -> sp.Matrix:
    r2 = w_re**2 + w_im**2
    return sp.Matrix([
        [1 - r2, 2 * (w_re - I * w_im)],
        [2 * (w_re + I * w_im), r2 - 1],
    ]) / (1 + r2)


def Hinf(z_re: sp.Expr, z_im: sp.Expr) -> sp.Matrix:
    r2 = z_re**2 + z_im**2
    return sp.Matrix([
        [r2 - 1, 2 * (z_re + I * z_im)],
        [2 * (z_re - I * z_im), 1 - r2],
    ]) / (1 + r2)


def projector(h: sp.Matrix, sign: int | sp.Expr) -> sp.Matrix:
    return sp.simplify((EYE + sign * h) / 2)


def n(w_re: sp.Expr, w_im: sp.Expr) -> sp.Matrix:
    r2 = w_re**2 + w_im**2
    return sp.Matrix([2 * w_re, 2 * w_im, 1 - r2]) / (1 + r2)


def ninf(z_re: sp.Expr, z_im: sp.Expr) -> sp.Matrix:
    r2 = z_re**2 + z_im**2
    return sp.Matrix([2 * z_re, -2 * z_im, r2 - 1]) / (1 + r2)


def assert_zero_matrix(m: sp.Matrix) -> None:
    for entry in m:
        assert sp.simplify(entry) == 0, entry


def projector_checks(h: sp.Matrix, label: str) -> dict[str, str]:
    assert sp.simplify(h - h.H) == sp.zeros(2)
    assert_zero_matrix(h * h - EYE)
    assert sp.simplify(sp.trace(h)) == 0
    assert sp.simplify(h.det()) == -1
    pp, pm = projector(h, 1), projector(h, -1)
    for sign, ps in [(1, pp), (-1, pm)]:
        assert_zero_matrix(ps * ps - ps)
        assert sp.simplify(ps - ps.H) == sp.zeros(2)
        assert_zero_matrix(h * ps - sign * ps)
        assert sp.simplify(sp.trace(ps)) == 1
        assert sp.simplify(ps.det()) == 0
    assert_zero_matrix(pp + pm - EYE)
    return {
        "spectrum": "{-1,+1}; selected cross-gap 2",
        "projectors": "orthogonal, idempotent, complementary, rank one",
        "chart": label,
    }


def main() -> None:
    output: dict[str, object] = {"sympy": sp.__version__}

    hf = H(u, v)
    hi = Hinf(p, q)
    output["finite_chart"] = projector_checks(hf, "w=u+iv")
    output["pole_chart"] = projector_checks(hi, "zeta=p+iq")

    # w=1/zeta=(p-iq)/(p^2+q^2).
    pr2 = p**2 + q**2
    transformed = sp.simplify(hf.subs({u: p / pr2, v: -q / pr2}, simultaneous=True))
    assert_zero_matrix(transformed - hi)
    output["chart_transition"] = "H(1/zeta)=H_infinity(zeta), exact"

    # Unit norm and outward orientation of both stereographic charts.
    nf, ni = n(u, v), ninf(p, q)
    assert sp.simplify(nf.dot(nf)) == 1
    assert sp.simplify(ni.dot(ni)) == 1
    area_f = sp.simplify(nf.dot(nf.diff(u).cross(nf.diff(v))))
    area_i = sp.simplify(ni.dot(ni.diff(p).cross(ni.diff(q))))
    assert sp.simplify(area_f - 4 / (1 + u**2 + v**2)**2) == 0
    assert sp.simplify(area_i - 4 / (1 + p**2 + q**2)**2) == 0
    r = sp.Symbol("r", positive=True)
    sphere_area = sp.integrate(2 * sp.pi * 4 * r / (1 + r**2)**2, (r, 0, sp.oo))
    assert sphere_area == 4 * sp.pi
    output["sphere_orientation_area"] = {
        "n_dot_nu_cross_nv_finite": str(area_f),
        "n_dot_nzetap_cross_nzetaq_pole": str(area_i),
        "integral": str(sphere_area),
        "degree_of_stereographic_n": "+1",
    }

    # Exact QGT of P_s under a holomorphic coordinate w(z), with
    # w_z=c+id: u_x=c,v_x=d,u_y=-d,v_y=c.
    pp = projector(hf, s)
    px = sp.simplify(s / 2 * (c * hf.diff(u) + d * hf.diff(v)))
    py = sp.simplify(s / 2 * (-d * hf.diff(u) + c * hf.diff(v)))
    qxx = sp.simplify(sp.trace(pp * px.H * px))
    qxy = sp.simplify(sp.trace(pp * px.H * py))
    qyy = sp.simplify(sp.trace(pp * py.H * py))
    A = (c**2 + d**2) / (1 + u**2 + v**2)**2
    assert sp.simplify(qxx - s**2 * A) == 0
    assert sp.simplify(qyy - s**2 * A) == 0
    assert sp.simplify(qxy - I * s**3 * A) == 0
    output["holomorphic_coordinate_qgt"] = {
        "Q_xx": str(qxx), "Q_yy": str(qyy), "Q_xy": str(qxy),
        "Q_xx_for_s_pm_1": "A; Q_yy=A; Q_xy=I*s*A",
        "metric": "A*(dx^2+dy^2), A=(c^2+d^2)/(1+u^2+v^2)^2",
        "Omega_xy_for_s_pm_1": "Im(Q_xy)=s*A, hence Omega_xy=-2*s*A",
        "det_metric": "A^2",
        "zero_derivative": "c=d=0 implies dP_s=0, g=0, det(g)=0",
        "signed_base_curvature_integral_form": "Omega^s=-(s/2)n*area",
    }
    for sign in (-1, 1):
        assert sp.simplify(qxx.subs(s, sign) - A) == 0
        assert sp.simplify(qyy.subs(s, sign) - A) == 0
        assert sp.simplify(qxy.subs(s, sign) - sign * I * A) == 0
        assert sp.simplify(-2 * sp.im(qxy.subs(s, sign)) + 2 * sign * A) == 0

    # Pole tangent: zeta=z^2 to leading order, hence both tangent rows vanish.
    x, y = sp.symbols("x y", real=True)
    hp0 = Hinf(x**2 - y**2, 2 * x * y)
    for sign in (-1, 1):
        pp0 = projector(hp0, sign)
        for direction in (x, y):
            tangent0 = sp.simplify(pp0.diff(direction).subs({x: 0, y: 0}))
            assert tangent0 == sp.zeros(2)
    assert sp.simplify(Hinf(0, 0)) == sp.diag(-1, 1)
    output["pole_tangent"] = "dP_s(0)=0 in the regular zeta=z^2 chart; H(0)=diag(-1,1)"

    # Exact Laurent/template check: no z^4 term in zeta=1/wp.
    z, c2, c3 = sp.symbols("z c2 c3", nonzero=True)
    zeta_series = sp.series(z**2 / (1 + c2 * z**4 + c3 * z**6), z, 0, 7).removeO()
    assert sp.expand(zeta_series) == z**2 - c2 * z**6
    output["pole_local_coordinate"] = "zeta=z^2-c2*z^6+O(z^8), so zeta=z^2+O(z^6)"

    # Folded target-infinity chart: eta*gamma(1/zeta)=1.
    zeta = p + I * q
    t = p**2 + q**2
    gamma_at_infinity = (1 / zeta) * (5 - sp.Rational(10, 3) / t + 1 / t**2)
    eta = zeta * t**2 / (1 - sp.Rational(10, 3) * t + 5 * t**2)
    assert sp.simplify(gamma_at_infinity * eta - 1) == 0
    output["folded_inverse_chart"] = "eta=zeta*|zeta|^4/(1-(10/3)|zeta|^2+5|zeta|^4), exact"

    # Fold metric normalization and its two explicit independent directions.
    fold_radius = sp.Rational(8, 3)
    fold_K = sp.simplify(fold_radius**2 / (1 + fold_radius**2)**2)
    assert fold_K == sp.Rational(576, 5329)
    q1, q2 = sp.symbols("q1 q2", real=True)
    # alpha(a,b)=q2*a+q1*b; radial (a,b)=(q1,-q2), angular=(q2,q1).
    radial_alpha = sp.simplify(q2 * q1 + q1 * (-q2))
    angular_alpha = sp.simplify(q2 * q2 + q1 * q1)
    assert radial_alpha == 0
    assert angular_alpha == q1**2 + q2**2
    M = sp.Symbol("M", nonnegative=True)
    scale_defect = sp.expand((M + 2)**2 - M)
    assert scale_defect == M**2 + 3 * M + 4
    assert all(coeff >= 0 for coeff in sp.Poly(scale_defect, M).all_coeffs())
    assert scale_defect.subs(M, 0) > 0
    output["scaled_fold"] = {
        "K": str(fold_K),
        "alpha": "q2*dx+q1*dy",
        "radial_alpha": "0",
        "angular_metric_on_t": "K*(q1^2+q2^2)^2=K*|wp'|^4>0",
        "scale_separation": "a=M+2 gives a^2-M=M^2+3M+4>0 for M>=0",
    }

    output["ordinary_not_numerical"] = {
        "degree": "2, by the two-simple-preimage/pole-count proof in MODEL.md",
        "signed_Chern": "C_s=-2*s for dx^dy orientation, by the degree proof",
        "ramification": "{0,1/2,i*beta/2,(1+i*beta)/2}; ordinary proof",
        "note": "No transcendental lattice sum or finite-grid degree claim is made here",
    }
    output["status"] = "ALL EXACT SYMBOLIC ASSERTIONS PASSED"
    print(json.dumps(output, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
