#!/usr/bin/env python3
"""Independent component checks for the E11 conventions (SymPy, exact arithmetic)."""
import sympy as s

# Polar plane metric: coordinates (r, theta), g = diag(1, r^2).
r, v0, v1 = s.symbols('r v0 v1', nonzero=True)
g = s.diag(1, r**2)
h = g.inv()
x = (r, s.Symbol('theta'))
v = (v0, v1)
D = [[[s.diff(g[m, n], x[rho]) for n in range(2)] for m in range(2)]
     for rho in range(2)]

def lower(mu, nu, sigma):
    return (D[nu][mu][sigma] + D[mu][nu][sigma] - D[sigma][mu][nu]) / 2

def upper(mu, nu, tau):
    return s.simplify(sum(h[tau, sig] * lower(mu, nu, sig) for sig in range(2)))

print('POLAR METRIC g=diag(1,r^2), coordinates (r,theta)')
print('nonzero upper Christoffel symbols:')
for mu in range(2):
    for nu in range(2):
        for tau in range(2):
            value = s.simplify(upper(mu, nu, tau))
            if value != 0:
                print(f'  Gamma_upper[{mu}{nu},{tau}] = {value}')
a = (r*v1**2, -2*v0*v1/r)
# Geodesic residual in literal covariant (20d) orientation.
for sig in range(2):
    residual = sum(g[alpha, sig]*a[alpha] for alpha in range(2)) + sum(
        lower(mu, nu, sig)*v[mu]*v[nu] for mu in range(2) for nu in range(2))
    assert s.simplify(residual) == 0, (sig, residual)
speed = sum(g[m, n]*v[m]*v[n] for m in range(2) for n in range(2))
speed_dot = sum(s.diff(speed, x[rho])*v[rho] for rho in range(2)) + sum(
    s.diff(speed, v[k])*a[k] for k in range(2))
print('  covariant geodesic residuals = (0, 0)')
print('  d(v_r^2+r^2 v_theta^2)/ds =', s.simplify(speed_dot))
assert s.simplify(speed_dot) == 0

# Four-dimensional static diagonal metric with g_44 := g_33 = 1 + 2 phi.
phi = s.Function('phi')
x4 = s.symbols('x0 x1 x2 x3')
g4 = s.diag(-1, -1, -1, 1 + 2*phi(*x4[:3]))
h4 = g4.inv()
D4 = [[[s.diff(g4[m, n], x4[rho]) for n in range(4)] for m in range(4)]
      for rho in range(4)]

def lower4(mu, nu, sig):
    return (D4[nu][mu][sig] + D4[mu][nu][sig] - D4[sig][mu][nu]) / 2

print('STATIC 4D g=diag(-1,-1,-1,1+2 phi(x0,x1,x2)), exact inverse used')
for tau in range(3):
    curly = s.simplify(sum(h4[tau, sig]*lower4(3, 3, sig) for sig in range(4)))
    capital = s.simplify(-curly)
    expected = -s.diff(g4[3, 3], x4[tau])/2
    print(f'  curly44[{tau}] = {curly}; capital_Gamma44[{tau}] = {capital}')
    assert s.simplify(capital - expected) == 0
print('ALL EXACT COMPONENT CHECKS PASSED')
