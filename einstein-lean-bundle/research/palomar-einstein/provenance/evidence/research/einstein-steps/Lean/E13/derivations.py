import sympy as s

c, w, k, l, t, x, X, y, z, beta, gamma, u, alpha, xx, yy = s.symbols(
    'c w k l t x X y z beta gamma u alpha xx yy', nonzero=True)

# Lorentz 1904, equations (3)--(5).  Here X is the fixed-axis coordinate
# and x=X-wt the coordinate already referred to moving axes in section 3.
kp = c/s.sqrt(c**2-w**2)
tp = l/k*t-k*l*w/c**2*x
xp = k*l*x
yp, zp = l*y, l*z
residual_lorentz = c**2*tp**2-xp**2-yp**2-zp**2 - l**2*(c**2*t**2-X**2-y**2-z**2)
residual_lorentz = residual_lorentz.subs(X, x+w*t).subs(k, kp)
print('Lorentz (3)-(5) interval residual =', s.simplify(s.expand(residual_lorentz)))

# Minkowski boost, normalized time coordinate u=ct.
up = gamma*(u-beta*x)
xp2 = gamma*(x-beta*u)
residual_minkowski = up**2-xp2**2-(u**2-x**2)
print('Minkowski boost residual =', s.factor(residual_minkowski))
residual_minkowski_normalized = s.simplify(
    s.factor(residual_minkowski).subs(gamma**2, 1/(1-beta**2)))
print('... after gamma^2(1-beta^2)=1 =', residual_minkowski_normalized)

# Riemann 1868 II.4, p.145: ds=lambda^{-1}sqrt(dx^2+dy^2),
# lambda=1+alpha*r^2/4.  For g=exp(2u)delta, K=-exp(-2u)*Laplacian(u).
lam = 1+alpha*(xx**2+yy**2)/4
u_conf = -s.log(lam)
K = s.simplify(-s.exp(-2*u_conf)*(s.diff(u_conf,xx,2)+s.diff(u_conf,yy,2)))
print('Riemann conformal-metric Gaussian curvature =', K)

# Independent direct calculation from Christoffel and Riemann components,
# with convention R^rho_{sigma mu nu} = d_mu Gamma^rho_{nu sigma}
#   - d_nu Gamma^rho_{mu sigma} + Gamma^rho_{mu lambda} Gamma^lambda_{nu sigma}
#   - Gamma^rho_{nu lambda} Gamma^lambda_{mu sigma}.
coords = [xx, yy]
uc = -s.log(lam)
g = [[s.exp(2*uc) if i == j else 0 for j in range(2)] for i in range(2)]
ginv = [[s.exp(-2*uc) if i == j else 0 for j in range(2)] for i in range(2)]
Gamma = [[[s.simplify(sum(ginv[k][m] * (
    s.diff(g[m][j], coords[i]) + s.diff(g[i][m], coords[j])
    - s.diff(g[i][j], coords[m])) for m in range(2)) / 2)
    for j in range(2)] for i in range(2)] for k in range(2)]
def R(rho, sigma, mu, nu):
    return s.simplify(
        s.diff(Gamma[rho][nu][sigma], coords[mu])
        - s.diff(Gamma[rho][mu][sigma], coords[nu])
        + sum(Gamma[rho][mu][m] * Gamma[m][nu][sigma]
              - Gamma[rho][nu][m] * Gamma[m][mu][sigma] for m in range(2)))
R1212 = s.simplify(g[0][0] * R(0, 1, 0, 1) + g[0][1] * R(1, 1, 0, 1))
detg = s.simplify(g[0][0] * g[1][1] - g[0][1] * g[1][0])
K_direct = s.simplify(R1212 / detg)
print('Direct R_1212 / det(g) =', K_direct)
print('Direct R_1212 =', s.factor(R1212))
assert K_direct == alpha

# Ricci--Levi-Civita 1900 I.6, p.142: N=n^2(n^2-1)/12.
n = s.symbols('n', integer=True, positive=True)
N = n**2*(n**2-1)/12
print('Independent Riemann components at n=1,2,3,4 =', [N.subs(n,j) for j in range(1,5)])

assert s.simplify(residual_lorentz) == 0
assert residual_minkowski_normalized == 0
assert K == alpha
