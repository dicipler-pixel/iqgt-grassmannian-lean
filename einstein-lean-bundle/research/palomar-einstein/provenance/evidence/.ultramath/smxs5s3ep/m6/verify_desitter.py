"""Independent component calculation for the static Einstein and de Sitter cylinders."""
import sympy as s

H, t, chi, theta, phi = s.symbols('H t chi theta phi', real=True, positive=True)
coords = (t, chi, theta, phi)
unit_chi = [1, s.sin(chi)**2, s.sin(chi)**2*s.sin(theta)**2]

def source_ricci(scale):
    # g = diag(1,-a^2,-a^2 sin(chi)^2,-a^2 sin(chi)^2 sin(theta)^2).
    g = [1] + [-scale**2*v for v in unit_chi]
    gi = [1/v for v in g]
    def Gamma(a,b,c):
        # Lower b,c; upper a.  Formula is valid for the diagonal chart.
        return s.simplify(gi[a]/2*(
            (s.diff(g[a], coords[b]) if a == c else 0) +
            (s.diff(g[a], coords[c]) if a == b else 0) -
            (s.diff(g[b], coords[a]) if b == c else 0)))
    Gm = [[[Gamma(a,b,c) for c in range(4)] for b in range(4)] for a in range(4)]
    def standardR(b,d):
        # Same sign as standardRicciZero in the Lean artifact.
        return s.simplify(
            sum(s.diff(Gm[a][b][d],coords[a]) for a in range(4)) -
            sum(s.diff(Gm[a][b][a],coords[d]) for a in range(4)) +
            sum(Gm[a][a][e]*Gm[e][b][d] for a in range(4) for e in range(4)) -
            sum(Gm[a][d][e]*Gm[e][b][a] for a in range(4) for e in range(4)))
    R = [[standardR(b,d) for d in range(4)] for b in range(4)]
    return g, [[s.simplify(-R[b][d]) for d in range(4)] for b in range(4)]

# de Sitter, including all off-diagonal components.
a = s.cosh(H*t)/H
g,G = source_ricci(a)
for b in range(4):
  for d in range(4):
    expected = 3*H**2*g[b] if b == d else 0
    difference = s.simplify(s.expand_trig(s.trigsimp(G[b][d]-expected)))
    assert difference == 0, (b,d,G[b][d],expected,difference)
print('PASS de Sitter: source G=-R = 3 H^2 g for all 16 components; lambda=3 H^2, T=0')

# Static S^3 cylinder: scale R is constant, and 2/R^2 replaces 3H^2 in space.
R = s.symbols('R', positive=True)
g,G = source_ricci(R)
assert G[0][0] == 0
for b in range(1,4):
  for d in range(4):
    expected = 2/R**2*g[b] if b == d else 0
    assert s.simplify(G[b][d]-expected) == 0, (b,d,G[b][d],expected)
for d in range(1,4):
  assert G[0][d] == 0
print('PASS Einstein static cylinder: G_44=0 and G_ij=2 R^(-2) g_ij')
print('Thus (13a) gives lambda=kappa*rho/2=R^(-2) in both independent components')
