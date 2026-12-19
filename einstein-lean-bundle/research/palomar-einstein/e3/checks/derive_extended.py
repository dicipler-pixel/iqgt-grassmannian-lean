#!/usr/bin/env python3
"""Exact independent algebra checks for the new E3 wrappers and controls."""
import sympy as s

m, c, q, grad, dt = s.symbols("m c q grad dt", real=True)
dx, dy, dz = s.symbols("dx dy dz", real=True)

# The static line element really supplies the Hamiltonian radicand.
qsq = (dx**2 + dy**2 + dz**2) / dt**2
line = -dx**2 - dy**2 - dz**2 + c**2 * dt**2
assert s.expand(line - (c**2 - qsq) * dt**2) == 0
print("interval/radicand residual:", s.expand(line - (c**2 - qsq) * dt**2))

# The exact Legendre calculation uses a regular positive radicand.
pos_c = s.symbols("pos_c", positive=True)
rad = s.symbols("rad", positive=True)
H = -m * s.sqrt(pos_c**2 - q**2)
dHdq = s.diff(H, q)
assert s.simplify(dHdq - m*q/s.sqrt(pos_c**2-q**2)) == 0
E = s.simplify(q*dHdq - H)
assert s.simplify(E - m*pos_c**2/s.sqrt(pos_c**2-q**2)) == 0
assert s.simplify(E.subs(q, 0) - m*pos_c) == 0
print("regular dH/dq:", dHdq)
print("Legendre E and E(q=0):", E, E.subs(q, 0))

# Force signs: c>0 yields -m*grad; c<0 yields +m*grad.
def force_at_rest(cvalue):
    expression = -m*cvalue*grad/s.sqrt(cvalue**2)
    return s.simplify(expression), expression
positive, _ = force_at_rest(1)
negative, raw_negative = force_at_rest(-1)
assert positive == -m*grad
assert negative == m*grad
print("rest force c=+1:", positive, "; c=-1:", negative)
# Keep the un-simplified negative expression visible as a guard against
# accidentally replacing sqrt(c^2) by c for arbitrary real c.
print("raw negative-c expression:", raw_negative)

# Exact finite counterexamples used by the Lean negative controls.
zero_inverse_product = s.diag(-1, -1, -1, 0) * s.diag(-1, -1, -1, 0)
assert zero_inverse_product != s.eye(4)
assert zero_inverse_product[3, 3] == 0
spatial_line = line.subs({c: 1, dx: 1, dy: 0, dz: 0, dt: 0})
assert spatial_line == -1
clock_at_bad_u = 1 * (1 + s.Rational(-2))
assert clock_at_bad_u == -1
print("c=0 inverse product (temporal entry):", zero_inverse_product[3, 3])
print("unit spatial interval:", spatial_line)
print("linear clock at u=-2:", clock_at_bad_u)

# The exact gap at u=1 is nonzero, independently of Lean's strict proof.
u = s.symbols("u", real=True)
gap = s.exp(u) - (1 + u)
assert s.series(gap, u, 0, 4).removeO() == u**2/2 + u**3/6
assert s.simplify(gap.subs(u, 1) - (s.E - 2)) == 0
assert s.N(gap.subs(u, 1)) > 0
print("exp gap series and gap(1):", s.series(gap, u, 0, 4), s.E - 2)
print("ALL EXTENDED EXACT CHECKS PASSED")
