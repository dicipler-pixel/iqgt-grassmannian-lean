#!/usr/bin/env python3
"""Independent exact checks of the new E1 composition/domain statements."""
from fractions import Fraction as Q
import sympy as s

v, w, u, g = s.symbols('v w u g', real=True)
t, x, y, z = s.symbols('t x y z', real=True)
T, X, Y, Z = s.symbols('T X Y Z', real=True)
Gv, Gw = s.symbols('Gv Gw', nonzero=True)
D = 1 + v*w
add = (v + w)/D

# Rational identity behind sqrt_addVelocity and gamma composition.
residual = s.factor((1-add**2)*D**2 - (1-v**2)*(1-w**2))
assert residual == 0, residual
print('PASS: (1-add²)D²=(1-v²)(1-w²)')

# Cleared component identities for boostX_comp (transverse components are literal).
bt = Gv*((Gw*(t-w*x))-v*(Gw*(x-w*t)))
bx = Gv*((Gw*(x-w*t))-v*(Gw*(t-w*x)))
Gu = Gv*Gw*D
assert s.factor(bt-Gu*(t-add*x)) == 0
assert s.factor(bx-Gu*(x-add*t)) == 0
print('PASS: both cleared boost-composition components')

# Velocity associativity, without relying on a tactic's normalization.
left = (add+u)/(1+add*u)
right_add = (w+u)/(1+w*u)
right = (v+right_add)/(1+v*right_add)
assert s.factor(left-right) == 0
print('PASS: cleared velocity-associativity residual')

# Finite transverse blocks: transverse sums cancel; only normalization remains.
for n in range(6):
    aa = s.symbols(f'a0:{n}') if n else ()
    bb = s.symbols(f'b0:{n}') if n else ()
    trans = sum((ai*bi for ai, bi in zip(aa, bb)), 0)
    original = t*T-x*X-trans
    boosted = g*(t-v*x)*g*(T-v*X)-g*(x-v*t)*g*(X-v*T)-trans
    assert s.expand(boosted-original-(g**2*(1-v**2)-1)*(t*T-x*X)) == 0
print('PASS: finite-block residuals for transverse dimensions 0,...,5')

# Two-dimensional speed numerator and complementary square.
a = s.symbols('alpha', real=True)
c, q = s.cos(a), s.sin(a)
D = 1 + v*w*c
Ux = (v+w*c)/D
Uy = s.sqrt(1-v**2)*(w*q)/D
N = v**2+w**2+2*v*w*c-(v*w*q)**2
assert s.trigsimp(s.expand(D**2*(Ux**2+Uy**2)-N)) == 0
assert s.trigsimp(s.expand(D**2-N-(1-v**2)*(1-w**2))) == 0
print('PASS: speed numerator and D²-N=(1-v²)(1-w²)')

# Exact control fixtures.
vv, ww, aa = s.Rational(1,2), s.Integer(-4), s.Integer(0)
DD = (1+vv*(ww*s.cos(aa)))
NN = s.simplify(N.subs({v:vv,w:ww,a:aa}))
UXX = s.simplify(Ux.subs({v:vv,w:ww,a:aa}))
UYY = s.simplify(Uy.subs({v:vv,w:ww,a:aa}))
assert DD == -1 and NN == s.Rational(49,4)
assert UXX == s.Rational(7,2) and UYY == 0
assert s.sqrt(UXX**2+UYY**2) == s.Rational(7,2)
assert s.sqrt(NN)/DD == -s.Rational(7,2)
print('PASS: negative-denominator sqrt counterexample gives opposite signs')

# Unnormalized null control with a genuine transverse component.
def form(T0,X0,Y0,Z0): return T0**2-X0**2-Y0**2-Z0**2
assert form(2,0,2,0) == 0
assert form(4,0,2,0) == 12
assert s.Rational(1,2)-s.Rational(1,4) == s.Rational(1,4)
assert (s.Rational(1,2)-s.Rational(1,4))/(1-s.Rational(1,8)) == s.Rational(2,7)
print('PASS: null-control and signed-composition fixtures')
print('ALL EXTENDED SYMBOLIC CHECKS PASSED')
