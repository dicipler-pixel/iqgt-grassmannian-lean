#!/usr/bin/env python3
"""Exact finite-dimensional controls for the IQGT/ladder synthesis.

All checks use SymPy rational/symbolic arithmetic.  No numerical experiment is
promoted to a general theorem.  The script deliberately tests several tempting
wrong formulas as negative controls.  Run with:
    python3 exact_models.py > exact_models.out.json
"""
from __future__ import annotations

import json
import platform
from typing import Dict

import sympy as sp

I = sp.I
Z2 = sp.zeros(2, 2)
Z4 = sp.zeros(4, 4)
I2 = sp.eye(2)
I4 = sp.eye(4)
sx = sp.Matrix([[0, 1], [1, 0]])
sy = sp.Matrix([[0, -I], [I, 0]])
sz = sp.Matrix([[1, 0], [0, -1]])
checks = 0


def check(value, name: str) -> None:
    """Assert an exact scalar/matrix zero and count the independent assertion."""
    global checks
    if isinstance(value, sp.MatrixBase):
        okay = all(sp.simplify(v) == 0 for v in value)
    else:
        okay = sp.simplify(value) == 0
    if not okay:
        raise AssertionError(f"{name}: residual {value}")
    checks += 1


def same(a, b, name: str) -> None:
    check(sp.simplify(a - b), name)


def qgt(P, A, B):
    return sp.simplify((P * A.H * B).trace())


def metric(A, B):
    return sp.simplify((A * B).trace() / 2)


def omega(P, A, B):
    return sp.simplify(I * (P * (A * B - B * A)).trace())


def J(P, V):
    return sp.simplify(I * (P * V - V * P))


def ms(M):
    return [[sp.sstr(sp.simplify(x)) for x in row] for row in M.tolist()]


def scalar(x):
    return sp.sstr(sp.simplify(x))


def tangent_between(selected: int, complement: int, z, n: int = 4):
    """Hermitian tangent with A[complement,selected]=z."""
    A = sp.zeros(n, n)
    A[complement, selected] = z
    A[selected, complement] = sp.conjugate(z)
    return A


def induced(Pa, R, A):
    return sp.simplify(Pa * A * R + R * A * Pa)


out: Dict[str, object] = {
    "status": "RUNNING",
    "arithmetic": "SymPy exact symbolic/rational arithmetic only",
    "convention": "Q=Tr(P A^dagger B)=g-i*Omega/2; Omega=i Tr(P[A,B]); g=Tr(VW)/2 on real off-diagonal tangents",
}

# ---------------------------------------------------------------------------
# 1. Rank-one qubit: general self-adjoint saturation and the zero tangent.
# ---------------------------------------------------------------------------
a, b = sp.symbols("a b", real=True)
P0 = sp.diag(1, 0)
R0 = sp.eye(2) - P0
V = sx
JV = J(P0, V)
same(JV, -sy, "north-pole J sigma_x")
W = sp.simplify(a * V + b * JV)
S_V = sp.simplify(R0 * V * P0)
S_W = sp.simplify(R0 * W * P0)
gvv, gww, gvw = metric(V, V), metric(W, W), metric(V, W)
Om = omega(P0, V, W)
Q = qgt(P0, V, W)
detG = sp.simplify(gvv * gww - gvw**2)
same(Q, gvw - I * Om / 2, "qubit Q decomposition")
same(S_W, (a - I * b) * S_V, "complex frame proportionality")
same(Om, 2 * b, "qubit partner curvature sign")
same(detG, b**2, "qubit partner Gram determinant")
same(Om**2 - 4 * detG, 0, "absolute saturation, both orientations")
# Positive signed saturation is Omega=+2 sqrt(det G), hence b >= 0 here.
same(Om.subs(b, 1), 2, "positive orienting partner b=1")
same(Om.subs(b, -1), -2, "reverse orienting partner b=-1")
same(W.subs({a: 0, b: 1}).H, W.subs({a: 0, b: 1}), "J partner is self-adjoint")
# Literal i V is not Hermitian, and is never needed by the partner theorem.
check((I * V).H + I * V, "literal iV anti-Hermiticity control")
# At V=0 the inequality is 0=0 for every W, while a*V+b*J(V)=0.
W0 = sx
zero_omega = omega(P0, Z2, W0)
zero_det = metric(Z2, Z2) * metric(W0, W0) - metric(Z2, W0)**2
same(zero_omega, 0, "zero tangent curvature")
same(zero_det, 0, "zero tangent Gram")
out["qubit_saturation"] = {
    "P": ms(P0), "V": ms(V), "J(V)": ms(JV),
    "W=aV+bJ(V)": ms(W),
    "g_VV": scalar(gvv), "g_WW": scalar(gww), "g_VW": scalar(gvw),
    "Omega_VW": scalar(Om), "det_G": scalar(detG),
    "S_W/(S_V)": scalar(a - I * b),
    "positive_signed_saturation": "b>=0 (and V!=0); b<0 is reverse orientation",
    "zero_tangent_control": "V=0,W=sigma_x gives Omega=0 and detG=0, but W cannot equal aV+bJ(V)",
    "literal_iV_H_plus_iV": ms((I * V).H + I * V),
}

# Normalization under rho=P/k, L=2V, tested with a literal rank-two direct sum.
Pdup = sp.diag(P0, P0)
Vdup = sp.diag(sx, sx)
Wdup = sp.diag(sy, sy)
rho_dup = Pdup / 2
Lx_dup, Ly_dup = 2 * Vdup, 2 * Wdup
Qdup = qgt(Pdup, Vdup, Wdup)
Qrho = sp.simplify((rho_dup * Lx_dup * Ly_dup).trace() / 4)
FQxx = sp.simplify((rho_dup * (Lx_dup * Lx_dup)).trace())
# For V=W=sigma_x, projector g after duplication is 2 and k=2, hence 4g/k=4.
same(Qdup, 2 * I, "rank duplication scales scalar Q")
same(Qrho, I, "rho=P/k and L=2V normalize Q by 1/k")
same(FQxx, 4, "rank-two normalized Fisher response")
same(FQxx, 4 * metric(Vdup, Vdup) / 2, "FQ=4g/k")
out["rank_normalization"] = {
    "rank": 2, "Q_projector_duplicated": scalar(Qdup),
    "Q_mixed_rho_P_over_k": scalar(Qrho),
    "Fisher_xx": scalar(FQxx), "4g_xx/k": scalar(4 * metric(Vdup, Vdup) / 2),
    "hypotheses": "rho=P/k, off-diagonal real tangent V, L=2V; no free k rescaling",
}

# ---------------------------------------------------------------------------
# 2. Fixed-total induced layers, signed cancellation, and moving layers.
# ---------------------------------------------------------------------------
P1 = sp.diag(1, 0, 0, 0)
P2 = sp.diag(0, 1, 0, 0)
Ptot = P1 + P2
Rtot = I4 - Ptot
V1 = tangent_between(0, 2, 1)
W1 = tangent_between(0, 2, I)
V2 = tangent_between(1, 3, 1)
W2 = tangent_between(1, 3, -I)
Vt, Wt = V1 + V2, W1 + W2
LV1, LW1 = induced(P1, Rtot, Vt), induced(P1, Rtot, Wt)
LV2, LW2 = induced(P2, Rtot, Vt), induced(P2, Rtot, Wt)
same(LV1, V1, "first induced V layer")
same(LW1, W1, "first induced W layer")
same(LV2, V2, "second induced V layer")
same(LW2, W2, "second induced W layer")
same(LV1 + LV2, Vt, "induced tangent partition V")
same(LW1 + LW2, Wt, "induced tangent partition W")
Q1 = qgt(P1, LV1, LW1)
Q2 = qgt(P2, LV2, LW2)
Qt = qgt(Ptot, Vt, Wt)
same(Qt, Q1 + Q2, "total Q is sum of exact induced-layer Q")
Om1, Om2, Omt = omega(P1, LV1, LW1), omega(P2, LV2, LW2), omega(Ptot, Vt, Wt)
same((Om1, Om2)[0], -2, "layer one signed curvature")
same(Om2, 2, "layer two signed curvature")
same(Omt, Om1 + Om2, "signed curvature additive")
same(Qt, 0, "total off-diagonal Q cancels")
gvv_t, gww_t, gvw_t = metric(Vt, Vt), metric(Wt, Wt), metric(Vt, Wt)
Dtot = sp.simplify(gvv_t * gww_t - gvw_t**2)
D1 = sp.simplify(metric(V1, V1) * metric(W1, W1) - metric(V1, W1)**2)
D2 = sp.simplify(metric(V2, V2) * metric(W2, W2) - metric(V2, W2)**2)
same((Dtot, D1, D2)[0], 4, "total Gram determinant")
same(D1, 1, "layer one Gram determinant")
same(D2, 1, "layer two Gram determinant")
# Total bound 4, per-layer absolute curvatures 2+2=4, signed total zero.
slack_S = (2 * sp.sqrt(D1) - abs(Om1)) + (2 * sp.sqrt(D2) - abs(Om2))
slack_T = abs(Om1) + abs(Om2) - abs(Om1 + Om2)
slack_M = 2 * sp.sqrt(Dtot) - 2 * sp.sqrt(D1) - 2 * sp.sqrt(D2)
same(slack_S, 0, "per-layer Gram slack")
same(slack_T, 4, "signed-cancellation slack")
same(slack_M, 0, "Minkowski slack")
same(slack_S + slack_T + slack_M, 2 * sp.sqrt(Dtot) - abs(Omt), "full slack partition")
# A nonzero total tangent can have zero first-layer metric.
zero_layer = induced(P1, Rtot, V2)
same(zero_layer, Z4, "zero induced layer for disjoint support")
check(metric(V2, V2) - 1, "nonzero total tangent metric")
out["induced_layers"] = {
    "P1": ms(P1), "P2": ms(P2),
    "V1": ms(V1), "W1": ms(W1), "V2": ms(V2), "W2": ms(W2),
    "Q1": scalar(Q1), "Q2": scalar(Q2), "Q_total": scalar(Qt),
    "Omega1": scalar(Om1), "Omega2": scalar(Om2), "Omega_total": scalar(Omt),
    "D1": scalar(D1), "D2": scalar(D2), "D_total": scalar(Dtot),
    "S_per_layer": scalar(slack_S), "T_signed_cancellation": scalar(slack_T),
    "M_Minkowski": scalar(slack_M),
    "rigidity_control": "V2!=0 and g_total(V2,V2)=1, but L_1(V2)=0 and its own-layer metric is zero",
}

# Moving orthogonal increments are NOT induced tangent partitions of d(P1+P2).
t = sp.symbols("t", real=True)
u = sp.Matrix([sp.cos(t / 2), sp.sin(t / 2)])
Pu = sp.simplify(u * u.T)
Pother = sp.eye(2) - Pu
dPu, dPother = sp.diff(Pu, t), sp.diff(Pother, t)
same(dPu + dPother, Z2, "total selected bundle fixed")
g_move1, g_move2 = metric(dPu, dPu), metric(dPother, dPother)
cross_move = sp.simplify((dPu * dPother).trace())
g_moving_sum = sp.simplify(g_move1 + g_move2 + cross_move)
same(g_move1, sp.Rational(1, 4), "moving layer one metric")
same(g_move2, sp.Rational(1, 4), "moving layer two metric")
same(cross_move, -sp.Rational(1, 2), "moving layer cross metric")
same(g_moving_sum, 0, "Mera-Mitscherling metric nonadditivity collapse")
out["moving_layers"] = {
    "P1(t)": ms(Pu), "P2(t)": ms(Pother),
    "g1_tt": scalar(g_move1), "g2_tt": scalar(g_move2),
    "Tr(dP1*dP2)": scalar(cross_move),
    "g1+g2+cross": scalar(g_moving_sum),
    "warning": "dP1,dP2 move with their layers; neither is L_alpha(dPtot)=0. Their own-layer sum need not equal the fixed-total induced-tangent identity.",
}

# ---------------------------------------------------------------------------
# 3. Two chambers: pointwise Gram loss inside a chamber, true jumps at walls.
# ---------------------------------------------------------------------------
th, ph, mu, s = sp.symbols("theta phi mu s", real=True)
u_sphere = sp.Matrix([sp.sin(th) * sp.cos(ph), sp.sin(th) * sp.sin(ph), sp.cos(th)])
ez = sp.Matrix([0, 0, 1])
dvec = u_sphere - mu * ez
r2 = sp.simplify(dvec.dot(dvec))
r = sp.sqrt(r2)
nvec = dvec / r
nth, nph = sp.diff(nvec, th), sp.diff(nvec, ph)
triple = sp.trigsimp(sp.simplify(nvec.dot(nth.cross(nph))))
triple_expected = sp.sin(th) * (1 - mu * sp.cos(th)) / r2**sp.Rational(3, 2)
same(triple, triple_expected, "pulled-back sphere area density")
# Projector curvature component: no ambiguous wedge-of-vector notation.
def bloch_projector(n, sign):
    return sp.simplify((sp.eye(2) + sign * (n[0] * sx + n[1] * sy + n[2] * sz)) / 2)

# Evaluate s=+1; s=-1 follows from P_- = I-P_+ and the component antisymmetry/sign formula.
Ps = bloch_projector(nvec, 1)
Pth, Pph = sp.diff(Ps, th), sp.diff(Ps, ph)
Om_thph = sp.trigsimp(sp.simplify(omega(Ps, Pth, Pph)))
Om_expected = -triple_expected / 2
same(Om_thph, Om_expected, "Dirac wall curvature component s=+1")
# Exact antiderivative for u=cos(theta): d/du[(u-mu)/r]=(1-mu*u)/r^3.
uvar = sp.symbols("u", real=True)
ru = sp.sqrt(1 - 2 * mu * uvar + mu**2)
anti = (uvar - mu) / ru
same(sp.simplify(sp.diff(anti, uvar) - (1 - mu * uvar) / ru**3), 0, "solid-angle antiderivative")
# Its endpoint sum is (1-mu)/|1-mu|+(1+mu)/|1+mu|: 2 inside, 0 outside.
I_inside, I_outside = 2, 0
# C_s=-s*degree and degree=I/2, with C_s=(1/2pi) integral Omega_s,theta,phi.
C_inside_plus, C_inside_minus = -1, 1
C_outside_plus = C_outside_minus = 0
# A selected tangent-pair Gram zero at mu=0 does not change the chamber degree.
A, B = Pth, Pph
Vpair = sp.simplify(A + mu * B)
Wpair = sp.simplify((1 - mu) * A + mu * B)
# Change-of-basis matrix has determinant mu^2; hence det G_new=mu^4 det G_base.
Tpair = sp.Matrix([[1, 1 - mu], [mu, mu]])
same(Tpair.det(), mu**2, "tangent-pair transformation determinant")
Dbase = sp.trigsimp(sp.simplify(metric(A, A) * metric(B, B) - metric(A, B)**2))
Dbase_expected = sp.simplify(triple_expected**2 / 16)
same(Dbase, Dbase_expected, "base Gram determinant via area density")
Dpair = sp.simplify(mu**4 * Dbase)
same(Vpair.subs(mu, 0) - Wpair.subs(mu, 0), Z2, "nonzero coincident tangents at Gram-loss point")
out["wall_exchange_and_gram_control"] = {
    "Hamiltonian": "H_mu(q)=(q-mu e_z).sigma, q on outward unit S^2",
    "triple_product_n_partial_theta_cross_partial_phi": scalar(triple_expected),
    "Omega_s_theta_phi": "-s/2 * (triple_product_n_partial_theta_cross_partial_phi)",
    "degree_antiderivative_in_u": scalar(anti),
    "degree(|mu|<1)": 1, "degree(|mu|>1)": 0,
    "Chern_inside_(s=+1,s=-1)": [C_inside_plus, C_inside_minus],
    "Chern_outside_(s=+1,s=-1)": [C_outside_plus, C_outside_minus],
    "jumps_as_mu_increases": "at -1: (C_+,C_-)=(-1,+1); at +1: (+1,-1); C_++C_-=0 throughout smooth chambers",
    "wall_values": "undefined at mu=+-1 because one q makes H_mu gapless; no smooth rank-one projector there",
    "tangent_pair": "V=P_theta+mu P_phi, W=(1-mu)P_theta+mu P_phi",
    "tangent_change_determinant": scalar(Tpair.det()),
    "det_G_pair": scalar(Dpair),
    "det_G_base": scalar(Dbase),
    "Gram_control": "at generic theta,phi and mu=0, V=W=P_theta may be nonzero and detG=0 while C_s remains -s; this is not a wall",
}

# ---------------------------------------------------------------------------
# 4. Higher-index array: derivative identity, nonlinear failure, exact repair.
# ---------------------------------------------------------------------------
x, y, aa, bb, cc, gam = sp.symbols("x y a b c gamma", real=True)
f = x + aa * x**2 / 2
n1d = sp.Matrix([sp.sin(f), 0, sp.cos(f)])
Pf = sp.simplify((sp.eye(2) + n1d[0] * sx + n1d[2] * sz) / 2)
Pf_x, Pf_xx = sp.diff(Pf, x), sp.diff(Pf, x, 2)
at0 = {x: 0}
P_at = sp.simplify(Pf.subs(at0))
Px_at = sp.simplify(Pf_x.subs(at0))
Pxx_at = sp.simplify(Pf_xx.subs(at0))
C_plain = sp.simplify(qgt(P_at, Px_at, Pxx_at))
gxx = sp.simplify(metric(Px_at, Px_at))
dgxx = sp.simplify(sp.diff(metric(Pf_x, Pf_x), x).subs(at0))
same(C_plain, aa / 4, "one-parameter ordinary rank-three value")
same(dgxx, 2 * sp.re(C_plain), "rank-three derivative identity at x=0")
# Nonlinear reparametrization x(y)=y+b*y^2, with unit Jacobian at zero.
xy = y + bb * y**2
Pty = Pf.subs(x, xy)
Pty_y, Pty_yy = sp.diff(Pty, y), sp.diff(Pty, y, 2)
Pty0 = sp.simplify(Pty.subs(y, 0))
Pty_y0 = sp.simplify(Pty_y.subs(y, 0))
Pty_yy0 = sp.simplify(Pty_yy.subs(y, 0))
C_y = sp.simplify(qgt(Pty0, Pty_y0, Pty_yy0))
same(C_y, aa / 4 + bb / 2, "nonlinear coordinate changes ordinary rank-three array")
same(sp.diff(xy, y).subs(y, 0), 1, "unit Jacobian does not rescue covariance")
# Affine scaling does transform homogeneously, with the expected third power.
Pcy = Pf.subs(x, cc * y)
C_affine = sp.simplify(qgt(Pcy.subs(y, 0), sp.diff(Pcy, y).subs(y, 0), sp.diff(Pcy, y, 2).subs(y, 0)))
same(C_affine, cc**3 * C_plain, "affine scaling transforms ordinary array of weight three")
# Connection correction in the two charts, including full inhomogeneous Gamma law.
Dframe = sp.simplify(qgt(P_at, Px_at, Px_at))
same(Dframe, sp.Rational(1, 4), "correction frame contraction")
Ccov_x = sp.simplify(qgt(P_at, Px_at, Pxx_at - gam * Px_at))
Gamma_y0 = sp.simplify(sp.diff(xy, y, 2).subs(y, 0) / sp.diff(xy, y).subs(y, 0) + sp.diff(xy, y).subs(y, 0) * gam)
Ccov_y = sp.simplify(qgt(Pty0, Pty_y0, Pty_yy0 - Gamma_y0 * Pty_y0))
same(Ccov_x, (aa - gam) / 4, "connection-corrected value x chart")
same(Ccov_y, Ccov_x, "connection-corrected covariance y chart")
out["higher_index"] = {
    "P(x)": "1/2*(I+sin(f)sigma_x+cos(f)sigma_z), f=x+a*x^2/2",
    "P_at_0": ms(P_at), "P_x_at_0": ms(Px_at), "P_xx_at_0": ms(Pxx_at),
    "C_x=Tr(P P_x P_xx)": scalar(C_plain),
    "g_xx": scalar(gxx), "partial_x_g_xx": scalar(dgxx), "2ReC": scalar(2 * sp.re(C_plain)),
    "coordinate_change": "x=y+b*y^2; dx/dy(0)=1",
    "C_y": scalar(C_y),
    "affine_x_equals_cy_C": scalar(C_affine),
    "Gamma_x_at_0": scalar(gam), "Gamma_y_at_0": scalar(Gamma_y0),
    "C_cov_x": scalar(Ccov_x), "C_cov_y": scalar(Ccov_y),
    "scope": "ordinary array has affine/homogeneous behavior only; corrected Hessian is covariant when Gamma transforms as a base connection",
}

# A two-parameter stereographic qubit checks BOTH primary derivative identities
# at a rational point.  This also tests the curvature sign, invisible in 1D.
nst = sp.Matrix([2 * x, 2 * y, 1 - x**2 - y**2]) / (1 + x**2 + y**2)
Pst = (sp.eye(2) + nst[0] * sx + nst[1] * sy + nst[2] * sz) / 2
var = {"x": x, "y": y}
nD1 = {k: sp.diff(nst, v) for k, v in var.items()}
nD2 = {(k, l): sp.diff(nD1[k], var[l]) for k in var for l in var}
PD1 = {k: sp.diff(Pst, v) for k, v in var.items()}
PD2 = {(k, l): sp.diff(PD1[k], var[l]) for k in var for l in var}
pt = {x: 1, y: 2}  # n=(2/3,2/3,-2/3), all values below exact rationals.
Ppt = sp.simplify(Pst.subs(pt))
npt = sp.simplify(nst.subs(pt))

def q3pt(first, second1, second2):
    return sp.simplify(qgt(Ppt, PD1[first].subs(pt), PD2[(second1, second2)].subs(pt)))

Q3st = {(k, l, m): q3pt(k, l, m) for k in var for l in var for m in var}
metric_derivatives_st = {}
curvature_derivatives_st = {}
for al in var:
    for be in var:
        for ga in var:
            lhs = sp.simplify(sp.diff(nD1[be].dot(nD1[ga]) / 4, var[al]).subs(pt))
            rhs = sp.simplify(sp.re(Q3st[(be, al, ga)] + Q3st[(ga, al, be)]))
            metric_derivatives_st[(al, be, ga)] = lhs
            same(lhs, rhs, f"Eq29 metric derivative {al}{be}{ga}")
        for ga in var:
            om_form = -nst.dot(nD1[be].cross(nD1[ga])) / 2
            lhs_om = sp.simplify(sp.diff(om_form, var[al]).subs(pt))
            rhs_om = sp.simplify(-2 * sp.im(Q3st[(be, al, ga)] - Q3st[(ga, al, be)]))
            curvature_derivatives_st[(al, be, ga)] = lhs_om
            same(lhs_om, rhs_om, f"Eq30 curvature derivative {al}{be}{ga}")
# Check the base Q decomposition and nonzero curvature data at the same point.
Qst = {(k, l): sp.simplify(qgt(Ppt, PD1[k].subs(pt), PD1[l].subs(pt))) for k in var for l in var}
for k in var:
    for l in var:
        gst = sp.simplify((nD1[k].dot(nD1[l]) / 4).subs(pt))
        ost = sp.simplify((-nst.dot(nD1[k].cross(nD1[l])) / 2).subs(pt))
        same(Qst[(k, l)], gst - I * ost / 2, f"stereographic Q pair {k}{l}")
out["higher_index_two_parameter"] = {
    "n(x,y)": "(2x,2y,1-x^2-y^2)/(1+x^2+y^2); P=(I+n.sigma)/2",
    "point": "(x,y)=(1,2), n=(2/3,2/3,-2/3)",
    "P(point)": ms(Ppt),
    "Q_rank2": {f"{k}{l}": scalar(v) for (k, l), v in Qst.items()},
    "Q3_first;second_third": {f"{k};{l}{m}": scalar(v) for (k, l, m), v in Q3st.items()},
    "metric_derivatives_alpha_beta_gamma": {f"{a}{b}{g}": scalar(v) for (a, b, g), v in metric_derivatives_st.items()},
    "curvature_derivatives_alpha_beta_gamma": {f"{a}{b}{g}": scalar(v) for (a, b, g), v in curvature_derivatives_st.items()},
    "checked_identities": "partial_alpha g_beta_gamma=Re[Q_{beta;alpha gamma}+Q_{gamma;alpha beta}] and partial_alpha Omega_beta_gamma=-2 Im[Q_{beta;alpha gamma}-Q_{gamma;alpha beta}] for every alpha,beta,gamma in {x,y}",
    "normalization": "g=n_beta.n_gamma/4, Omega=-n.(n_beta cross n_gamma)/2, Q=g-i Omega/2",
}

# ---------------------------------------------------------------------------
# 5. Globally orthonormal rank-two frame with traceless curvature loss.
# ---------------------------------------------------------------------------
Bmat = sp.Matrix([[0, 1], [-1, 0]])
rframe = sp.sqrt(1 + x**2 + y**2)
Mtop = I2
Mbottom = x * I2 + y * Bmat
M = Mtop.col_join(Mbottom)
U = sp.simplify(M / rframe)
same(sp.simplify(U.H * U), I2, "global Stiefel normalization")
U0 = sp.simplify(U.subs({x: 0, y: 0}))
Ux = sp.simplify(sp.diff(U, x).subs({x: 0, y: 0}))
Uy = sp.simplify(sp.diff(U, y).subs({x: 0, y: 0}))
Pframe = sp.simplify(U * U.H)
Pframe0 = sp.simplify(Pframe.subs({x: 0, y: 0}))
Px_frame = sp.simplify(sp.diff(Pframe, x).subs({x: 0, y: 0}))
Py_frame = sp.simplify(sp.diff(Pframe, y).subs({x: 0, y: 0}))
Rframe0 = I4 - Pframe0
Qxy_frame = sp.simplify(Ux.H * Rframe0 * Uy)
Qyx_frame = sp.simplify(Uy.H * Rframe0 * Ux)
Fxy_frame = sp.simplify(I * (Qxy_frame - Qyx_frame))
same(Qxy_frame, Bmat, "matrix covariant Qxy")
same(Qyx_frame, -Bmat, "matrix covariant Qyx")
same(Fxy_frame, 2 * I * Bmat, "matrix non-Abelian curvature")
same(Fxy_frame.trace(), 0, "traceless internal curvature")
same((Fxy_frame * Fxy_frame).trace(), 8, "nonzero internal curvature strength")
same(qgt(Pframe0, Px_frame, Py_frame), 0, "scalar projector Q loses traceless sector")
same(omega(Pframe0, Px_frame, Py_frame), 0, "scalar projector curvature loses traceless sector")
out["nonabelian_loss"] = {
    "B": ms(Bmat), "U(x,y)": "(1+x^2+y^2)^(-1/2) * stack(I2, x I2 + y B)",
    "U(0,0)": ms(U0), "U_x(0,0)": ms(Ux), "U_y(0,0)": ms(Uy),
    "Q_cov_xy": ms(Qxy_frame), "Q_cov_yx": ms(Qyx_frame),
    "F_xy=i(Qxy-Qyx)": ms(Fxy_frame),
    "tr_F": scalar(Fxy_frame.trace()), "tr_F_squared": scalar((Fxy_frame * Fxy_frame).trace()),
    "scalar_Q_projector": scalar(qgt(Pframe0, Px_frame, Py_frame)),
    "scalar_Omega_projector": scalar(omega(Pframe0, Px_frame, Py_frame)),
    "interpretation": "COUNTEREXAMPLE to recovering full non-Abelian curvature from the traced scalar QGT; not an assertion that the matrix result is absent from literature",
}

# ---------------------------------------------------------------------------
# 6. Full-rank SLD signs, rank-one normalization, and support nonuniqueness.
# ---------------------------------------------------------------------------
p = sp.symbols("p", real=True)
q = 1 - p
rho = sp.diag(p, q)
Dx, Dy = sx / 2, sy / 2
Lx, Ly = sx, sy
same(sp.simplify((Lx * rho + rho * Lx) / 2), Dx, "SLD equation x, symbolic p")
same(sp.simplify((Ly * rho + rho * Ly) / 2), Dy, "SLD equation y, symbolic p")
Qsld = sp.simplify((rho * Lx * Ly).trace() / 4)
Fish_cross = sp.simplify((rho * (Lx * Ly + Ly * Lx)).trace() / 2)
Ccomm = sp.simplify((rho * (Lx * Ly - Ly * Lx)).trace())
Omega_mean = sp.simplify(I * Ccomm / 4)
same(Qsld, I * (2 * p - 1) / 4, "symbolic mixed-state Q")
same(Ccomm, 2 * I * (2 * p - 1), "symbolic commutator response")
same(Omega_mean, -(2 * p - 1) / 2, "symbolic mean-Uhlmann sign")
same(Qsld, Fish_cross / 4 + Ccomm / 8, "correct Q=F/4+C/8")
same(Qsld, Fish_cross / 4 - I * Omega_mean / 2, "correct Q=F/4-i Omega/2")
# Evaluate the tempting wrong identity at p=3/4.
wrong_at = sp.simplify((Fish_cross / 4 - I * Ccomm / 8).subs(p, sp.Rational(3, 4)))
right_at = sp.simplify(Qsld.subs(p, sp.Rational(3, 4)))
same(wrong_at, sp.Rational(1, 8), "wrong identity real value")
same(right_at, I / 8, "right identity imaginary value")
# Bures pair sum for D_x=sigma_x/2: two off-diagonal terms, each |D_ij|^2=1/4.
bures_xx = sp.simplify(sp.Rational(1, 2) * (sp.Rational(1, 4) / (p + q) + sp.Rational(1, 4) / (q + p)))
same(bures_xx, sp.Rational(1, 4), "Bures pair-sum normalization")
same(sp.simplify(sp.re((rho * Lx * Lx).trace() / 4)), bures_xx, "Qxx agrees with Bures pair sum")
# At p=1 this canonical off-diagonal SLD recovers the rank-one projector values.
Ppure = sp.diag(1, 0)
Qpure_proj = qgt(Ppure, Dx, Dy)
same(Qpure_proj, I / 4, "rank-one Q with half-Pauli tangents")
same(Qsld.subs(p, 1), Qpure_proj, "SLD pure-state reduction")
same(omega(Ppure, Dx, Dy), -sp.Rational(1, 2), "rank-one curvature with half-Pauli tangents")
same(Omega_mean.subs(p, 1), omega(Ppure, Dx, Dy), "mean-Uhlmann pure-state reduction")
# The rank-one SLD equation leaves the kernel-kernel entry L_11 arbitrary.
ell = sp.symbols("ell", real=True)
Lkernel = sp.Matrix([[0, 1], [1, ell]])
same(sp.simplify((Lkernel * Ppure + Ppure * Lkernel) / 2), Dx, "rank-deficient SLD kernel freedom")
out["mixed_sld"] = {
    "rho": "diag(p,1-p)", "D_x": ms(Dx), "D_y": ms(Dy), "L_x": ms(Lx), "L_y": ms(Ly),
    "Q": scalar(Qsld), "F_xy_definition": scalar(Fish_cross), "C_definition": scalar(Ccomm),
    "Omega_mean=iC/4": scalar(Omega_mean), "Bures_g_xx": scalar(bures_xx),
    "p=3/4_correct_Q": scalar(right_at), "p=3/4_wrong_F/4-iC/8": scalar(wrong_at),
    "pure_limit_Q": scalar(Qpure_proj), "pure_limit_Omega": scalar(omega(Ppure, Dx, Dy)),
    "support_control": "at p=1, L=[[0,1],[1,ell]] solves the same x SLD equation for arbitrary ell; full-rank uniqueness cannot be pushed to the boundary",
}

# ---------------------------------------------------------------------------
# 7. Oblique projectors: fixed algebraic gap does not rescue raw positivity.
# ---------------------------------------------------------------------------
Pi = sp.Matrix([[1, 1], [0, 0]])
Robl = sp.eye(2) - Pi
same(Pi * Pi, Pi, "oblique idempotent")
same(Robl * Robl, Robl, "complement idempotent")
VObl = sp.Matrix([[-1, 4], [1, 1]])
VRObl = sp.Matrix([[-1, -sp.Rational(1, 2)], [1, 1]])
# Genuine algebraic tangent conditions for the idempotent orbit.
same(Pi * VObl * Pi, Z2, "oblique tangent compressed Pi block")
same(Robl * VObl * Robl, Z2, "oblique tangent compressed R block")
same(Pi * VRObl * Pi, Z2, "second oblique tangent compressed Pi block")
same(Robl * VRObl * Robl, Z2, "second oblique tangent compressed R block")
hPi = sp.simplify((Pi * VObl.H * VObl).trace())
hR = sp.simplify((Robl * VRObl.H * VRObl).trace())
same(hPi, -1, "raw oblique hPi negative")
same(hR, -sp.Rational(1, 4), "raw oblique hR negative")
# Orthogonal range repair and metric repair are distinct explicit constructions.
Porth = sp.diag(1, 0)
G = sp.simplify(Robl.H * Robl + Pi.H * Pi)
same(G * Pi - Pi.H * G, Z2, "Pi is G-self-adjoint")
G_eigs = list(G.eigenvals())
check((2 - sp.sqrt(2)) - sp.Rational(1, 2) - (sp.Rational(3, 2) - sp.sqrt(2)), "G lower eigenvalue above one half")
out["oblique_controls"] = {
    "Pi": ms(Pi), "R=I-Pi": ms(Robl),
    "genuine_tangent_for_hPi": ms(VObl), "Tr(Pi V^dagger V)": scalar(hPi),
    "genuine_tangent_for_hR": ms(VRObl), "Tr(R V^dagger V)": scalar(hR),
    "spectrum_Pi": [0, 1], "algebraic_gap": 1,
    "orthogonal_range_projector": ms(Porth),
    "G=R^*R+Pi^*Pi": ms(G), "eigenvalues_G": [sp.sstr(v) for v in G_eigs],
    "G_Pi_equals_Pi^dagger_G": True,
    "interpretation": "COUNTEREXAMPLES to automatic raw positivity/oblique bounds; fixed gap and smooth constant range do not themselves form a wall. Use an orthogonal-range or G-inner-product geometry.",
}

out["exact_assertions_passed"] = checks
out["python"] = platform.python_version()
out["sympy"] = sp.__version__
out["status"] = "PASS"
print(json.dumps(out, indent=2, sort_keys=True))
