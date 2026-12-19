"""Independent exact SymPy cross-check for the E8 polar fixture.

This complements, and does not replace, the genuine fderiv proofs in Polar.lean.
Coordinates are zero-based (r, theta), with r>0 for this symbolic domain.
"""
import sympy as s

r, theta = s.symbols("r theta", positive=True)
coords = (r, theta)
g = s.diag(1, r**2)
h = s.diag(1, r**-2)


def d_metric(mu, nu, sigma):
    return s.diff(g[mu, nu], coords[sigma])


def first(mu, nu, sigma):
    return s.simplify((d_metric(mu, sigma, nu) + d_metric(nu, sigma, mu)
                       - d_metric(mu, nu, sigma)) / 2)


def second(mu, nu, tau, inverse=h):
    return s.simplify(sum(inverse[tau, sigma] * first(mu, nu, sigma)
                          for sigma in range(2)))


def cov_metric(mu, nu, sigma):
    return s.simplify(d_metric(mu, nu, sigma)
                      - sum(second(sigma, mu, tau) * g[tau, nu] for tau in range(2))
                      - sum(second(sigma, nu, tau) * g[mu, tau] for tau in range(2)))


assert g * h - s.eye(2) == s.zeros(2)
assert first(0, 1, 1) == r
assert second(0, 1, 1) == 1 / r
assert first(1, 1, 0) == -r
assert second(1, 1, 0) == -r
assert first(0, 1, 0) == 0

for mu in range(2):
    for nu in range(2):
        for sigma in range(2):
            assert cov_metric(mu, nu, sigma) == 0, (mu, nu, sigma, cov_metric(mu, nu, sigma))
        assert first(mu, nu, 0) == first(nu, mu, 0)
        assert first(mu, nu, 1) == first(nu, mu, 1)
        for tau in range(2):
            assert second(mu, nu, tau) == second(nu, mu, tau)

# Focused falsification checks: wrong raising, a missing half, wrong sign,
# and the singular point excluded by the Lean hypothesis r != 0.
wrong_raise = second(0, 1, 1, g)
assert wrong_raise == r**3
assert wrong_raise.subs(r, 2) != second(0, 1, 1).subs(r, 2)
assert 2 * first(0, 1, 1) != first(0, 1, 1)
assert second(1, 1, 0).subs(r, 2) == -2
assert g.subs(r, 0).det() == 0

print("inverse: g*h = I")
print("[01,1] = r ; {01,1} = 1/r ; [11,0] = -r ; {11,0} = -r")
print("all 8 covariant metric components: zero; lower symmetry: passed")
print("wrong raising at r=2: g gives 8, inverse h gives 1/2")
print("dropped-half, wrong-sign, and singular-r=0 guards: passed")
print("ALL EXACT POLAR CROSS-CHECKS PASSED")
