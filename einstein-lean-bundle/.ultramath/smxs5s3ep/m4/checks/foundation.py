#!/usr/bin/env python3
"""Independent checks of the 1916 §21--22 normalization formulas."""
import math
import sympy as sp

x, delta, alpha = sp.symbols("x delta alpha", positive=True)
I3 = sp.integrate((x**2 + delta**2)**sp.Rational(-3, 2), (x, -sp.oo, sp.oo))
Ix5 = sp.integrate(x**2 * (x**2 + delta**2)**sp.Rational(-5, 2),
                   (x, -sp.oo, sp.oo))
combination = sp.simplify(I3 + 3 * Ix5)
signed_bending = sp.simplify(-alpha * delta / 2 * combination)
print("I3 =", I3)
print("Ix5 =", Ix5)
print("I3 + 3*Ix5 =", combination)
print("-alpha*delta/2*(I3 + 3*Ix5) =", signed_bending)
assert sp.simplify(combination - 4 / delta**2) == 0
assert sp.simplify(signed_bending + 2 * alpha / delta) == 0

G = 6.67430e-11
c = 299_792_458.0
kappa = 8 * math.pi * G / c**2
print(f"kappa = 8*pi*G/c^2 = {kappa:.12e} (SI analogue of printed cgs 1.87e-27)")
arcsec = 206_264.80624709636
M_sun = 1.98847e30
R_sun = 695_700_000.0
alpha_sun = 2 * G * M_sun / c**2
B_sun = 2 * alpha_sun / R_sun
print(f"solar-limb 2*alpha/Delta = {B_sun * arcsec:.9f} arcsec")
M_jupiter = 1.89813e27
R_jupiter = 71_492_000.0
alpha_jupiter = 2 * G * M_jupiter / c**2
B_jupiter = 2 * alpha_jupiter / R_jupiter
print(f"Jupiter-limb 2*alpha/Delta = {B_jupiter * arcsec:.9f} arcsec")
print("Modern rounded constants; the 1916 paper prints 1.7 and 0.02 arcsec.")
