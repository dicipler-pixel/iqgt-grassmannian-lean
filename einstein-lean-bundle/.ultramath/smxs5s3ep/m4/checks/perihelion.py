#!/usr/bin/env python3
"""Independent checks of Einstein's 18 November 1915 equations (11)--(14).

The numerical integral tests the coefficient in the unnumbered displays on
p. 838. It is a check of asymptotic algebra, not a substitute for the proof
in REPORT.md. The substitution

  x = (u+v)/2 + (v-u)/2 sin(theta)

removes the inverse-square-root endpoint singularities.
"""
from __future__ import annotations

import math
import mpmath as mp

mp.mp.dps = 50
PI = mp.pi


def half_angle(alpha: mp.mpf, u: mp.mpf, v: mp.mpf, restored: bool) -> mp.mpf:
    """Return the literal p. 838 expression or its corrected version.

    `restored=True` inserts the factor 1/2 required by the cubic's root sum.
    `restored=False` retains the missing-1/2 journal prefactor literally.
    """
    midpoint = (u + v) / 2
    halfwidth = (v - u) / 2
    prefactor = 1 + (alpha if not restored else alpha / 2) * (u + v)

    def integrand(theta: mp.mpf) -> mp.mpf:
        x = midpoint + halfwidth * mp.sin(theta)
        return 1 / mp.sqrt(1 - alpha * x)

    integral = mp.quad(integrand, [-PI / 2, 0, PI / 2])
    return prefactor * integral


def coefficient_check() -> None:
    print("Coefficient of alpha*(alpha1+alpha2) in phi/pi - 1")
    print("expected: restored=3/4, literal journal intermediate=5/4")
    u, v = mp.mpf("0.5"), mp.mpf("1.5")
    for text in ["1e-2", "1e-3", "1e-4", "1e-5"]:
        alpha = mp.mpf(text)
        values = []
        for restored in [True, False]:
            phi = half_angle(alpha, u, v, restored)
            values.append((phi / PI - 1) / (alpha * (u + v)))
        print(f"alpha={text}: restored={mp.nstr(values[0], 16)}, "
              f"literal={mp.nstr(values[1], 16)}")


def mercury_check() -> None:
    # Modern rounded SI inputs, used only to check the algebra and magnitude.
    G = 6.67430e-11
    M = 1.98847e30
    a = 57_909_050_000.0
    e = 0.205630
    c = 299_792_458.0
    sidereal_year = 365.256363004 * 86_400
    century = 100 * sidereal_year

    alpha = 2 * G * M / c**2
    # Enforce Kepler's third law, which is exactly the step from (13) to (14).
    period = 2 * math.pi * math.sqrt(a**3 / (G * M))
    epsilon = 3 * math.pi * alpha / (a * (1 - e**2))
    per_century_eq13 = epsilon * (century / period) * 206_264.80624709636

    epsilon_eq14 = 24 * math.pi**3 * a**2 / (
        period**2 * c**2 * (1 - e**2))
    per_century_eq14 = epsilon_eq14 * (century / period) * 206_264.80624709636

    print("\nMercury magnitude check with the modern rounded inputs above")
    print(f"alpha = 2GM/c^2 = {alpha:.12f} m")
    print(f"Eq. (13): {per_century_eq13:.9f} arcsec/century")
    print(f"Eq. (14): {per_century_eq14:.9f} arcsec/century")
    print(f"Eq. (13)/(14) relative difference: "
          f"{(per_century_eq13 / per_century_eq14 - 1):.3e}")
    print("These are not Einstein's historical input data; his printed result "
          "is 43 arcsec/century.")


if __name__ == "__main__":
    coefficient_check()
    mercury_check()
