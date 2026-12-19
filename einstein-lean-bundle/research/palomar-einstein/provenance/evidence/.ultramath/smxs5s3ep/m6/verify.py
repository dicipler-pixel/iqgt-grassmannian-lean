import sympy as s

R = s.symbols('R', positive=True)
K = 1/R**2
x = s.symbols('x0:3', real=True)
delta = lambda i,j: int(i == j)
q = R**2 - sum(v**2 for v in x)
gamma = [[delta(i,j) + x[i]*x[j]/q for j in range(3)] for i in range(3)]
zero = {v: 0 for v in x}

# Second metric jet, independently differentiated from Einstein's printed (11).
for a,c,d,b in s.iterables if False else []:
    pass
for a in range(3):
  for c in range(3):
    for d in range(3):
      for b in range(3):
        actual = s.diff(gamma[a][c], x[d], x[b]).subs(zero)
        expected = K*(delta(d,a)*delta(b,c) + delta(d,c)*delta(b,a))
        assert s.simplify(actual - expected) == 0, (a,c,d,b,actual,expected)

# At the pole, gamma = delta, first derivatives and Gamma vanish.  The
# second-jet formula above therefore gives d Gamma directly.
def D(d,a,b,c):
  terms = []
  for ell in range(3):
    if ell != a:
      continue
    terms.extend([
      K*(delta(d,ell)*delta(b,c) + delta(d,c)*delta(b,ell)),
      K*(delta(d,ell)*delta(c,b) + delta(d,b)*delta(c,ell)),
      -K*(delta(d,b)*delta(ell,c) + delta(d,c)*delta(ell,b)),
    ])
  return s.simplify(sum(terms)/2)

for d,a,b,c in __import__('itertools').product(range(3), repeat=4):
  expected = K*delta(d,a)*delta(b,c)
  assert s.simplify(D(d,a,b,c) - expected) == 0, (d,a,b,c,D(d,a,b,c),expected)

for b,d in __import__('itertools').product(range(3), repeat=2):
  ricci = s.simplify(sum(D(a,a,b,d) for a in range(3)) - sum(D(d,a,b,a) for a in range(3)))
  assert s.simplify(ricci - 2*K*delta(b,d)) == 0

print('PASS: all 81 second metric-jet component identities')
print('PASS: all 81 Christoffel-derivative component identities')
print('PASS: standard Ricci R_bd = 2 K delta_bd; Einstein G=-R has scalar +6K for spatial inverse -delta')
