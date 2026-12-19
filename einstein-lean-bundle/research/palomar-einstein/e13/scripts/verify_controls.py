#!/usr/bin/env python3
"""Independent exact/symbolic checks for the new E13 controls."""
import sympy as s

# Wrong-curve-index control: identity metric, zero dg, u=xi=e0, eta=e1,
# d_eta=-e0, and only Gamma^0_{01}=1.
g = [[s.Integer(i == j) for j in range(2)] for i in range(2)]
dg = [[s.Integer(0) for _ in range(2)] for _ in range(2)]
Gamma = [[[s.Integer(0) for _ in range(2)] for _ in range(2)] for _ in range(2)]
Gamma[0][0][1] = s.Integer(1)
u = [s.Integer(1), s.Integer(0)]
xi, dxi = [s.Integer(1), s.Integer(0)], [s.Integer(0), s.Integer(0)]
eta, deta = [s.Integer(0), s.Integer(1)], [s.Integer(-1), s.Integer(0)]

def wrong_dg(i, j):
    return sum((sum(g[m][j] * Gamma[m][i][k] for m in range(2))
                + sum(g[i][m] * Gamma[m][j][k] for m in range(2))) * u[k]
               for k in range(2))

def correct_dg(i, j):
    return sum((sum(g[m][j] * Gamma[m][k][i] for m in range(2))
                + sum(g[i][m] * Gamma[m][k][j] for m in range(2))) * u[k]
               for k in range(2))

def parallel_rhs(v, i):
    return -sum(Gamma[i][j][l] * u[j] * v[l] for j in range(2) for l in range(2))

def inner_derivative():
    return sum(dg[i][j] * xi[i] * eta[j]
               + g[i][j] * dxi[i] * eta[j]
               + g[i][j] * xi[i] * deta[j]
               for i in range(2) for j in range(2))

assert all(dg[i][j] == wrong_dg(i, j) for i in range(2) for j in range(2))
correct_values = [correct_dg(i, j) for i in range(2) for j in range(2)]
assert any(dg[i][j] != correct_dg(i, j) for i in range(2) for j in range(2))
assert all(dxi[i] == parallel_rhs(xi, i) for i in range(2))
assert all(deta[i] == parallel_rhs(eta, i) for i in range(2))
residual = s.expand(inner_derivative())
assert residual == -1
print("wrong-curve-index compatibility residual:", [wrong_dg(i, j) for i in range(2) for j in range(2)])
print("correct-order required dg values (not all zero):", correct_values)
print("wrong-curve-index inner derivative:", residual)

# Nonconstant analytic fixture: diag(exp(2s),1), only Gamma^0_{00}=1,
# u=(1,0), xi=(exp(-s),c), eta=(exp(-s),d).
t, c, d = s.symbols("t c d", real=True)
metric00 = s.exp(2*t)
vector_xi = [s.exp(-t), c]
vector_eta = [s.exp(-t), d]
xi_derivative = [s.diff(x, t) for x in vector_xi]
eta_derivative = [s.diff(x, t) for x in vector_eta]
assert s.simplify(s.diff(metric00, t) - 2*metric00) == 0
assert s.simplify(xi_derivative[0] + vector_xi[0]) == 0
assert s.simplify(eta_derivative[0] + vector_eta[0]) == 0
assert xi_derivative[1] == 0 and eta_derivative[1] == 0
inner = s.expand(metric00 * vector_xi[0] * vector_eta[0] + c*d)
print("exponential fixture inner product:", inner)
print("exponential fixture inner derivative:", s.simplify(s.diff(inner, t)))
assert s.simplify(inner - (1 + c*d)) == 0
assert s.simplify(s.diff(inner, t)) == 0

# Ricci--Levi-Civita component-count arithmetic, kept separate from glyph data.
for n, expected in [(1, 0), (2, 1), (3, 6), (4, 20)]:
    value = s.Rational(n*n*(n*n-1), 12)
    print(f"curvature component count n={n}: {value}")
    assert value == expected
print("E13 symbolic controls: PASS")
