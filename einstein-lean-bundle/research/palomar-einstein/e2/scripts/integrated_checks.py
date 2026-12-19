#!/usr/bin/env python3
"""Independent plain-Python counterchecks for the integrated E2 layer.

These numerical checks are evidence for the printed numerical examples, not a
replacement for the Lean proofs or for primary-source facsimile inspection.
Only the Python standard library is required.
"""

import math

R = 8.31e7
light_speed = 3.0e10
spectral_beta = 4.866e-11

# Light-quanta section 2: retain the printed exponent and its numerical consequence.
def avogadro_from_alpha(alpha: float) -> float:
    return spectral_beta / alpha * 8.0 * math.pi * R / light_speed**3

n_printed = avogadro_from_alpha(6.10e-56)
n_candidate_repair = avogadro_from_alpha(6.10e-57)
assert math.isclose(n_printed, 6.17048625006e22, rel_tol=2e-12)
assert not math.isclose(n_printed, 6.17e23, rel_tol=1e-3)
assert math.isclose(n_candidate_repair, 6.17048625006e23, rel_tol=2e-12)
print(f"light section 2 printed alpha: N={n_printed:.12g}, inverse={1/n_printed:.12g} g")
print(f"light section 2 candidate alpha repair: N={n_candidate_repair:.12g}")

# Light-quanta section 8: the internally consistent voltage conversion is 10^-8.
nu = 1.03e15
charge = 9.6e3
stopping_potential = R * spectral_beta * nu / charge
assert math.isclose(stopping_potential * 1e-8, 4.3384951875, rel_tol=1e-13)
assert stopping_potential * 1e7 != 4.3
print(f"light section 8 Pi*10^-8={stopping_potential * 1e-8:.12g} V")
print(f"light section 8 literal printed Pi*10^7={stopping_potential * 1e7:.12g} (not 4.3 V)")

# The source normalizations differ by N in their frequency coefficients.
N, work, work_gram = 2.0, 0.25, 0.5
h_electron = (R / N) * spectral_beta
h_gram = R * spectral_beta
assert math.isclose(h_gram, N * h_electron, rel_tol=1e-15)
s1_electron = h_electron * 2.0 - work
s2_electron = h_electron * 1.0 - work
s1_gram = h_gram * 2.0 - work_gram
s2_gram = h_gram * 1.0 - work_gram
assert math.isclose(s1_electron - s2_electron, h_electron, rel_tol=1e-12, abs_tol=1e-15)
assert math.isclose(s1_gram - s2_gram, h_gram, rel_tol=1e-12, abs_tol=1e-15)
print("photoelectric slope checks: per-electron and gram-equivalent normalizations PASS")

# Brownian section 5: 0.001 mm is a diameter, so P is half of it in cm.
temperature = 290.15
viscosity = 1.35e-2
radius = 0.001 / 10.0 / 2.0
avogadro = 6.0e23
lambda_1 = math.sqrt(R * temperature / (3.0 * math.pi * viscosity * radius * avogadro))
lambda_60 = lambda_1 * math.sqrt(60.0)
assert abs(lambda_1 * 1e4 - 0.8) < 0.01
assert abs(lambda_60 * 1e4 - 6.0) < 0.2
assert math.isclose(3.0 * (2.0 * 0.7 * 2.5), 6.0 * 0.7 * 2.5, rel_tol=1e-15)
print(f"Brownian section 5 radius={radius:.12g} cm")
print(f"Brownian section 5 lambda(1 s)={lambda_1 * 1e4:.12g} micron; lambda(60 s)={lambda_60 * 1e4:.12g} micron")
print("three-coordinate second-moment arithmetic: 3*(2Dt)=6Dt PASS")

# Mass-energy: exact residual, its factored formula, and strict positivity away from zero.
for beta in (-0.75, -0.5, -0.125, 0.125, 0.5, 0.75):
    s = math.sqrt(1.0 - beta**2)
    residual = 1.0 / s - 1.0 - beta**2 / 2.0
    factored = beta**4 * (2.0 + s) / (2.0 * s * (1.0 + s)**2)
    assert residual > 0.0
    assert math.isclose(residual, factored, rel_tol=1e-12, abs_tol=1e-14)
    if beta == 0.5:
        print(f"mass-energy beta=1/2 residual={residual:.12g}, factored={factored:.12g}")
print("mass-energy exact residual positivity/formula checks: PASS")

# At v=0 the other mass-loss premises hold but the conclusion can fail.
K0 = K1 = m0 = m1 = v = 0.0
energy, V = 1.0, 1.0
assert K0 - K1 == energy * v**2 / (2.0 * V**2)
assert K0 == m0 * v**2 / 2.0 and K1 == m1 * v**2 / 2.0
assert m0 - m1 != energy / V**2
print("negative control: zero-speed mass-loss cancellation rejected PASS")
print("ALL E2 INTEGRATED NUMERICAL CHECKS PASSED")
