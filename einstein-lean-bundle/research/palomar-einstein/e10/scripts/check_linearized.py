#!/usr/bin/env python3
"""Independent exact-arithmetic convention check for Conservation.lean.

The all-covariant linearized Riemann convention is
R_abcd = (h_ad,bc + h_bc,ad - h_ac,bd - h_bd,ac)/2.
D_eabcd = R_abcd,e. The inverse/covariant background metric is the
constant 1916 signature diag(-1,-1,-1,+1). This is a test, not a substitute
for the formal proof.
"""
import sympy as sp

x = sp.symbols('x0:4', real=True)
zero = sp.Integer(0)

H = {
    (0, 0): x[0]**2*x[1]**2 + x[0]**3*x[2] + x[0]**2*x[1]*x[3],
    (0, 1): x[0]**2*x[2] + x[0]*x[1]*x[2] + x[0]*x[1]*x[2]*x[3],
    (0, 3): x[1]**2*x[3] + x[0]**3*x[3] + x[1]**2*x[3]**2,
    (1, 1): x[1]**2*x[2] + x[0]*x[1]**2*x[2]**2,
    (1, 2): x[0]**2*x[3] + x[1]**3*x[3],
    (2, 3): x[2]**2*x[3] + x[0]**3*x[2] + x[1]**3*x[3],
}

def h(a, b):
    return H.get((min(a, b), max(a, b)), zero)

eta = sp.diag(-1, -1, -1, 1)
assert list(eta.diagonal()) == [-1, -1, -1, 1]

R = {}
for a in range(4):
    for b in range(4):
        for c in range(4):
            for d in range(4):
                R[a,b,c,d] = sp.expand((
                    sp.diff(h(a,d), x[b], x[c]) + sp.diff(h(b,c), x[a], x[d])
                    - sp.diff(h(a,c), x[b], x[d]) - sp.diff(h(b,d), x[a], x[c])
                ) / 2)

for key, value in R.items():
    a,b,c,d = key
    assert sp.expand(value + R[b,a,c,d]) == 0, ('first antisymmetry', key)
    assert sp.expand(value + R[a,b,d,c]) == 0, ('last antisymmetry', key)

D = {}
for e in range(4):
    for key, value in R.items():
        D[(e,)+key] = sp.expand(sp.diff(value, x[e]))

bianchi_count = 0
for key, value in D.items():
    e,a,b,c,d = key
    cyclic = sp.expand(value + D[c,a,b,d,e] + D[d,a,b,e,c])
    assert cyclic == 0, ('second Bianchi', key, cyclic)
    bianchi_count += 1


def ricci_derivative(e, b, d):
    return sp.expand(sum(eta[a,c] * D[e,a,b,c,d]
                         for a in range(4) for c in range(4)))


def scalar_derivative(e):
    return sp.expand(sum(eta[b,d] * ricci_derivative(e,b,d)
                         for b in range(4) for d in range(4)))


def ricci_divergence(k):
    return sp.expand(sum(eta[b,c] * ricci_derivative(c,b,k)
                         for b in range(4) for c in range(4)))

for k in range(4):
    left = ricci_divergence(k)
    right = sp.expand(scalar_derivative(k) / 2)
    assert sp.expand(left-right) == 0, ('contracted Bianchi', k, left, right)
    divergence = sp.expand(sum(
        eta[e,j] * (ricci_derivative(e,j,k)
                    - sp.Rational(1,2) * eta[j,k] * scalar_derivative(e))
        for e in range(4) for j in range(4)))
    assert divergence == 0, ('Einstein divergence', k, divergence)

origin = {v: 0 for v in x}
nonzero_D = [(key, value.subs(origin)) for key, value in D.items()
             if value.subs(origin) != 0]
nonflat_metric_second_jets = [
    (key, sp.diff(h(*key), x[0], x[1])) for key in H
    if sp.diff(h(*key), x[0], x[1]) != 0
]
assert nonzero_D, 'vacuous test: no nonzero curvature derivative at origin'
assert nonflat_metric_second_jets
variable_D = [key for key, value in D.items() if value.free_symbols]
assert variable_D, 'test unexpectedly has only constant curvature derivative jets'

print('PASS exact symbolic linearized convention check')
print(f'1916 diagonal signature: {list(eta.diagonal())}')
print(f'Bianchi cyclic equations checked: {bianchi_count} (= 4^5)')
print('Ricci divergence = (1/2) scalar derivative: 4/4 components')
print('Einstein + constant-Lambda divergence: 4/4 components = 0')
print(f'Nonzero D components at normal point: {len(nonzero_D)}; first = {nonzero_D[0]}')
print(f'Coordinate-dependent D components: {len(variable_D)}')
