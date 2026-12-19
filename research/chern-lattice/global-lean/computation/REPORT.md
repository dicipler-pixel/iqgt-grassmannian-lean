# D6 — exact global adversarial checks

## Outcome and formal status

**PASS as an independent exact-computation direction, not as a new Lean degree
certificate.** `exact_global_adversary.py` passed **127 exact symbolic
assertions**. It independently checks the requested elementary model's two pole
fibres, signs, normalization, periodic formulas, gap conventions, chart defects,
and several exact counterexamples. A numerical solid-angle calculation is kept
in a separate, explicitly non-proof section.

No Lean file is introduced here, so there is no new `#print axioms` receipt to
report. These computations do not fill the missing formal regular-value/degree
bridge and do not construct Weierstrass $\wp$. The ordinary regular-value degree
theorem remains an explicitly identified external mathematical ingredient.

The run found **no contradiction in the accepted elementary formulas**.

## 1. Independent south-fibre degree check

For the one-parameter family

$$d_m=(\sin x,\sin y,m+\cos x+\cos y),$$

put $q=m+\cos x+\cos y$. At a nonsingular TRIM point, $d_m=(0,0,q)$ and the two
velocities are orthogonal to $d_m$. Direct symbolic differentiation of the
actual normalized map $n_m=d_m/|d_m|$ gives

$$D_xn_m=(\cos x/|q|,0,0),\qquad D_yn_m=(0,\cos y/|q|,0).$$

With the outward sphere orientation $q\cdot(u\times v)>0$, the oriented area
density there is $(\operatorname{sgn}q)\cos x\cos y/q^2$. Consequently the
local degree sign is

$$\operatorname{sgn}(q)\cos x\cos y.$$

For the requested mass $m=-1$, in the order
$(0,0),(\pi,0),(0,\pi),(\pi,\pi)$, the values $q$ are $1,-1,-1,-3$:

| Point | Target | Local sign |
|---|---:|:---:|
| $(0,0)$ | north | $+1$ |
| $(\pi,0)$ | south | $+1$ |
| $(0,\pi)$ | south | $+1$ |
| $(\pi,\pi)$ | south | $-1$ |

Thus north gives $+1$, while the independent south calculation gives
$(+1)+(+1)+(-1)=+1$. In particular, the south fibre has **three** preimages;
its unsigned cardinality is not the degree. At the unique north preimage the
normalized differential is the oriented identity.

These exact local calculations use the ordinary regular-value degree theorem
to convert signed fibre sums into degree. They do not formalize that theorem.

## 2. Negative controls and mass transplants

The same calculation was run independently at both pole fibres for four regular
masses:

| Mass | North signed sum | South signed sum | Ordinary degree |
|---:|---:|---:|---:|
| $-3$ | $0$ | $0$ | $0$ |
| $-1$ | $+1$ | $+1$ | $+1$ |
| $+1$ | $-1$ | $-1$ | $-1$ |
| $+3$ | $0$ | $0$ | $0$ |

Hence the requested model has $C_s=-s$ in the project convention, while the
mass-plus-one control has the opposite charge $C_s=+s$. A universal degree-one
or degree-sign claim obtained by changing the mass sign would be false.

Exact substitution also locates these normalization/gap obstructions:

* $m=-2$: $d_m=0$ at $(0,0)$;
* $m=0$: $d_m=0$ at $(\pi,0)$ and $(0,\pi)$;
* $m=+2$: $d_m=0$ at $(\pi,\pi)$.

No degree or normalized global projector is assigned to these singular models.

## 3. Exact obstruction to north-cardinality shortcuts

Define

$$f(x,y)=\frac{2-\cos x-\cos y}{4},\qquad
N_{\rm cap}(x,y)=(\sin f,0,\cos f).$$

This map is globally $2\pi$-periodic in each variable, has unit norm, and
$N_{\rm cap}\cdot\sigma$ has exact gap $2$. Since $0\le f\le1$ and $f=0$ exactly
when $\cos x=\cos y=1$, its only north preimage modulo $2\pi$ is $(0,0)$.
Nevertheless:

* both normalized coordinate derivatives vanish at that preimage, so north is
  not a regular value;
* $N_{\rm cap}\cdot(\partial_xN_{\rm cap}\times\partial_yN_{\rm cap})=0$
  identically, because the image lies on one great-circle arc;
* its ordinary degree is $0$ (also consistent with non-surjectivity).

This is an exact counterexample to inferring nonzero degree from unique finite
north cardinality without regularity. It is not a counterexample to the accepted
QWZ argument, whose north differential is nonzero and positively oriented.

## 4. Other checked distinctions

For the requested model, exact identities include

$$R:=|d|^2=1+2(1-\cos x)(1-\cos y),\qquad
H^2=RI,\qquad (d/R^{1/2}\cdot\sigma)^2=I.$$

A bilinear corner-extremum argument gives $0\le(1-\cos x)(1-\cos y)\le4$ and
therefore $1\le R\le9$. The physical selected gap is $2\sqrt R\in[2,6]$, whereas
the normalized companion has gap $2$. At $(\pi/2,\pi/2)$ the script separately
checks $H^2=3I$ and $(d/R^{1/2}\cdot\sigma)^2=I$, hence physical gap $2\sqrt3$
and normalized gap $2$.

The full symbolic functions $n,H,n\cdot\sigma,P_\pm$ are checked to be unchanged
by $x\mapsto x+2\pi$ and independently by $y\mapsto y+2\pi$. This is exact
trigonometric algebra support, not a Lean quotient-torus construction.

At an exact non-TRIM regular point $(\pi/4,\pi/3)$, direct matrix differentiation
and traces check

$$\Omega^s_{xy}=-s\frac{\cos x+\cos y-\cos x\cos y}{2R^{3/2}}$$

for both $s=\pm1$, providing an independent sign control.

The scaled finite and inverse stereographic eigenframes are checked to vanish,
respectively, at the south and north poles. These are honest chart defects, not
by themselves a proof that no other global frame exists. The half-angle formula
$u=\tan(x/2),v=\tan(y/2)$ is checked algebraically but explicitly excludes
$x=\pi$ and $y=\pi$ modulo $2\pi$; it is not treated as a global torus chart.

## 5. Numerical diagnostic only

Tensor Gauss--Legendre quadrature of the **continuum formula**

$$\Delta/R^{3/2},\qquad \Delta=\cos x+\cos y-\cos x\cos y$$

gave the following diagnostics. It is not used to establish any topological or
global result.

| Order | $\int n^*\omega$ | $(\int n^*\omega)/(4\pi)-1$ |
|---:|---:|---:|
| 24 | 12.566370618065237 | $2.9491920\times10^{-10}$ |
| 48 | 12.566370614359355 | $1.4654944\times10^{-14}$ |
| 72 | 12.566370614359311 | $1.1102230\times10^{-14}$ |

The last residuals are floating-point diagnostics, not exact zeroes. The exact
fibre calculations are logically separate from this numerical comparison.

## 6. Reproduction and source identities

From this member directory:

```sh
bash verify.sh
```

The actual run used Python 3.12.14, SymPy 1.14.0 and NumPy 2.5.3, exited **0**,
recomputed the JSON, byte-compared it with the recorded output, and passed the
semantic receipt checks. See `verify-output.log` and
`exact_global_adversary-output.json`.

SHA-256:

```
8b1ec716728be1270f5442973c040d0c672b59cf53c0890c8530428b169b9e17  exact_global_adversary.py
40cffa5fa04bbe3f01c695ee6efe477dcc37baa0283d07d44e4e499f870c13ec  exact_global_adversary-output.json
a83c84a53043e29fbe7c6fadd96de74c9eda79603122dd2e91c29be05099ada1  verify.sh
```

## 7. Explicit scope delimiter

This direction supplies no formal global topological-degree theorem, no formal
solid-angle invariance theorem, no Lean quotient-manifold proof, and no elliptic
periodicity, pole, valency or degree-two result. It must not be used to upgrade
the elementary or elliptic Lean completion matrix. Its contribution is exact
independent verification, useful negative controls, and a precise obstruction
to unsupported fibre-counting arguments.
