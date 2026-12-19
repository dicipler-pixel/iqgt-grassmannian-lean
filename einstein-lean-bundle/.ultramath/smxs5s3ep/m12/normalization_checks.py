#!/usr/bin/env python3
"""Independent exact checks for E12; no floating-point numerical evidence."""
from fractions import Fraction as F
from itertools import product
import sympy as sp

Z, O = F(0), F(1)
I = (0, 1)

def make_gamma(entries):
    return {(a, b, c): F(entries.get((a, b, c), 0))
            for a, b, c in product(I, repeat=3)}

def torsion(G, lam, mu, nu):
    return G[lam, mu, nu] - G[lam, nu, mu]

def residual(G, sigma, mu, nu):
    # Identity metric, dg = 0; indices are (lambda; sigma, mu).
    return (-sum(G[tau, sigma, mu] * F(tau == nu) for tau in I)
            -sum(G[tau, sigma, nu] * F(mu == tau) for tau in I))

sym = make_gamma({(0, 0, 1): 1, (0, 1, 0): 1})
tor = make_gamma({(0, 0, 1): 1, (1, 0, 0): -1})
assert all(torsion(sym, *idx) == 0 for idx in product(I, repeat=3))
assert residual(sym, 0, 0, 1) == -1
assert all(residual(tor, *idx) == 0 for idx in product(I, repeat=3))
assert torsion(tor, 0, 0, 1) == 1
print('PASS symmetric nonmetric: all 8 torsions = 0; residual[0,0,1] = -1')
print('PASS torsioned metric: all 8 metric residuals = 0; torsion[0,0,1] = 1')
print('  symmetric residuals:', {idx: str(residual(sym, *idx))
                                for idx in product(I, repeat=3)
                                if residual(sym, *idx) != 0})
print('  torsioned torsions:', {idx: str(torsion(tor, *idx))
                               for idx in product(I, repeat=3)
                               if torsion(tor, *idx) != 0})

# Off-diagonal test. For real x, |2x| < 1 gives det(g) = 1-4x^2 > 0;
# with g_00 = 1 > 0, the metric is positive definite on that domain.
x, y = sp.symbols('x y', real=True)
coords = (x, y)
g = sp.Matrix([[1, 2*x], [2*x, 1]])
D = 1 - 4*x**2
inv = sp.Matrix([[1/D, -2*x/D], [-2*x/D, 1/D]])
assert sp.simplify(g * inv - sp.eye(2)) == sp.zeros(2)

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
print('PASS inverse: g * g^{-1} = I; positive definite when |2x| < 1')
print('PASS all second-kind coefficients:')
for idx in product(I, repeat=3):
    print('  Γ^%d_%d%d =' % idx, Gamma[idx])

# Metric compatibility, using exactly the same residual convention as Lean.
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
print('PASS factor-two: [00,1]=2, not 4; at x=0, Γ^1_00=2, not 4')
print('ALL ASSERTIONS PASSED')
