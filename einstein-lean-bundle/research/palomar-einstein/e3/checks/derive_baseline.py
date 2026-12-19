"""Independent SymPy checks for E3; no numerical approximation is used as a proof."""
import sympy as s

sigma, tau, v, gamma, xi, Phi, dx = s.symbols('sigma tau v gamma xi Phi dx', real=True)
c = s.symbols('c', positive=True)
m, q, xdot = s.symbols('m q xdot', real=True)

sol = s.solve(s.Eq(sigma - v*xi/c**2, tau), sigma)[0].subs(v, gamma*tau)
assert s.expand(sol - tau*(1 + gamma*xi/c**2)) == 0
print('1907 (30): sigma =', sol)
print('1907 (30a):', sol.subs(gamma*xi, Phi), 'using Phi=gamma*xi')

u = s.symbols('u', real=True)
series = s.series(s.exp(u) - (1 + u), u, 0, 4)
print('exp(u)-(1+u) =', series)
assert series.removeO() == u**2/s.Integer(2) + u**3/s.Integer(6)

H = -m*s.sqrt(c**2-q**2)
dHdc = s.diff(H, c)
assert s.simplify(dHdc.subs(q, 0) + m) == 0
print('Entwurf H =', H, '; dH/dc(q=0) =', dHdc.subs(q, 0))
force = dHdc.subs(c, c)  # cGradient multiplies this factor by the chain rule
print('force factor dH/dc =', force)

# Legendre energy for H(q): E=q dH/dq-H = m c^2/sqrt(c^2-q^2).
E = s.simplify(q*s.diff(H, q) - H)
assert s.simplify(E - m*c**2/s.sqrt(c**2-q**2)) == 0
expected = m*c + m*q**2/(2*c) + 3*m*q**4/(8*c**3)
assert s.series(E, q, 0, 6).removeO() == expected
print('Legendre E =', E)
print('slow motion E =', s.series(E, q, 0, 6), '; J_x = m*xdot/c + O(xdot^3/c^3)')

metric = s.diag(-1, -1, -1, c**2)
assert metric.det() == -c**2
assert metric.inv() == s.diag(-1, -1, -1, c**(-2))
v4 = s.Matrix(s.symbols('dx dy dz dt', real=True))
line = s.expand((v4.T*metric*v4)[0])
assert line == -(v4[0]**2)-v4[1]**2-v4[2]**2+c**2*v4[3]**2
print('Entwurf det(g) =', metric.det())
print('Entwurf g^(-1) =', metric.inv())
print('Entwurf ds^2 =', line)

ceff = c*(1 + Phi/c**2)
assert s.simplify(ceff - (c + Phi/c)) == 0
assert s.simplify(s.diff(ceff, Phi) - 1/c) == 0
print('1907 effective c =', ceff, '= c+Phi/c; dc_eff/dPhi =', s.diff(ceff, Phi))
print('ALL SYMBOLIC CHECKS PASSED')
