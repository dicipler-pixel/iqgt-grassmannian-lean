# PROVED — ordinary elliptic two-periodic construction

**Status:** the main A–D goal is proved herein in ordinary mathematics. The ledger gate says: **PROVED #2; checked by model and compute**. The independent complete reading found no gap, and exact scripts were rerun successfully. It is not a Lean formalization of elliptic analysis or degree, not a numerical-grid proof, not a microscopic hopping/locality model, and not a global novelty or physical realization claim.

The exact gate scope is: for every fixed positive beta, T=C/(Z+i beta Z) supports the normalized Weierstrass two-band model with exact gap 2, oriented degree 2 and C_s=-2s. Its four critical points have rank-zero QGT. After the explicit lattice scaling stated below, composing with the smooth degree-one radial fold gives a nonempty everywhere rank-one singular locus with a nonzero retained angular tangent. The cross-gap remains 2 and the global charge does not change.

Checks are recorded in `checks/2-read.md` and `checks/2-compute.md`. Standard Weierstrass input was directly checked against NIST DLMF 1.2.9 (2026-12-15), equations 23.2.4, 23.2.9–10 and 23.9.2; downloaded payloads and hashes are in `sources/COORDINATOR-SOURCES.md`. A full Lean elliptic-analysis/degree certificate was skipped because it was not required for the ordinary A–D result; the separate narrow formal lane remains distinct. A complete independent numerical transcendental replay was not used here; the symbolic algebraic checks and the analytic argument are named separately.

Other mathematical lanes were still running when this Status section was written. Their results will be added only after checked verdicts; no further result is assumed below. The accepted m1 proof is retained verbatim between this separator and the provenance footer.

**Final adjudication (2026-12-18):** All eight lattice reports have now been independently reviewed and accepted. The elementary alternative is in `model/TRIGONOMETRIC_QWZ.md`. The narrow formal certificate and exact build are in `lean/REPORT.md`, `lean/ChernProjector.lean` and `lean/Ramification.lean`; all 23 axiom reports use only `propext`, `Classical.choice`, `Quot.sound`. These formal ingredients still do not formalize Weierstrass periodicity, degree or the folded retained direction. The final guide is `README.md`.

---

# A two-periodic elliptic Bloch projector with Chern number two

**Status: ordinary mathematical proof, with exact algebraic checks in
`checks.py`. No machine-formal proof and no microscopic hopping-model claim.**
The construction is a continuum two-band Bloch Hamiltonian on a **momentum
(Brillouin) torus**. It is not obtained by identifying the earlier sphere with
a torus and it is not a finite-grid approximation.

## 1. Base, orientations and conventions

Fix $\beta>0$, put $L=\mathbb Z+i\beta\mathbb Z$, and let
$T=\mathbb C/L$, with $z=x+iy$. The fundamental cell is
$0\le x<1$, $0\le y<\beta$, with $(x,0)\sim(x,\beta)$ and
$(0,y)\sim(1,y)$. Orient $T$ by $dx\wedge dy$. This is already a smooth
closed complex torus; the edges only describe its quotient chart.

Let $\wp=\wp_L$ be the Weierstrass function

$$\wp(z)=z^{-2}+\sum_{\lambda\in L\setminus\{0\}}
 \big((z-\lambda)^{-2}-\lambda^{-2}\big).$$

Use $\mathbb{CP}^1=\mathbb C\cup\{\infty\}$ with charts $w$ and
$\zeta=1/w$, and identify it with the oriented unit sphere by

$$n(w)=\frac{(2\operatorname{Re}w,2\operatorname{Im}w,1-|w|^2)}
 {1+|w|^2},\qquad n(\infty)=(0,0,-1).$$

The sphere has its outward orientation. The Pauli matrices and the two-band
objects are

$$H(z)=n(\wp(z))\cdot\sigma,\qquad P_s(z)=\frac12(I+sH(z)),\quad s\in\{\pm1\}.$$

Here $P_s$ is the orthogonal spectral projector for the eigenvalue $s$ of $H$;
its complementary band is $\operatorname{Ran}P_{-s}$. For QGT use
$Q_s(V,W)=\operatorname{Tr}(P_s\,dP_s(V)^\dagger dP_s(W))$,
$g_s=\operatorname{Re}Q_s$, $\Omega^s=-2\operatorname{Im}Q_s$, and
$C_s=(2\pi)^{-1}\int_T\Omega^s$. On the sphere this convention gives
$\Omega^s=-(s/2)n^*\omega_{S^2}$, where $\omega_{S^2}$ is outward area.

The square lattice $\beta=1$ is a completely explicit special case; arbitrary
fixed $\beta>0$ costs nothing in the proof.

## 2. A: two-periodicity and smoothness through poles and edges

### 2.1 Finite-value and pole charts

For finite $w$, write $D(w)=1+|w|^2$. Directly from $n\cdot\sigma$,

$$H(w)=\frac1{D(w)}
 \begin{pmatrix}1-|w|^2&2\bar w\\2w&|w|^2-1\end{pmatrix}, \tag{1}$$

$$P_+(w)=\frac1{D(w)}\begin{pmatrix}1&\bar w\\w&|w|^2\end{pmatrix},
 \qquad
 P_-(w)=\frac1{D(w)}\begin{pmatrix}|w|^2&-\bar w\\-w&1\end{pmatrix}. \tag{2}$$

At infinity use $\zeta=1/w$. Multiplying numerator and denominator by
$|\zeta|^2$ gives

$$n(1/\zeta)=\frac{(2\operatorname{Re}\zeta,-2\operatorname{Im}\zeta,
 |\zeta|^2-1)}{1+|\zeta|^2}, \tag{3}$$

and hence

$$H_\infty(\zeta):=H(1/\zeta)=\frac1{1+|\zeta|^2}
 \begin{pmatrix}|\zeta|^2-1&2\zeta\\2\bar\zeta&1-|\zeta|^2\end{pmatrix}, \tag{4}$$

$$P_{+,\infty}(\zeta)=\frac1{1+|\zeta|^2}
 \begin{pmatrix}|\zeta|^2&\zeta\\\bar\zeta&1\end{pmatrix},\qquad
 P_{-,\infty}(\zeta)=\frac1{1+|\zeta|^2}
 \begin{pmatrix}1&-\zeta\\-\bar\zeta&|\zeta|^2\end{pmatrix}. \tag{5}$$

Each displayed function is smooth at $\zeta=0$, where
$H_\infty=\operatorname{diag}(-1,1)$. The formulas on the two charts agree
when $\zeta=1/w$. Thus both rank-one subbundles and $H$ are smooth on all of
$\mathbb{CP}^1$, not merely away from infinity.

Near $z=0$, the Laurent expansion of $\wp$ has the form

$$\wp(z)=z^{-2}a(z),\qquad a(z)=1+O(z^4)$$

with $a$ holomorphic and nonvanishing near zero. Therefore, in the target pole
chart,

$$\zeta(z)=1/\wp(z)=z^2a(z)^{-1}=z^2+O(z^6). \tag{6}$$

Composition with (3)–(5) proves smoothness through the pole. At every other
point $\wp$ is holomorphic, so composition with (1)–(2) is smooth.

For each lattice period $\lambda\in\{1,i\beta\}$,
$\wp(z+\lambda)=\wp(z)$ as meromorphic functions. Consequently
$H(z+\lambda)=H(z)$ and $P_s(z+\lambda)=P_s(z)$, including the pole value
$\infty$. All derivatives in either chart descend to the quotient; crossing an
edge is just using the original local coordinate on $\mathbb C$. No edge
cutoff, grid sum, or matching hypothesis is left open. This proves A.

## 3. B: exact selected cross-gap and ranks

Since $n(w)$ is a real unit vector in both charts,
$(n\cdot\sigma)^2=|n|^2I=I$. Thus

$$H^2=I,\qquad H^\dagger=H,\qquad \operatorname{Tr}H=0,$$

so $\operatorname{spec}H(z)=\{-1,+1\}$ everywhere. Also

$$P_s^2=P_s=P_s^\dagger,\qquad P_++P_-=I,\qquad HP_s=sP_s,
 \qquad \operatorname{rank}P_s=1.$$

The selected eigenvalue $s$ and the complementary eigenvalue $-s$ therefore
have the **exact everywhere cross-gap** $|s-(-s)|=2$. The pole chart gives the
same conclusion at $z=0$; no denominator is allowed to vanish in either chart.
This proves B, including all edge and pole points.

## 4. The degree-two branched covering and its ramification

We first give a self-contained elliptic-function pole-count argument. The
zero-count step is just the argument principle: for a nonzero elliptic
function $F$, integrate $F'/F$ around a translated fundamental cell with no
zero or pole on its boundary. Opposite edge contributions cancel, so the total
zero order equals the total pole order in the cell.

* $\wp$ is even and has only one pole modulo $L$, of order two.
* $\wp'$ is odd and has only one pole modulo $L$, of order three.
* At a half-period $a\notin L$ with $2a\in L$, periodicity and oddness imply
  $\wp'(a)=\wp'(-a)=-\wp'(a)$, so $\wp'(a)=0$.
* The three such points $a_1=1/2$, $a_2=i\beta/2$ and
  $a_3=(1+i\beta)/2$ are distinct modulo $L$. An elliptic function of pole
  order three has three zeros counted with multiplicity. Hence these are all
  zeros of $\wp'$, and each is simple.

Define $e_j=\wp(a_j)$. For any $w_0\in\mathbb C\setminus\{e_1,e_2,e_3\}$,
$\wp-w_0$ has pole order two and hence two zeros counted with multiplicity.
Neither zero is a half-period, and evenness makes them $z_0$ and $-z_0$. They
are distinct (otherwise $2z_0\in L$) and simple because $\wp'(z_0)\ne0$.
Thus $\wp:T\to\mathbb{CP}^1$ has degree two by the local-preimage definition
of degree, and it is orientation-preserving at both preimages because it is
holomorphic with nonzero derivative there.

The local mapping degrees at the three $a_j$ are two: at a simple zero of
$\wp'$, the leading term of $\wp(z)-\wp(a_j)$ is quadratic. Equation (6) shows that
the pole $z=0$ is also ramification of local degree two. There are no other
critical points. In particular, the total ramification is four, agreeing with
Riemann–Hurwitz as a check rather than as a needed assumption.

The stereographic map $n$ is a diffeomorphism of degree $+1$: its outward area
pullback in the $w$ chart is

$$n^*\omega_{S^2}=\frac4{(1+|w|^2)^2}\,du\wedge dv,
 \qquad w=u+iv, \tag{7}$$

whose integral is $4\pi$; at $w=0$, $n_x\times n_y$ points outward. Therefore
$f=n\circ\wp$ has $\deg f=2$.

## 5. C: the integer Chern number and its sign

The line bundle $\operatorname{Ran}P_s$ is the $s$-sign pullback of the
corresponding rank-one line over $S^2$. In the project convention above,

$$\Omega^s=-\frac{s}{2}f^*\omega_{S^2}. \tag{8}$$

For completeness, (8) also follows immediately from (1)–(2): in the finite
$w=u+iv$ chart, $\Omega^s_{uv}=-2s/(1+|w|^2)^2$. The pole formula (4) gives
the continuous extension, with no gap or bundle change at the pole.

Using the degree as a regular-value area count,

$$\int_Tf^*\omega_{S^2}=\deg(f)\int_{S^2}\omega_{S^2}=2(4\pi)=8\pi.$$

Consequently

$$\boxed{C_s=\frac1{2\pi}\int_T\Omega^s=-s\deg f=-2s.}$$

In particular $C_+=-2$ and $C_- =+2$ for the $dx\wedge dy$ orientation.
Reversing the torus orientation reverses $C_s$. Reversing only the auxiliary
sphere orientation reverses the degree bookkeeping, not the line bundle or its
Chern integral; all formulas here use the outward sphere orientation. The pair
$(c_1(\operatorname{Ran}P_+),c_1(\operatorname{Ran}P_-))=(-2,+2)$ for the
stated convention is nonzero. This proves C.

## 6. D: actual pullback QGT at the ramification points

Away from the pole, put $w=\wp(z)$. The Cauchy–Riemann equations for $\wp$ and
the finite-chart projector calculation give

$$g_s=\frac{|\wp'|^2}{(1+|\wp|^2)^2}(dx^2+dy^2),\qquad
 \Omega^s_{xy}=-\frac{2s|\wp'|^2}{(1+|\wp|^2)^2},\qquad
 \det g_s=\frac{|\wp'|^4}{(1+|\wp|^2)^4}. \tag{9}$$

At each $a_j$, $\wp'(a_j)=0$, so both tangent rows $dP_s(\partial_x)$ and
$dP_s(\partial_y)$ vanish and $g_s(a_j)=0$. This is a genuine pullback metric
calculation on the regular bundle, not a polar-coordinate singularity.

At $z=0$ one must use (4)–(6), not (9) with an infinite denominator. Since
$\zeta=z^2+O(z^6)$ and $H_\infty,P_{s,\infty}$ are smooth,
$d\zeta_0=0$ and hence $dP_{s,0}=0$. Thus $g_s(0)=0$ as well. More precisely,
in this chart

$$g_s=\frac{|\zeta'|^2}{(1+|\zeta|^2)^2}(dx^2+dy^2)
 =4|z|^2(dx^2+dy^2)+O(|z|^6), \tag{10}$$

which explicitly extends continuously by zero. The exact spectrum at all four
ramification points remains $\{-1,+1\}$, so their selected cross-gap remains
$2$. This proves D at four isolated explicitly located points.

**Scope:** at these four points the differential and QGT metric have rank
zero. The unfolded model does **not** claim an independent surviving tangent
direction there. It satisfies the stated det-$g$/zero-tangent-row form of D,
not a stronger everywhere-rank-one non-immersion requirement.

## 7. Optional folded model: regularity and an everywhere rank-one fold locus

Let $\gamma:\mathbb{CP}^1\to\mathbb{CP}^1$ be the previous degree-one map

$$\gamma(w)=w\left(5-\frac{10}{3}|w|^2+|w|^4\right),\qquad
\gamma(\infty)=\infty.$$

Then $\gamma\circ\wp$ is smooth on $T$ by the same two-chart argument, with no
new calculation at finite points. At the pole, put $\zeta=1/\wp$ and let
$\eta=1/\gamma(1/\zeta)$ be the target-infinity chart. The previous sphere
proof gives

$$\eta=\frac{\zeta|\zeta|^4}{1-\frac{10}{3}|\zeta|^2+5|\zeta|^4}. \tag{11}$$

Its numerator and reciprocal denominator are smooth at $\zeta=0$.
Substituting (6) gives $\eta(z)=z^2|z|^8+O(|z|^{14})$. Hence the folded
projector is regular through the pole too, and its degree is two, gap is $2$,
and Chern number is $C_s=-2s$. Periodicity and edge regularity are immediate
from those of $\wp$.

For a stronger global rank-one statement, scale the lattice before composing.
Set $M=\max_j|e_j|$ and $a=M+2$. Homogeneity of the defining series gives

$$\wp_{aL}(az)=a^{-2}\wp_L(z).$$

On the new torus $\mathbb C/(aL)$, the finite critical values are $a^{-2}e_j$
and the remaining critical value is $\infty$. Since
$a^2-M=M^2+3M+4>0$, every $|a^{-2}e_j|<1$. Thus **no** critical point of
$\wp_{aL}$ lies on $|\wp_{aL}|=1$. This locus is nonempty because the
degree-two map is surjective.

Now write simply $\wp=\wp_{aL}$ and $F=\gamma\circ\wp$. In polar coordinates
$w=re^{i\phi}$ and $\gamma(w)=f(r)e^{i\phi}$, one has
$f'(1)=0$, $f(1)=8/3$, and the sphere metric after applying $\gamma$ is

$$g_{\gamma,S^2}\big|_{|w|=1}=\frac{f(1)^2}{(1+f(1)^2)^2}\,d\phi^2
 =\frac{576}{5329}\,d\phi^2.$$

Consequently, at every point of the nonempty locus $\mathscr C=\{|\wp|=1\}$,

$$g_{F,s}=\frac{576}{5329}\,
 \operatorname{Im}\!\left(\frac{d\wp}{\wp}\right)^{\!2},
 \qquad \det g_{F,s}=0. \tag{12}$$

Here $\wp'\ne0$ everywhere on $\mathscr C$. If $\wp=e^{i\phi_0}$ at a point,
put $q=e^{-i\phi_0}\wp'=q_1+iq_2\ne0$. Then
$\operatorname{Im}(d\wp/\wp)=q_2\,dx+q_1\,dy$ at that point. The independent
nonzero tangent $t=q_2\partial_x+q_1\partial_y$ satisfies

$$g_{F,s}(t,t)=\frac{576}{5329}|\wp'|^4>0. \tag{13}$$

The independent radial vector $q_1\partial_x-q_2\partial_y$ is null. Thus the
metric rank is **exactly one everywhere on $\mathscr C$**, not merely at a
sample point. The four ramification points lie off $\mathscr C$ and still
have rank zero, regular projectors, and gap $2$. This optional scaled folded
model therefore also supplies the stronger retained-tangent version of D,
without assigning a tangent at its rank-zero critical points.

## 8. What is not inferred

No Chern jump, charge exchange, singular continuation wall, microscopic spatial
locality, universal physical statement, or novelty/priority statement follows
from this construction. The metric rank loss occurs inside one globally smooth,
uniformly gapped spectral chamber. Nothing here assigns QGT to a singular wall.

## 9. Standard facts and reproducibility

The only external special-function inputs are the defining series,
two-periodicity, Laurent form and differential equation of $\wp$ (the degree
argument above uses pole order and parity rather than assuming degree two from
a citation). NIST DLMF, Version 1.2.9, release 2026-12-15:
[§23.2, definitions and periodicity](https://dlmf.nist.gov/23.2),
[§23.3, differential equations](https://dlmf.nist.gov/23.3), and
[§23.9, Laurent series](https://dlmf.nist.gov/23.9). These are standard cited
facts. The regularity, chart transition, degree, sign, and metric deductions
are proved above. No literature novelty claim is made.

Run from this directory:

```bash
PYTHONDONTWRITEBYTECODE=1 python3 checks.py > checks-output.json
sha256sum -c SHA256SUMS
```

The script performs exact rational/symbolic checks of both charts, idempotence,
rank and gap, orientation, projector QGT under a holomorphic change of
coordinates, and the folded inverse chart. It does not numerically approximate
$\wp$, and it is not a substitute for the elliptic pole-count proof.


---

## Provenance of this record

The mathematical proof above is byte-preserving accepted work from `.ultramath/smxt45yqa/m1/MODEL.md`, SHA-256 `acfa0724cefb35bcde53b92c13fd798f42a08fb05596bdccf646dba36cc8afbb`, also copied to `model/MODEL.md` and `checks/claim.md`. It addresses all A–D in the strict task: T is a genuine Brillouin/momentum quotient torus, P_s is a smooth finite-rank orthogonal projector through target poles and all periodic edges, the selected gap is exactly 2, and the nontrivial global Chern invariant is established by degree, not numerics.

Reproduction of exact chart/matrix calculations: `python3 model/checks.py` from this directory, or the commands in `checks/2-compute.md` from the project root. Full standard input citations are also in the original proof. The mathematical construction uses established functions and maps; no publication-priority judgement is made. Spectral metric rank is not identified with a spacetime singularity, entropy or a topological wall.
