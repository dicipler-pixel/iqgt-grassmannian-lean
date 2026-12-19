"""Independent cgs counterchecks for E2 (run: python3 scripts/numeric_checks.py)."""
import math

R = 8.31e7                    # erg mol^-1 K^-1, also reproduces Brownian example
L = 3e10                      # cm s^-1
alpha_printed = 6.10e-56
alpha_repair = 6.10e-57
beta = 4.866e-11

for alpha, label in [(alpha_printed, "printed"), (alpha_repair, "exponent-repaired")]:
    N = beta / alpha * 8 * math.pi * R / L**3
    print(f"light §2 {label}: N={N:.12g}, 1/N={1/N:.12g} g")

nu = 1.03e15
E = 9.6e3
Pi = R * beta * nu / E
print(f"light §8: Pi={Pi:.12g}, Pi*1e-8={Pi * 1e-8:.12g} V")
print(f"light §8: printed Pi*1e7={Pi * 1e7:.12g} (not 4.3 V)")

T = 290.15
k = 1.35e-2
P = 0.001 / 10 / 2             # 0.001 mm diameter -> radius in cm
N_brown = 6e23
lam = math.sqrt(R * T / (3 * math.pi * k * P * N_brown))
print(f"Brownian §5: radius={P:.12g} cm, lambda(1 s)={lam * 1e4:.12g} micron")
print(f"Brownian §5: lambda(60 s)={lam * math.sqrt(60) * 1e4:.12g} micron")

nu_air = L / 1.9e-5
J = R * beta * nu_air
print(f"light §9: R*beta*nu={J:.12g} erg/gram-equivalent; Stark bound=9.6e12")

beta_half = 0.5
gamma = 1 / math.sqrt(1 - beta_half**2)
s = math.sqrt(1 - beta_half**2)
residual = gamma - 1 - beta_half**2 / 2
residual_formula = beta_half**4 * (2 + s) / (2 * s * (1 + s)**2)
print(f"mass-energy beta=1/2: gamma-1={gamma - 1:.12g}, truncated={beta_half**2 / 2:.12g}")
print(f"mass-energy residual={residual:.12g}, beta^4 formula={residual_formula:.12g}")

assert abs(N) > 0
assert abs(Pi * 1e-8 - 4.3) < 0.05
assert abs(lam * 1e4 - 0.8) < 0.01
assert abs(lam * math.sqrt(60) * 1e4 - 6.0) < 0.2
assert abs(J - 6.4e12) / 6.4e12 < 0.01
assert abs(residual - residual_formula) < 1e-14
