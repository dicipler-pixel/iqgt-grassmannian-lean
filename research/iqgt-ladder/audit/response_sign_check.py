#!/usr/bin/env python3
"""Exact first-order sign control for H(lambda)=H0-lambda D."""
import sympy as sp
lam, Delta = sp.symbols('lambda Delta', positive=True)
H = sp.Matrix([[0, -lam], [-lam, Delta]])
a = sp.Integer(1)  # <1|D|0> for D=sigma_x
energy = (Delta - sp.sqrt(Delta**2 + 4*lam**2))/2
# First row is -lambda*c1 = energy*c0, hence c1=-energy/lambda*c0.
ratio = sp.simplify(-energy/lam)
assert sp.series(ratio, lam, 0, 3).removeO() == a*lam/Delta
# The normalized eigenvector differs only at O(lambda^2), so its first-order
# component <1|partial_lambda 0> is +a/Delta, not minus.
exact_residual = sp.simplify(H * sp.Matrix([1, ratio]) - energy*sp.Matrix([1, ratio]))
assert all(sp.simplify(z) == 0 for z in exact_residual)
v = sp.Matrix([1, a*lam/Delta])
# No normalization is needed at first order since v is orthogonal to |0>.
residual = sp.simplify(H*v - sp.Matrix([0, 0]))
assert residual == sp.Matrix([-lam**2/Delta, 0])
print('PASS: <1|partial_lambda ground>|lambda=0 = +1/Delta for H=[[0,-lambda],[-lambda,Delta]]')
print('un-normalized first-order eigenvector:', sp.Matrix([1, a*lam/Delta]))
print('exact c1/c0 = -E_-(lambda)/lambda =', sp.series(ratio, lam, 0, 3))
