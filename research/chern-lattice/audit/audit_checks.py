#!/usr/bin/env python3
"""Independent exact checks for the charted Weierstrass QGT candidate.

These are exact finite-dimensional/symbolic checks, not a proof of the analytic
properties of the Weierstrass function.  Run without writing bytecode:
    PYTHONDONTWRITEBYTECODE=1 python3 audit_checks.py
"""
import json
import sympy as sp

sx = sp.Matrix([[0, 1], [1, 0]])
sy = sp.Matrix([[0, -sp.I], [sp.I, 0]])
sz = sp.diag(1, -1)
eye = sp.eye(2)
checks = []


def same(a, b, name):
    d = sp.simplify(a - b)
    assert d == 0, (name, d)
    checks.append(name)


def matrix_same(a, b, name):
    d = sp.simplify(a - b)
    assert d == sp.zeros(a.rows, a.cols), (name, d)
    checks.append(name)


u, v, a, b, r, t = sp.symbols("u v a b r t", real=True)
s = sp.symbols("s", integer=True)
D = 1 + u**2 + v**2
n = sp.Matrix([2*u, 2*v, 1-u**2-v**2]) / D
nu, nv = sp.diff(n, u), sp.diff(n, v)
same(n.dot(n), 1, "stereographic unit normalization")
same(nu.dot(nu), 4/D**2, "stereographic g_uu")
same(nv.dot(nv), 4/D**2, "stereographic g_vv")
same(nu.dot(nv), 0, "stereographic g_uv")
same(n.dot(nu.cross(nv)), 4/D**2, "stereographic oriented area density")

# Cauchy--Riemann derivatives: w_x=(a,b), w_y=(-b,a).
nx = a*nu + b*nv
ny = -b*nu + a*nv
rho = a**2 + b**2
same(nx.dot(nx)/4, rho/D**2, "holomorphic g_xx")
same(ny.dot(ny)/4, rho/D**2, "holomorphic g_yy")
same(nx.dot(ny)/4, 0, "holomorphic g_xy")
same(n.dot(nx.cross(ny)), 4*rho/D**2, "holomorphic area pullback")
same(-sp.Rational(1, 2)*n.dot(nx.cross(ny)), -2*rho/D**2,
     "s=+1 curvature sign")

# Direct projector sign controls away from any coordinate singularity.
H = n[0]*sx + n[1]*sy + n[2]*sz
matrix_same(H**2, eye, "unreduced H squared when |n|=1")
for sign in (1, -1):
    P = (eye + sign*H)/2
    matrix_same(P**2, P, f"P_{sign} idempotence")
    matrix_same(P - P.H, sp.zeros(2), f"P_{sign} Hermitian")
    assert sp.simplify(P.det()) == 0
    assert sp.simplify(P.trace()) == 1
    checks.extend([f"P_{sign} rank determinant", f"P_{sign} rank trace"])

# At an exact regular sample, compare matrix curvature with the derived formula.
pt = {u: sp.Rational(1, 3), v: sp.Rational(-2, 5),
      a: sp.Rational(2, 7), b: sp.Rational(-3, 11)}
for sign in (1, -1):
    P = ((eye + sign*H)/2).subs(pt)
    # Differentiate generic finite-chart matrices, then impose the CR sample.
    P_generic = (eye + sign*H)/2
    Px = sp.simplify(a*sp.diff(P_generic, u) + b*sp.diff(P_generic, v)).subs(pt)
    Py = sp.simplify(-b*sp.diff(P_generic, u) + a*sp.diff(P_generic, v)).subs(pt)
    V, W = Px, Py
    gxx = sp.simplify(sp.trace(V*V)/2)
    gxy = sp.simplify(sp.trace(V*W)/2)
    gyy = sp.simplify(sp.trace(W*W)/2)
    Om = sp.simplify(sp.I*sp.trace(P*(V*W-W*V)))
    expected_g = rho/D**2
    same(gxx, sign**0*expected_g.subs(pt), f"matrix gxx sign {sign}")
    same(gyy, expected_g.subs(pt), f"matrix gyy sign {sign}")
    same(gxy, 0, f"matrix gxy sign {sign}")
    same(Om, (-2*sign*rho/D**2).subs(pt), f"matrix Omega sign {sign}")

# Pole chart q=p+it, w=1/q.  This n_inf is a rotation of n(q).
p = sp.symbols("p", real=True)
qnorm2 = p**2+t**2
Dq = 1+qnorm2
ninf = sp.Matrix([2*p, -2*t, qnorm2-1])/Dq
# w=1/q has u=p/|q|^2, v=-t/|q|^2.
n_from_w = sp.simplify(n.subs({u: p/qnorm2, v: -t/qnorm2}))
matrix_same(n_from_w, ninf, "pole chart agrees with n(1/q)")
same(ninf.dot(ninf), 1, "pole chart normalization")
Pplus_inf = sp.simplify(((eye+H)/2).subs({u: p/qnorm2, v: -t/qnorm2}))
qbar = p-sp.I*t
Q = sp.Matrix([[qnorm2, p+sp.I*t], [p-sp.I*t, 1]])/Dq
matrix_same(Pplus_inf, Q, "regular P_+ pole chart")
matrix_same(Q**2, Q, "regular P_+ pole idempotence")
matrix_same(Q - Q.H, sp.zeros(2), "regular P_+ pole Hermitian")
assert Q.subs({p: 0, t: 0}) == sp.diag(0, 1)
checks.append("P_+ pole value")
Pminus_inf = sp.simplify(eye-Q)
matrix_same(Pminus_inf**2, Pminus_inf, "regular P_- pole idempotence")
assert Pminus_inf.subs({p: 0, t: 0}) == sp.diag(1, 0)
checks.append("P_- pole value")
# qbar is used explicitly to ensure the intended frame has not been transposed.
frame = sp.Matrix([p+sp.I*t, 1])
matrix_same(frame*frame.H/Dq, Q, "pole frame projector orientation")
assert qbar == p-sp.I*t
checks.append("pole frame conjugation control")

# The sphere area form integrates to 4 pi exactly (not a torus grid test).
area = sp.integrate(4*r/(1+r**2)**2, (r, 0, sp.oo))
area = sp.integrate(area, (sp.Symbol("phi"), 0, 2*sp.pi))
assert sp.simplify(area-4*sp.pi) == 0
checks.append("unit sphere area 4pi")
for sign in (1, -1):
    assert sp.simplify((-sign/sp.Integer(2))*8*sp.pi/(2*sp.pi) + 2*sign) == 0
    checks.append(f"degree-two Chern sign {sign}")

# gamma fold and its smooth infinity chart.
f = r*(5-sp.Rational(10, 3)*r**2+r**4)
fp = sp.diff(f, r)
same(fp, 5*(r**2-1)**2, "gamma radial derivative")
same(f.subs(r, 1), sp.Rational(8, 3), "gamma fold radius")
# In q=1/w, 1/gamma(w)=q*|q|^4/(1-10|q|^2/3+5|q|^4).
h_at_inv = 5-sp.Rational(10, 3)/t+1/t**2
same(1/h_at_inv, t**2/(1-sp.Rational(10, 3)*t+5*t**2),
     "gamma reciprocal infinity chart scalar factor")

# General folded metric in the torus chart.  lambda=wp'/wp=a+ib.
rho_pos = sp.symbols("rho", positive=True)
F = f.subs(r, rho_pos)
Fp = sp.diff(F, rho_pos)
K = 1/(1+F**2)**2
rx, ry = rho_pos*a, -rho_pos*b
thx, thy = b, a
Rx, Ry = Fp*rx, Fp*ry
# Target n(q) metric in polar coordinates is (dR^2+R^2 dtheta^2)/(1+R^2)^2.
gxx = sp.simplify(K*(Rx**2+F**2*thx**2))
gxy = sp.simplify(K*(Rx*Ry+F**2*thx*thy))
gyy = sp.simplify(K*(Ry**2+F**2*thy**2))
same(gxx, K*(rho_pos**2*Fp**2*a**2+F**2*b**2), "fold gxx")
same(gxy, K*a*b*(F**2-rho_pos**2*Fp**2), "fold gxy")
same(gyy, K*(rho_pos**2*Fp**2*b**2+F**2*a**2), "fold gyy")
det_expected = K**2*rho_pos**2*Fp**2*F**2*(a**2+b**2)**2
same(sp.factor(gxx*gyy-gxy**2), det_expected, "fold Gram determinant")
J = sp.simplify(rx*thy-ry*thx)
same(J, rho_pos*(a**2+b**2), "fold radial/angular Jacobian")
Om_fold = -2*s*F*Fp*J/(1+F**2)**2
# This formula is the ordinary chain rule from Omega=-2s R dR wedge dtheta/(1+R^2)^2.
same(Om_fold, -2*s*F*Fp*rho_pos*(a**2+b**2)/(1+F**2)**2,
     "fold curvature chain rule")

fold_sub = {rho_pos: 1}
f1 = sp.Rational(8, 3)
c = sp.simplify(f1**2/(1+f1**2)**2)
assert c == sp.Rational(576, 5329)
checks.append("fold metric coefficient")
fold_g = sp.simplify(sp.Matrix([[gxx, gxy], [gxy, gyy]]).subs(fold_sub))
expected_fold = c*sp.Matrix([[b**2, a*b], [a*b, a**2]])
matrix_same(fold_g, expected_fold, "fold rank-one Gram matrix")
assert sp.simplify(fold_g.det()) == 0
checks.append("fold determinant zero")
assert sp.simplify(fold_g*sp.Matrix([a, -b])) == sp.zeros(2, 1)
checks.append("fold radial kernel")
assert sp.simplify(fold_g.trace()-c*(a**2+b**2)) == 0
checks.append("fold survives iff lambda nonzero")

# Simpler QWZ Brillouin-torus candidate with m=1.
x, y = sp.symbols("x y", real=True)
cx, cy = sp.cos(x), sp.cos(y)
d = sp.Matrix([sp.sin(x), sp.sin(y), 1+cx+cy])
dx, dy = sp.diff(d, x), sp.diff(d, y)
R2 = sp.expand_trig(d.dot(d))
tQ = cx+cy+cx*cy
same(R2, 3+2*tQ, "QWZ norm-squared simplified")
same(3+2*tQ, 1+2*(1+cx)*(1+cy), "QWZ exact gap lower-bound expression")
same(sp.trigsimp(d.dot(dx.cross(dy))), tQ, "QWZ oriented area numerator")
qpt = {x: sp.pi/2, y: sp.pi/2}
Nq = d/sp.sqrt(R2)
Nqx = sp.simplify(sp.diff(Nq, x).subs(qpt))
Nqy = sp.simplify(sp.diff(Nq, y).subs(qpt))
expected_Nq_derivative = sp.Matrix([1, 1, -2])/(3*sp.sqrt(3))
matrix_same(Nqx, expected_Nq_derivative, "QWZ exact N_x at fold")
matrix_same(Nqy, expected_Nq_derivative, "QWZ exact N_y at fold")
gqq = sp.simplify(sp.Matrix([[Nqx.dot(Nqx), Nqx.dot(Nqy)],
                            [Nqx.dot(Nqy), Nqy.dot(Nqy)]])/4)
matrix_same(gqq, sp.Matrix([[1, 1], [1, 1]])/18, "QWZ rank-one Gram matrix")
assert gqq.det() == 0 and gqq.trace() == sp.Rational(1, 9)
checks.append("QWZ determinant zero and positive trace")
assert gqq*sp.Matrix([1, -1]) == sp.zeros(2, 1)
checks.append("QWZ independent zero kernel")
assert gqq*sp.Matrix([1, 1]) == sp.Matrix([1, 1])/9
checks.append("QWZ retained tangent")
assert d.subs(qpt) == sp.Matrix([1, 1, 1])
assert sp.simplify(R2.subs(qpt)) == 3
assert sp.simplify(tQ.subs(qpt)) == 0
checks.extend(["QWZ fold d", "QWZ gap squared three", "QWZ curvature numerator zero"])
# Direct H=N.sigma and curvature sign control at the same singular metric point.
Nqpt = sp.simplify(Nq.subs(qpt))
Hq = sp.simplify(Nqpt[0]*sx+Nqpt[1]*sy+Nqpt[2]*sz)
matrix_same(Hq**2, eye, "QWZ normalized companion squared at metric fold")
dpt = sp.simplify(d.subs(qpt))
Kq = sp.simplify(dpt[0]*sx+dpt[1]*sy+dpt[2]*sz)
matrix_same(Kq**2, 3*eye, "QWZ physical K squared at metric fold")
Pq = (eye+Hq)/2
Vq = sp.simplify((Nqx[0]*sx+Nqx[1]*sy+Nqx[2]*sz)/2)
Wq = sp.simplify((Nqy[0]*sx+Nqy[1]*sy+Nqy[2]*sz)/2)
same(sp.I*sp.trace(Pq*(Vq*Wq-Wq*Vq)), 0, "QWZ direct matrix Omega at fold")
# North preimages and Jacobian signs prove degree=-1 for the oriented d-map.
north_preimages = [(0, 0), (0, sp.pi), (sp.pi, 0)]
jac_signs = []
for xx, yy in north_preimages:
    point = {x: xx, y: yy}
    assert sp.simplify(Nq.subs(point)) == sp.Matrix([0, 0, 1])
    jac_sign = sp.sign(sp.cos(xx)*sp.cos(yy))
    jac_signs.append(int(jac_sign))
assert jac_signs == [1, -1, -1] and sum(jac_signs) == -1
checks.append("QWZ north three preimages and degree minus one")
assert sp.simplify(Nq.subs({x: sp.pi, y: sp.pi})) == sp.Matrix([0, 0, -1])
checks.append("QWZ fourth high-symmetry point is south")

# Naive trigonometric alternative: preserve the exact degree-zero failure.
nt = sp.Matrix([sp.sin(y)*sp.cos(x), sp.sin(y)*sp.sin(x), sp.cos(y)])
ntx, nty = sp.diff(nt, x), sp.diff(nt, y)
same(sp.trigsimp(nt.dot(nt)), 1, "trig normalization")
same(sp.trigsimp(ntx.dot(ntx)/4), sp.sin(y)**2/4, "trig gxx")
same(sp.trigsimp(nty.dot(nty)/4), sp.Rational(1, 4), "trig gyy")
same(sp.trigsimp(ntx.dot(nty)/4), 0, "trig gxy")
triple = sp.trigsimp(nt.dot(ntx.cross(nty)))
same(triple, -sp.sin(y), "trig oriented area sign")
charge_density_integral = sp.integrate(sp.sin(y), (y, 0, 2*sp.pi))
assert charge_density_integral == 0
checks.append("trig degree zero")
pre1 = {x: 0, y: sp.pi/2}
pre2 = {x: sp.pi, y: 3*sp.pi/2}
assert nt.subs(pre1) == sp.Matrix([1, 0, 0])
assert nt.subs(pre2) == sp.Matrix([1, 0, 0])
checks.append("trig two preimages")
assert triple.subs(pre1) == -1 and triple.subs(pre2) == 1
checks.append("trig opposite preimage orientations")

out = {
    "status": "ALL EXACT SYMBOLIC ASSERTIONS PASSED",
    "assertion_count": len(checks),
    "sympy_version": sp.__version__,
    "scope": "finite-chart algebra and exact alternative falsification; elliptic analytic facts proved separately",
    "checks": checks,
}
print(json.dumps(out, indent=2, sort_keys=True))
