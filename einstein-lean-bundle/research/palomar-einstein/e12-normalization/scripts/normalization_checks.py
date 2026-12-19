#!/usr/bin/env python3
"""Independent exact checks for E12; no floating-point numerical evidence."""
from fractions import Fraction as F
from itertools import product
import math
import sympy as sp

Z, O = F(0), F(1)
I = (0, 1)

def make_gamma(entries):
    return {(a, b, c): F(entries.get((a, b, c), 0))
            for a, b, c in product(I, repeat=3)}

def torsion(G, lam, mu, nu):
    return G[lam, mu, nu] - G[lam, nu, mu]

def residual(G, sigma, mu, nu):
    # Upper-first Gamma; identity metric, dg = 0.
    return (-sum(G[tau, sigma, mu] * F(tau == nu) for tau in I)
            -sum(G[tau, sigma, nu] * F(mu == tau) for tau in I))

sym = make_gamma({(0, 0, 1): 1, (0, 1, 0): 1})
tor = make_gamma({(0, 0, 1): 1, (1, 0, 0): -1})
assert all(torsion(sym, *idx) == 0 for idx in product(I, repeat=3))
assert residual(sym, 0, 0, 1) == -1
assert residual(sym, 1, 0, 0) == -2
assert all(residual(tor, *idx) == 0 for idx in product(I, repeat=3))
assert torsion(tor, 0, 0, 1) == 1
# Upper-first <-> lower-lower-upper adapters are mutually inverse.
for G in (sym, tor):
    upper = {(lam, mu, nu): G[lam, mu, nu] for lam, mu, nu in product(I, repeat=3)}
    lower = {(mu, nu, lam): value for (lam, mu, nu), value in upper.items()}
    upper2 = {(lam, mu, nu): lower[mu, nu, lam] for lam, mu, nu in product(I, repeat=3)}
    assert upper == upper2
print('PASS independence: symmetric nonmetric residual[001]=-1 and [100]=-2')
print('PASS independence: torsioned metric-compatible residual all zero; torsion[001]=1')
print('PASS upper-first/lower-lower-upper reindex round trip')

# Off-diagonal metric and genuine symbolic coordinate derivatives.
x, y = sp.symbols('x y', real=True)
coords = (x, y)
g = sp.Matrix([[1, 2*x], [2*x, 1]])
D = 1 - 4*x**2
inv = sp.Matrix([[1/D, -2*x/D], [-2*x/D, 1/D]])
assert sp.simplify(g * inv - sp.eye(2)) == sp.zeros(2)
assert sp.simplify(inv * g - sp.eye(2)) == sp.zeros(2)

def first_kind(mu, nu, sigma, half=True):
    ans = (sp.diff(g[nu, sigma], coords[mu])
           + sp.diff(g[mu, sigma], coords[nu])
           - sp.diff(g[mu, nu], coords[sigma]))
    return sp.simplify(ans / 2 if half else ans)

def gamma(lam, mu, nu, half=True):
    return sp.simplify(sum(inv[lam, sigma] * first_kind(mu, nu, sigma, half)
                           for sigma in I))

Gamma = {(lam, mu, nu): gamma(lam, mu, nu)
         for lam, mu, nu in product(I, repeat=3)}
expected = {(a, b, c): sp.Integer(0) for a, b, c in product(I, repeat=3)}
expected[0, 0, 0] = -4*x/D
expected[1, 0, 0] = 2/D
for idx in product(I, repeat=3):
    assert sp.simplify(Gamma[idx] - expected[idx]) == 0, (idx, Gamma[idx])
print('PASS off-diagonal inverse: both matrix products are identity')
for idx in product(I, repeat=3):
    print('  Gamma^%d_%d%d =' % idx, Gamma[idx])

for sigma, mu, nu in product(I, repeat=3):
    value = sp.diff(g[mu, nu], coords[sigma])
    value -= sum(Gamma[tau, sigma, mu] * g[tau, nu] for tau in I)
    value -= sum(Gamma[tau, sigma, nu] * g[mu, tau] for tau in I)
    assert sp.simplify(value) == 0, (sigma, mu, nu, value)
print('PASS all 8 covariant metric residuals = 0 for the halved formula')
assert first_kind(0, 0, 1) == 2
assert first_kind(0, 0, 1, half=False) == 4
assert Gamma[1, 0, 0].subs(x, 0) == 2
assert gamma(1, 0, 0, half=False).subs(x, 0) == 4
print('PASS factor-two: [00,1]=2, not 4; at x=0, Gamma^1_00=2, not 4')

# Independent gamma counterexample at v=1/2.
v = sp.Rational(1, 2)
lgamma = 1 / sp.sqrt(1-v**2)
assert sp.simplify((sp.sqrt(1-v**2)*lgamma)**2 - 1) == 0
assert sp.simplify(1-v**2) == sp.Rational(3, 4)
print('PASS false gamma identity: left side is 1, false right side is 3/4')

# One-sided rectangular identity J^T H = I does not imply (HH^T)(JJ^T) = I.
J = sp.Matrix([[1], [0]])
H = sp.Matrix([[1], [0]])
assert J.T * H == sp.eye(1)
assert H*H.T*J*J.T == sp.diag(1, 0)
assert H*H.T*J*J.T != sp.eye(2)
print('PASS rectangular control: J^T H = I_1 but (HH^T)(JJ^T) = diag(1,0)')

# Lean's Real.sqrt is zero on nonpositive inputs; model exactly that convention.
def real_sqrt_nonpositive_zero(q):
    q = F(q)
    if q <= 0:
        return F(0)
    # No square root of a non-square positive rational is needed here.
    n, d = math.isqrt(q.numerator), math.isqrt(q.denominator)
    assert n*n == q.numerator and d*d == q.denominator
    return F(n, d)

p = F(1)
badD = -1/(6*p)
left_radicand = 2*badD*(-1)
right_time = F(-1)
right_factor = (-1)*(1/(3*p))
assert left_radicand == F(1, 3)
assert right_time < 0 and right_factor < 0
# Compare squared values to avoid selecting a numerical approximation of 1/sqrt(3).
assert left_radicand > 0 and real_sqrt_nonpositive_zero(right_time) == 0
assert real_sqrt_nonpositive_zero(right_factor) == 0
print('PASS unrestricted RMS control: t=-1 makes right side zero while left radicand=1/3')

# E9 source Ricci versus E10 contraction on the same constant-curvature fixture.
def delta(a, b):
    return F(a == b)

def constant_curvature(a, b, c, d):
    return delta(a, c)*delta(b, d)-delta(a, d)*delta(b, c)

def source_ricci(mu, nu):
    return sum(delta(alpha, lam)*constant_curvature(lam, mu, nu, alpha)
               for alpha in I for lam in I)

def contracted_ricci(mu, nu):
    return sum(delta(a, c)*constant_curvature(a, mu, c, nu)
               for a in I for c in I)

for mu, nu in product(I, repeat=2):
    assert contracted_ricci(mu, nu) == F(mu == nu)
    assert source_ricci(mu, nu) == -F(mu == nu)
assert source_ricci(0, 0) == -1 and contracted_ricci(0, 0) == 1
print('PASS curvature interface: sourceRicci=-contractedRicci; values at (0,0) are -1,+1')
print('ALL ASSERTIONS PASSED')
