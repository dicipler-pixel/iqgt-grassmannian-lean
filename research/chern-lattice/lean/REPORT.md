# D5 — candidate-connected Lean certificate

## Outcome and exact scope

**PASS, with narrow scope.** The two Lean files in this directory prove exact
finite-matrix, projective-chart, and actual real-curve derivative identities for
the Weierstrass/lattice candidate. They do **not** define Weierstrass $\wp$, a
complex torus, its periodicity, a manifold bundle, or a Chern class. Thus this is
not a stand-alone Lean proof of gates A–D. It certifies the finite and differential
ingredients without replacing them by an unrelated abstract theorem.

The global construction, degree, four ramification points, and folded rank-one
variant belong to the ordinary mathematical lanes. In particular, this report
makes no global-Stiefel, microscopic hopping-locality, Chern-wall, experimental,
novelty, or priority claim.

## 1. The object certified

For a nonzero homogeneous pair $(a,b)\in\mathbb C^2\setminus\{0\}$, put

$$v(a,b)=\binom{b}{a},\qquad D(a,b)=|a|^2+|b|^2,$$

$$P_+(a,b)=D^{-1}vv^\dagger,\qquad P_-=I-P_+,\qquad H=P_+-P_-.$$

The pair represents $w=a/b$. In the affine chart $(w,1)$, `hamiltonian_affine`
identifies $H$ exactly with the problem's Bloch Hamiltonian

$$H(w)=\frac1{1+|w|^2}
\begin{pmatrix}1-|w|^2&2\bar w\\2w&|w|^2-1\end{pmatrix}.$$

`affineProj_eq` and `affineComplProj_eq` identify $P_\pm$ with
$(I\pm H)/2$. These are exactly the matrices in the finished project convention.
At the pole representative $(1,0)$, the formal evaluations are

$$P_+(1,0)=\operatorname{diag}(0,1),\qquad
H(1,0)=\begin{pmatrix}-1&0\\0&1\end{pmatrix}.$$

At $(0,1)$ the corresponding values are $\operatorname{diag}(1,0)$ and
$\operatorname{diag}(1,-1)$.

### Chart independence

`proj_smul` proves, for $c\ne0$ and a valid nonzero pair,

$$P_+(ca,cb)=P_+(a,b).$$

`proj_chart_transition` consequently proves

$$P_+(a,b)=P_+(a/b,1)\qquad(b\ne0).$$

`denom_pos` proves $D>0$ whenever $a\ne0$ or $b\ne0$. Hence the normalization
denominator is not merely assumed nonzero. These identities cover the affine and
pole representatives used by the ordinary construction: $(\wp,1)$ away from the
pole and $(1,\wp^{-1})$ near it. Proving $\wp$'s meromorphicity, periodicity, and
elliptic asymptotics is intentionally outside this finite formal development.

## 2. Exact selected cross-gap

The core file proves Hermitianness, idempotence, mutual orthogonality, the
complement relation, and unit trace of both projectors. Its band-action and
Hamiltonian certificates are

$$P_++P_-=I,\qquad P_\pm^2=P_\pm,\qquad P_+P_-=P_-P_+=0,$$

$$HP_+=P_+,\qquad HP_-=-P_-,\qquad H^2=I.$$

Together with $\operatorname{tr}P_\pm=1$, this is an exact rank-one orthogonal
spectral resolution with selected eigenvalues $+1$ and $-1$ and cross-gap $2$.
The proof does not use an eigenvalue grid, a numerical approximation, or an
unproved normalization. It holds at every valid homogeneous representative,
including $(1,0)$, and therefore remains valid at the ramification input below.

The file does not invoke a general `spectrum` or matrix-rank library theorem; the
explicit spectral-resolution identities are the certified content.

## 3. Actual derivative and metric-null certificate

`Ramification.lean` writes the same affine Hamiltonian in real coordinates
$w=x+iy$. Given real curves $x(u),y(u)$ satisfying

$$\operatorname{HasDerivAt}\ x\ 0\ t,\qquad
\operatorname{HasDerivAt}\ y\ 0\ t,$$

it proves, using real quotient differentiation entry by entry,

$$\operatorname{HasDerivAt}\bigl(u\mapsto H(x(u)+iy(u))\bigr)\ 0\ t,$$

and the same zero derivative for both $(I\pm H)/2$. The theorem
`hasDerivAt_proj_zero` then gives the actual homogeneous representative

$$\operatorname{HasDerivAt}\bigl(u\mapsto P_+(x(u)+iy(u),1)\bigr)\ 0\ t.$$

Consequently `deriv_proj_zero` gives $dP_+/du=0$. For matrix tangents the file
uses the inherited normalization

$$g(A,B)=\frac12\operatorname{Re}\operatorname{tr}(AB),$$

and `ramification_metric_row_zero` proves, for **every** matrix tangent $B$,

$$g\!\left(\frac{dP_+}{du}(t),B\right)=0.$$

This is a genuine derivative and projector-metric statement, not merely a raw
coordinate singularity or a finite-difference test.

At a ramification point where $\wp'=0$, the ordinary real chain rule applied to
$w=\wp=x+iy$ supplies exactly the two zero-derivative hypotheses. That elliptic
input and its location at the half-periods are ordinary mathematical facts handled
by the model/source lanes, not asserted as new Lean theorems here. The core gap
certificate still applies at the same point.

**Deliberate limits:** the derivative theorem is for the finite affine chart,
not a formal pole-chart derivative theorem. It establishes a rank-zero tangent at
rank-zero ramification points. It does not prove an independent retained direction
for the stronger folded $\gamma\circ\wp$ model; no such claim is made here.

## 4. Formal versus ordinary status

| Item | Status here |
|---|---|
| Homogeneous/affine projector equality | Lean proved |
| Nonzero normalization denominator | Lean proved for valid pairs |
| Orthogonal rank-one spectral resolution and gap $2$ | Lean proved as matrix identities |
| Pole representative and chart scaling | Lean proved |
| Real-curve $H,P_\pm$ zero derivatives at zero $w$-derivative | Lean proved in affine chart |
| Zero pulled-back metric row | Lean proved from that actual derivative |
| Smooth $\wp:\mathbb C/L\to\mathbb{CP}^1$ and edge periodicity | Ordinary proof outside this file |
| Degree $2$, signed $c_1=-2s$ and orientation | Ordinary proof outside this file |
| Exact four elliptic ramification points | Ordinary proof/source input outside this file |
| Folded rank-one locus and retained tangent | Not certified here |
| Selected cross-gap at a pole through its derivative | Not certified here; pole matrix/gap identities are certified |

## 5. Reproducibility

Run `./verify.sh` in this directory with the configured `LEAN_PATH` inherited.
The clean final run used Lean 4.35.0, one process and `-j1`, and returned exit 0.
It rebuilt both output modules in `.check/`, printed 23 axiom reports, and passed
the prohibited-hole/custom-axiom scan.

* Core source SHA-256:
  `98623b38a6dc45af6fde00e437876f6079ffc710af0cf4f8ac80f5387f3f3546`.
* Ramification source SHA-256:
  `60a54a970725e9d73e8b97d4b04901a178830b1a62e25bce5b694b39aee84bd5`.
* Verifier SHA-256:
  `13006a5fe481e2436da8f4208e32e58f3b931cefee9ad919fb0cec3da366a309`.

Every printed public certificate declaration depends only on
`[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `admit`,
`native_decide`, custom axiom, or hidden sorry dependency in the final build.
See `REPRODUCIBILITY.md` and the raw logs under `.check/`.
