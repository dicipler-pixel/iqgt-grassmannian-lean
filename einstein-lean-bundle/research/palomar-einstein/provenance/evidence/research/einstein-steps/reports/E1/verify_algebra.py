#!/usr/bin/env python3
"""Independent symbolic checks for E1; no import of the Lean development."""
import sympy as s

# Full bilinear boost invariant for arbitrary scale g.
t, x, y, z, T, X, Y, Z, g, v = s.symbols("t x y z T X Y Z g v", real=True)

def bt(t, x): return g * (t - v * x)
def bx(t, x): return g * (x - v * t)
def form(a, b): return a[0]*b[0] - a[1]*b[1] - a[2]*b[2] - a[3]*b[3]

a = (t, x, y, z)
b = (T, X, Y, Z)
ba = (bt(t, x), bx(t, x), y, z)
bb = (bt(T, X), bx(T, X), Y, Z)
difference = s.expand(form(ba, bb) - form(a, b))
expected = (g**2 * (1-v**2) - 1) * (t*T-x*X)
assert s.expand(difference-expected) == 0
print("boost residual = (g^2*(1-v^2)-1)*(t*T-x*X): OK")

# Exact refutation of the seed's gamma identity at v=1/2.
half = s.Rational(1, 2)
root = s.sqrt(1-half**2)
gamma = 1/root
assert s.simplify((root*gamma)**2 - (1-half**2)) == s.Rational(1, 4)
print("seed identity at v=1/2: left=1, right=3/4, discrepancy=1/4")
assert s.simplify(gamma**2*(1-half**2)) == 1
print("correct gamma identity at v=1/2: gamma^2*(1-v^2)=1")

# Exact moving-origin clock rate in normalized units.
# General identity gamma*(1-v^2) = sqrt(1-v^2), checked after multiplying by sqrt.
ss = s.symbols("ss", positive=True)  # ss = sqrt(1-v^2)
assert s.simplify((1/ss)*ss**2-ss) == 0
print("clock derivation: gamma*(1-v^2)*t = sqrt(1-v^2)*t")

# Two-dimensional velocity transformation, normalized V=1.
w, alpha = s.symbols("w alpha", real=True)
c, q = s.cos(alpha), s.sin(alpha)
D = 1+v*w*c
Ux = (v+w*c)/D
Uy = s.sqrt(1-v**2)*(w*q)/D
N = v**2+w**2+2*v*w*c-(v*w*q)**2
residual = s.expand(D**2*(Ux**2+Uy**2)-N)
residual = s.expand(residual).subs(c**2, 1-q**2)
assert s.simplify(residual) == 0
print("D^2*(Ux^2+Uy^2) = N with D=1+v*w*cos(alpha): OK")

# Facsimile versus Wikisource transcription of p. 906.
# The published facsimile has cos in the outer denominator and is correct.
# Only the Wikisource transcription has sin and is refuted by this check.
v0 = w0 = s.Rational(1, 2)
a0 = s.pi/2
N0 = s.simplify(N.subs({v:v0, w:w0, alpha:a0}))
true_sq = s.simplify(N0/(1+v0*w0*s.cos(a0))**2)
facsimile_speed = s.sqrt(N0)/(1+v0*w0*s.cos(a0))
transcription_speed = s.sqrt(N0)/(1+v0*w0*s.sin(a0))
assert N0 == s.Rational(7, 16)
assert true_sq == s.Rational(7, 16)
assert s.simplify(facsimile_speed-s.sqrt(7)/4) == 0
assert s.simplify(transcription_speed-s.sqrt(7)/5) == 0
print("p906 facsimile/correct formula: U^2=7/16, U=sqrt(7)/4")
print("p906 transcription-only counterexample: U=sqrt(7)/5, U^2=7/25")

# Sublight closure factors and light-speed fixed point.
w = s.symbols("w", real=True)
u = (v+w)/(1+v*w)
assert s.simplify(1-u-(1-v)*(1-w)/(1+v*w)) == 0
assert s.simplify(1+u-(1+v)*(1+w)/(1+v*w)) == 0
assert s.simplify(u.subs(v, 1)) == 1
print("velocity closure factors and addVelocity(1,w)=1: OK")
print("ALL INDEPENDENT SYMBOLIC CHECKS PASSED")
