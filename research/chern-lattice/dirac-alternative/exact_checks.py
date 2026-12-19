#!/usr/bin/env python3
"""Exact chart-level checks for the CP1/Dirac elliptic construction.

These are finite algebraic checks, not a computation of Weierstrass periodicity
or a numerical replacement for the degree proof in REPORT.md.
"""
import sympy as sp

checks = 0

def check_zero(expr, label):
    global checks
    value = sp.simplify(expr)
    if value != 0:
        raise AssertionError(f"{label}: {value}")
    checks += 1
    print(f"PASS {checks:02d}: {label}")

def check_matrix_zero(expr, label):
    global checks
    value = expr.applyfunc(sp.simplify)
    if value != sp.zeros(*value.shape):
        raise AssertionError(f"{label}: {value}")
    checks += 1
    print(f"PASS {checks:02d}: {label}")

def check_equal(a, b, label):
    check_zero(a - b, label)

I2 = sp.eye(2)
u, v, a, b = sp.symbols("u v a b", real=True)
w = u + sp.I*v
p = a + sp.I*b
rw2 = u**2 + v**2
rp2 = a**2 + b**2
Nw = 1 + rw2
Np = 1 + rp2
Hw = sp.Matrix([[1-rw2, 2*(u-sp.I*v)],
                [2*(u+sp.I*v), rw2-1]]) / Nw
Hp = sp.Matrix([[rp2-1, 2*(a+sp.I*b)],
                [2*(a-sp.I*b), 1-rp2]]) / Np

for name, H, r2, N, z in [("finite", Hw, rw2, Nw, w),
                           ("pole", Hp, rp2, Np, p)]:
    check_matrix_zero(H - H.conjugate().T, f"{name}: H is Hermitian")
    check_matrix_zero(H*H - I2, f"{name}: H^2=I")
    check_equal(sp.trace(H), 0, f"{name}: tr H=0")
    ev = H.eigenvals()
    assert ev == {1: 1, -1: 1}, (name, ev)
    checks += 1
    print(f"PASS {checks:02d}: {name}: eigenvalues +/-1 and exact gap 2")
    Pp = (I2 + H)/2
    Pm = (I2 - H)/2
    check_matrix_zero(Pp*Pp-Pp, f"{name}: P_+ idempotent")
    check_matrix_zero(Pm*Pm-Pm, f"{name}: P_- idempotent")
    check_matrix_zero(Pp*Pm, f"{name}: selected bands orthogonal")
    check_matrix_zero(Pp+Pm-I2, f"{name}: band completion")
    check_equal(sp.trace(Pp), 1, f"{name}: rank P_+=1")
    check_equal(sp.trace(Pm), 1, f"{name}: rank P_-=1")

Pw = (I2+Hw)/2
# The two chart formulas agree exactly on w=1/p.
for label, A in [("H", Hw), ("P_+", Pw), ("P_-", I2-Pw)]:
    overlap = A.subs({u: a/rp2, v: -b/rp2}, simultaneous=True)
    target = {"H": Hp, "P_+": (I2+Hp)/2, "P_-": (I2-Hp)/2}[label]
    check_matrix_zero(overlap-target, f"overlap w=1/p: {label} chart agreement")

# Explicit line frames and projectors, including the pole chart.
psiw_p = sp.Matrix([1, w])/sp.sqrt(Nw)
psiw_m = sp.Matrix([-(u-sp.I*v), 1])/sp.sqrt(Nw)
psip_p = sp.Matrix([p, 1])/sp.sqrt(Np)
psip_m = sp.Matrix([1, -(a-sp.I*b)])/sp.sqrt(Np)
for name, H, psi, sg, N in [("finite +", Hw, psiw_p, 1, Nw),
                             ("finite -", Hw, psiw_m, -1, Nw),
                             ("pole +", Hp, psip_p, 1, Np),
                             ("pole -", Hp, psip_m, -1, Np)]:
    check_equal((psi.conjugate().T*psi)[0], 1, f"{name}: normalized frame")
    check_matrix_zero(H*psi-sg*psi, f"{name}: frame eigenvalue {sg:+d}")

check_equal((2*u)**2+(2*v)**2+(1-rw2)**2, Nw**2,
            "finite: Dirac norm identity, with no unproved normalization")
check_equal((2*a)**2+(-2*b)**2+(rp2-1)**2, Np**2,
            "pole: Dirac norm identity")
# h(1/p)=h_p/|p|^2 and N(1/p)=N_p/|p|^2 components.
for old, new, label in [(2*u, 2*a/rp2, "h_x covariance"),
                        (2*v, -2*b/rp2, "h_y covariance"),
                        (1-rw2, (rp2-1)/rp2, "h_z covariance"),
                        (Nw, Np/rp2, "norm covariance")]:
    transformed = old.subs({u: a/rp2, v: -b/rp2}, simultaneous=True)
    check_equal(transformed, new, label)

# QGT convention: Q_{mu nu}=tr(P d_mu P d_nu P), Omega=-2 Im Q.
def qgt_data(P, x, y):
    Px, Py = sp.diff(P, x), sp.diff(P, y)
    Q = sp.Matrix([[sp.trace(P*Px*Px), sp.trace(P*Px*Py)],
                   [sp.trace(P*Py*Px), sp.trace(P*Py*Py)]])
    return Q.applyfunc(sp.simplify)

R = sp.symbols("R", positive=True)
for sg in [1, -1]:
    Qexpected = sp.Matrix([[1, sg*sp.I], [-sg*sp.I, 1]])/R**2
    for name, P, N in [("finite", (I2+sg*Hw)/2, Nw),
                       ("pole", (I2+sg*Hp)/2, Np)]:
        Q = qgt_data(P, *( (u,v) if name == "finite" else (a,b) ))
        expected = Qexpected.subs(R, N)
        check_matrix_zero(Q-expected, f"QGT {name}, s={sg:+d}: Q matrix")
        detg = sp.det(Q.applyfunc(lambda z: sp.re(z)))
        Omega = -2*sp.im(Q[0,1])
        check_equal(detg, 1/N**4, f"QGT {name}, s={sg:+d}: det g")
        check_equal(Omega, -2*sg/N**2, f"QGT {name}, s={sg:+d}: signed curvature")
        check_equal(Omega**2-4*detg, 0,
                    f"QGT {name}, s={sg:+d}: |Omega|=2 sqrt(det g)")

# Holomorphic pullback from w=u+iv with dw/dz=A+iB.
A, B = sp.symbols("A B", real=True)
J = sp.Matrix([[A, -B], [B, A]])
for sg in [1, -1]:
    Q = sp.Matrix([[1, sg*sp.I], [-sg*sp.I, 1]])/R**2
    check_matrix_zero(J.T*Q*J-(A**2+B**2)*Q,
                      f"holomorphic QGT pullback, s={sg:+d}")
    check_matrix_zero((J.T*Q*J).subs({A:0,B:0}),
                      f"zero derivative implies actual zero QGT, s={sg:+d}")

# Positive sphere area fixes orientation and illustrates the sign convention.
r = sp.symbols("r", positive=True)
area = sp.integrate(8*sp.pi*r/(1+r**2)**2, (r, 0, sp.oo))
check_equal(area, 4*sp.pi, "round sphere chart area integral = 4*pi")

# A finite-chart normalized eigenvector has no limit at the pole.  Its ray does.
t = sp.symbols("t", positive=True)
path_real = sp.Matrix([1, t])/sp.sqrt(1+t**2)
path_imag = sp.Matrix([1, sp.I*t])/sp.sqrt(1+t**2)
lim_real = path_real.applyfunc(lambda z: sp.limit(z, t, sp.oo))
lim_imag = path_imag.applyfunc(lambda z: sp.limit(z, t, sp.oo))
assert lim_real == sp.Matrix([0,1])
assert lim_imag == sp.Matrix([0,sp.I])
assert lim_real != lim_imag
checks += 1
print(f"PASS {checks:02d}: normalized finite-chart frame has direction-dependent pole limits")
P_real = Pw.subs({u:t,v:0}).applyfunc(lambda z: sp.limit(z,t,sp.oo))
P_imag = Pw.subs({u:0,v:t}).applyfunc(lambda z: sp.limit(z,t,sp.oo))
check_matrix_zero(P_real-sp.diag(0,1), "real path: projector extends to south line")
check_matrix_zero(P_imag-sp.diag(0,1), "imaginary path: same limiting projector")

# The previous radial fold is regular in the pole-to-pole chart.
def fold(z):
    return z*(5-sp.Rational(10,3)*z*sp.conjugate(z)+(z*sp.conjugate(z))**2)
eta_expected = p*(p*sp.conjugate(p))**2 / (1-sp.Rational(10,3)*p*sp.conjugate(p)
                                         +5*(p*sp.conjugate(p))**2)
check_equal(1/fold(1/p), eta_expected,
            "fold: eta=1/gamma(1/p) is the claimed smooth pole chart")
f = r*(5-sp.Rational(10,3)*r**2+r**4)
check_equal(sp.diff(f,r).subs(r,1), 0, "fold: radial derivative vanishes at |w|=1")
check_equal(f.subs(r,1), sp.Rational(8,3), "fold: f(1)=8/3")
check_equal(((f/r)**2/(1+f**2)**2).subs(r,1), sp.Rational(576,5329),
            "fold: nonzero angular metric eigenvalue per |wp'|^2")

# Arithmetic at the explicit lemniscatic witness wp=1, wp'=-sqrt(3).
Hwitness = Hw.subs({u: sp.Rational(8,3), v: 0})
check_matrix_zero(Hwitness-sp.Matrix([[-55,48],[48,55]])/73,
                  "lemniscatic folded witness: H matrix")
check_equal(4*(1)**3-1, 3, "lemniscatic ODE: |wp'|^2 at wp=1")
angular_derivative_sq = (sp.sqrt(3)*sp.Rational(8,3))**2
check_equal(angular_derivative_sq/(1+sp.Rational(64,9))**2,
            sp.Rational(1728,5329),
            "lemniscatic folded witness: nonzero g_yy")
radial_derivative = sp.diff(fold(w), u).subs({u:1,v:0})
check_equal(radial_derivative, 0,
            "lemniscatic folded witness: direct radial derivative gives g_xx=0")

print(f"SUMMARY: {checks} exact symbolic assertions passed; no finite-grid evidence used")
