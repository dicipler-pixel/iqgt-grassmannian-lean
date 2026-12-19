# Higher-order and non-Abelian IQGT: covariance, extrinsic remainder, and information loss

**Lane D4, 2026-12-18.** `REUSED-known` denotes literature or the supplied anchor;
`PROVED-new` means a proof/construction added in this report, with **no global
priority claim**; `CONDITIONAL extension` requires its stated carrier and
hypotheses; `COUNTEREXAMPLE` is exact; `OPEN` is unresolved. All symbolic runs
are evidence for the displayed arithmetic, not replacements for the proofs.

## 0. Outcome and conventions

The higher-order projector calculus itself is not new. The additional, checked
content here is:

1. a complex derivative identity that makes the connection correction and its
   covariant form immediate;
2. an explicit separation of the Levi–Civita correction into a vanishing real
   part and an imaginary/extrinsic remainder, with one zero and one nonzero
   finite model;
3. a **pair** of rank-two Stiefel patches with identical scalar rank-two QGT at
   one point but different matrix metric and zero versus nonzero traceless curvature;
4. exact mixed-state sign, support, and rank-normalization controls.

For a smooth finite-dimensional **orthogonal** projector $P=P^2=P^\dagger$, put
$D_\alpha=\partial_\alpha P$, $D_{\beta\gamma}=\partial_\beta\partial_\gamma P$, and
$$
Q_{\alpha\beta}=\operatorname{Tr}(P D_\alpha D_\beta)
 =g_{\alpha\beta}-\frac{i}{2}\Omega_{\alpha\beta},\qquad
Q_{\alpha;\beta\gamma}=\operatorname{Tr}(P D_\alpha D_{\beta\gamma}).
$$
Here $g$ and $\Omega$ are real, $\Omega_{\beta\alpha}=-\Omega_{\alpha\beta}$, and
$Q_{\beta\alpha}=\overline{Q_{\alpha\beta}}$. Smoothness is $C^2$ for rank two and
$C^3$ wherever third arrays or metric derivatives are used. The trace produces a scalar array; base coordinate covariance is a
separate issue from gauge invariance. The signed normalization agrees with
$Q_\Pi(A,B)=\operatorname{Tr}(\Pi A^\dagger B)$ on real projector tangents.

### Status ledger

| Statement | Status |
|---|---|
| Raw hierarchy and $Q_{\alpha;\beta\gamma}$ | **REUSED-known:** Avdoshkin–Popov (AP) Eqs. (30)–(32); Mitscherling–Avdoshkin–Moore (MAM) Eqs. (15), (27) |
| Derivative identities for $\partial g,\partial\Omega$ | **REUSED-known:** MAM Eqs. (29)–(30); independently derived below |
| $\operatorname{Re}Q_{\alpha;\beta\gamma}$ is the lowered Christoffel symbol | **REUSED-known:** AP Eqs. (23), (33); also follows from MAM (29) |
| Base-Hessian correction $Q^\nabla$ | **REUSED-known/standard repair**, already stated in ST11 |
| Complex covariant derivative form, $\operatorname{Re}Q^{\rm LC}=0$, and the exact finite models below | **PROVED-new local presentation/checks**, not claimed first in literature |
| Equal-scalar-at-the-origin/non-equal-matrix Stiefel pair | **COUNTEREXAMPLE, constructed and checked here** |
| MAM matrix $\mathcal Q,F,G$ | **REUSED-known:** Eqs. (42)–(45) |
| SLD/Bures and mean-Uhlmann formulas | **REUSED-known**, with signs and support restrictions checked here |
| Complete non-Abelian covariant higher-rank hierarchy | **OPEN** |

## 1. The ordinary third array: exact algebra and its coordinate defect

### 1.1 A compact complex derivative identity — REUSED-known content, direct proof

Differentiate $Q_{\beta\gamma}$ and Hermitian-conjugate
$Q_{\gamma;\alpha\beta}$ to obtain
$$
\boxed{\quad \partial_\alpha Q_{\beta\gamma}
 =Q_{\beta;\alpha\gamma}+\overline{Q_{\gamma;\alpha\beta}}.\quad}\tag{D}
$$
Indeed,
$$
\partial_\alpha Q_{\beta\gamma}
 =\operatorname{Tr}(D_\alpha D_\beta D_\gamma)
 +\operatorname{Tr}(P D_{\alpha\beta}D_\gamma)
 +\operatorname{Tr}(P D_\beta D_{\alpha\gamma}).
$$
The first trace vanishes: every $D_\alpha$ is off-diagonal between $\operatorname{Ran}P$
and its complement, and an odd product has zero diagonal blocks. Also
$$
\overline{Q_{\gamma;\alpha\beta}}
 =\operatorname{Tr}(D_{\alpha\beta}D_\gamma P)
 =\operatorname{Tr}(P D_{\alpha\beta}D_\gamma),
$$
which proves (D). Taking real and imaginary parts gives exactly
$$
\boxed{\partial_\alpha g_{\beta\gamma}
 =\operatorname{Re}(Q_{\beta;\alpha\gamma}+Q_{\gamma;\alpha\beta}),}\tag{G}
$$
$$
\boxed{\partial_\alpha\Omega_{\beta\gamma}
 =-2\operatorname{Im}(Q_{\beta;\alpha\gamma}-Q_{\gamma;\alpha\beta}).}\tag{B}
$$
These are MAM (29)–(30), not new metric- or curvature-dipole laws. The cyclic
sum of (B), using $D_{\beta\gamma}=D_{\gamma\beta}$, also recycles into zero and
shows $d\Omega=0$ locally. This is a smoothness identity, not a wall or jump
theorem.

Define $\widetilde\Gamma_{\alpha,\beta\gamma}$ and
$\Gamma_{\alpha,\beta\gamma}$ by
$$
Q_{\alpha;\beta\gamma}
 =\Gamma_{\alpha,\beta\gamma}-\frac{i}{2}\widetilde\Gamma_{\alpha,\beta\gamma},
\qquad \widetilde\Gamma=-2\operatorname{Im}Q_{\alpha;\beta\gamma}.
$$
Then AP Eq. (33) says that $\Gamma$ is the lowered Levi–Civita connection. It can
also be derived directly from (G): the Levi–Civita formula and symmetry in the
last two indices yield
$$
\boxed{\;g_{\varepsilon\delta}\Gamma^\delta_{\beta\gamma}
 =\Gamma_{\varepsilon,\beta\gamma}
 =\operatorname{Re}Q_{\varepsilon;\beta\gamma}.\;}\tag{LC}
$$
This is why no new intrinsic real rank-three tensor appears merely by
differentiating $g$. The imaginary part can contain additional information.

### 1.2 Raw coordinate transformation and exact counterexample

Under $x=x(y)$, write $J^\alpha_a=\partial x^\alpha/\partial y^a$ and
$H^\delta_{bc}=\partial^2x^\delta/\partial y^b\partial y^c$. Direct chain rule gives
$$
\boxed{\;Q^{(y)}_{a;bc}
 =J^\alpha_aJ^\beta_bJ^\gamma_cQ^{(x)}_{\alpha;\beta\gamma}
 +J^\alpha_aH^\delta_{bc}Q^{(x)}_{\alpha\delta}.\;}\tag{X}
$$
The second term is fatal to general diffeomorphism covariance and vanishes for
affine changes.

**COUNTEREXAMPLE (also in ST11, independently recomputed).** Let
$$
P(x)=\frac1{1+x^2}\begin{pmatrix}1&x\\x&x^2\end{pmatrix},\qquad C(x)=Q_{x;xx}.
$$
At $x=0$, $C=0$ and $Q_{xx}=1$. Under $x=y+ay^2$, the Jacobian at zero is one but
$H(0)=2a$, so (X) gives $C^{(y)}(0)=2a$. Under $x=b+cy$, on the other hand,
$C^{(y)}=c^3C^{(x)}$ exactly. Gauge invariance therefore does not imply tensor
transformation under arbitrary base coordinates.

### 1.3 Connection-corrected alternative — CONDITIONAL on a base connection

Given a base connection $\Gamma$, regard $D_\gamma$ as an operator-valued
covector and write
$$
(\nabla_\beta D)_\gamma=D_{\beta\gamma}-\Gamma^\delta_{\beta\gamma}D_\delta,
\qquad
\boxed{Q^\nabla_{\alpha;\beta\gamma}
 =Q_{\alpha;\beta\gamma}-Q_{\alpha\delta}\Gamma^\delta_{\beta\gamma}.}\tag{N}
$$
Now $Q^\nabla$ is a genuine complex $(0,3)$ tensor. In normal coordinates at a
point it equals the raw array there. It depends on the chosen connection:
$$
Q^\nabla-Q^{\widetilde\nabla}
 =-Q_{\alpha\delta}(\Gamma^\delta_{\beta\gamma}
 -\widetilde\Gamma^\delta_{\beta\gamma}),
$$
and a difference of two connections is itself a tensor. Thus (N) is repair, not a
unique coordinate-free “third QGT” until $\nabla$ is declared. MAM Eq. (31)'s
multi-state object is not this base-Hessian repair.

In the one-dimensional counterexample, choose the connection that is flat in
$x$ (also the Levi–Civita connection at the origin). Then $\Gamma^x_{xx}=0$, while
$\Gamma^y_{yy}(0)=2a$. Hence $Q^\nabla_{y;yy}(0)=2a-(2a)(1)=0$, as tensoriality
requires.

## 2. What survives after the Levi–Civita correction?

### 2.1 Covariant complex derivative and an imaginary remainder

From (D), $Q_{\delta\gamma}=\overline{Q_{\gamma\delta}}$, and (N), a short expansion gives
$$
\boxed{\;\nabla_\alpha Q_{\beta\gamma}
 =Q^\nabla_{\beta;\alpha\gamma}
 +\overline{Q^\nabla_{\gamma;\alpha\beta}}.\;}\tag{CD}
$$
Consequently
$$
\nabla_\alpha g_{\beta\gamma}
 =\operatorname{Re}(Q^\nabla_{\beta;\alpha\gamma}+Q^\nabla_{\gamma;\alpha\beta}),
$$
$$
\nabla_\alpha\Omega_{\beta\gamma}
 =-2\operatorname{Im}(Q^\nabla_{\beta;\alpha\gamma}-Q^\nabla_{\gamma;\alpha\beta}).
$$
These formulas use an actual supplied base connection; they do not assume that
every parameter metric is invertible.

Specialize to $\nabla=\nabla^{\rm LC}$ and require $g$ invertible, so that (LC)
gives $\Gamma^\delta_{\beta\gamma}=g^{\delta\varepsilon}
\operatorname{Re}Q_{\varepsilon;\beta\gamma}$. Then
$$
\operatorname{Re}Q^{\rm LC}_{\alpha;\beta\gamma}
=\Gamma_{\alpha,\beta\gamma}-g_{\alpha\delta}\Gamma^\delta_{\beta\gamma}=0.
$$
Defining the real remainder
$$
\boxed{\;E_{\alpha;\beta\gamma}
 :=\widetilde\Gamma_{\alpha,\beta\gamma}
 -\Omega_{\alpha\delta}\Gamma^\delta_{\beta\gamma},\qquad
 Q^{\rm LC}_{\alpha;\beta\gamma}=-\frac{i}{2}E_{\alpha;\beta\gamma},\;}\tag{E}
$$
makes the information split explicit. $E$ is symmetric in its last two indices,
not asserted fully symmetric. It is also **not** the fully symmetric tensor $T$
in AP Eq. (36); that Eq. (36) concerns a symplectic connection and uses a
nondegenerate $\omega$ for its inverse-connection reading. In AP's pure-state
setting, $\widetilde\Gamma$ is the extrinsic-sensitive object. Equation (E) is
the corresponding covariant balance in the present notation; for a general
rank-$k$ orthogonal projector it is an algebraic decomposition, not an automatic
extension of every AP extrinsic-geometry theorem.

### 2.2 Zero control: round $\mathbb{CP}^1$

For
$$
P(\theta,\phi)=\frac12(I+\sin\theta\cos\phi\,\sigma_x
 +\sin\theta\sin\phi\,\sigma_y+\cos\theta\,\sigma_z),
$$
the exact rank-two data are
$$
Q=\begin{pmatrix}1/4&i\sin\theta/4\\-i\sin\theta/4&\sin^2\theta/4\end{pmatrix},
\qquad g=\begin{pmatrix}1/4&0\\0&\sin^2\theta/4\end{pmatrix},
$$
and $\Omega_{\theta\phi}=-\sin\theta/2$. On $0<\theta<\pi$, $\det g=\sin^2\theta/16>0$.
The raw third components are
$$
\begin{array}{c|c|c|c}
(\alpha;\beta\gamma)&Q_{\alpha;\beta\gamma}&(\alpha;\beta\gamma)&Q_{\alpha;\beta\gamma}\\ \hline
\theta;\theta\theta&0&\phi;\theta\theta&0\\
\theta;\theta\phi=\theta;\phi\theta&i\cos\theta/4&
\phi;\theta\phi=\phi;\phi\theta&\sin(2\theta)/8\\
\theta;\phi\phi&-\sin(2\theta)/8&
\phi;\phi\phi&i\sin^2\theta\cos\theta/4 .
\end{array}
$$
Equation (LC) returns
$\Gamma^\theta_{\phi\phi}=-\sin\theta\cos\theta$ and
$\Gamma^\phi_{\theta\phi}=\Gamma^\phi_{\phi\theta}=\cot\theta$, and direct
subtraction gives
$$
\boxed{Q^{\rm LC}_{\alpha;\beta\gamma}=0\quad\text{for all eight components}.}
$$
Thus nonzero raw third derivatives need not carry information beyond the
intrinsic rank-two geometry in this model.

### 2.3 Nonzero extrinsic control: a non-holomorphic patch in $\mathbb{CP}^2$

Now take the normalized pure-state patch
$$
\psi(x,y)=\frac{(1,x,x+iy)^T}{\sqrt{1+2x^2+y^2}},\qquad P=\psi\psi^\dagger.
$$
At $(x,y)=(1,0)$, exact differentiation gives
$$
Q=\frac19\begin{pmatrix}2&i\\-i&2\end{pmatrix},\qquad
 g=\frac29I_2,\qquad \Omega_{xy}=-\frac29,
$$
so the inverse-metric hypothesis holds. The raw third array is
$$
\begin{array}{c|c}
Q_{x;xx}=-8/27&Q_{x;xy}=Q_{x;yx}=-4i/27\\
Q_{x;yy}=2/27&Q_{y;xx}=4i/27\\
Q_{y;xy}=Q_{y;yx}=-5/27&Q_{y;yy}=-4i/27,
\end{array}
$$
and (LC) gives the nonzero connection components
$$
\Gamma^x_{xx}=-4/3,\qquad \Gamma^x_{yy}=1/3,\qquad
\Gamma^y_{xy}=\Gamma^y_{yx}=-5/6,
$$
with the other four components zero. Subtraction yields
$$
\boxed{Q^{\rm LC}_{x;xy}=Q^{\rm LC}_{x;yx}=-\frac{i}{18},\qquad
Q^{\rm LC}_{y;yy}=-\frac{i}{9},}
$$
with the other five components zero. Equivalently
$E_{x;xy}=E_{x;yx}=1/9$ and $E_{y;yy}=2/9$. All real parts vanish exactly.

**PROVED-new explicit local control, not new geometry.** This is a concrete
nonzero remainder after the $g$/Levi–Civita contribution has been removed. It
falsifies “the Levi–Civita correction always makes the third array zero.” It
does not construct two global maps with identical $g,\Omega$ and different $E$;
AP's extrinsic examples and reconstruction theorems address that stronger
question separately.

### 2.4 Inversion/domain negative control

For the same rational $P(x)$ used above, take $P(x,y)=P(x)$. At the origin the
parameter metric is $\operatorname{diag}(1,0)$, so its determinant is zero and (LC)
cannot be raised with $g^{-1}$. Yet $P(x,y)$ is everywhere a smooth rank-one
orthogonal projector with eigenvalues $\{0,1\}$ and unit gap. An external
connection could still define (N), but the canonical Levi–Civita formula fails.
This is a non-immersion, **not automatically a spectral wall, divergent rate, or
Chern jump**.

## 3. Non-Abelian data omitted by the scalar QGT

### 3.1 Matrix-valued objects — REUSED-known

Let $U$ be a local Stiefel frame, $U^\dagger U=I_k$, $P=UU^\dagger$, and set
$Z_\mu=(I-P)U_\mu=D_\mu U$. MAM Eq. (42) can be written
$$
\mathcal Q_{\mu\nu}=U^\dagger D_\mu D_\nu U=Z_\mu^\dagger Z_\nu,\qquad
Q_{\mu\nu}=\operatorname{tr}\mathcal Q_{\mu\nu}.
$$
Under $U\mapsto UW(x)$, $Z_\mu\mapsto Z_\mu W$ and
$\mathcal Q_{\mu\nu}\mapsto W^\dagger\mathcal Q_{\mu\nu}W$: the matrix is gauge
covariant, not entrywise gauge invariant. MAM Eqs. (43)–(45) define
$$
F_{\mu\nu}=i(\mathcal Q_{\mu\nu}-\mathcal Q_{\nu\mu}),\qquad
G_{\mu\nu}=\frac12(\mathcal Q_{\mu\nu}+\mathcal Q_{\nu\mu}),
$$
with $\Omega_{\mu\nu}=\operatorname{tr}F_{\mu\nu}$. Scalar $g$ is likewise only the
trace of the symmetric matrix sector. The source also warns that $F$ alone does
not recover the frame connection $A$; a proposed Stiefel lift must state which
of $\mathcal Q,F,G,A$ it retains.

### 3.2 Exact pair with identical scalar data — COUNTEREXAMPLE

On $\mathbb C^4$, define
$$
U_0=\binom{I_2}{0},\qquad X=\binom0{I_2},\qquad Y_B=\binom0B,
\qquad M_B=U_0+xX+yY_B.
$$
For either $2\times2$ block $B$ below,
$$
M_B^\dagger M_B=I+x^2I+y^2B^\dagger B+xy(B+B^\dagger),
$$
which has zero first derivative at the origin. Thus the smooth normalized
Stiefel patch $U_B=M_B(M_B^\dagger M_B)^{-1/2}$ obeys $U_x(0)=X$ and $U_y(0)=Y_B$.
At the origin,
$$
\mathcal Q_{xx}=I,\qquad \mathcal Q_{xy}=B,\qquad
\mathcal Q_{yx}=B^\dagger,\qquad \mathcal Q_{yy}=B^\dagger B.
$$
Compare
$$
B=R:=\begin{pmatrix}0&1\\0&0\end{pmatrix},
\qquad\text{and}\qquad
B=S:=\frac1{\sqrt2}\begin{pmatrix}0&1\\1&0\end{pmatrix}.
$$
In both cases the traced scalar array is exactly
$$
(\operatorname{tr}\mathcal Q_{\mu\nu})_{\mu,\nu=x,y}
 =\begin{pmatrix}2&0\\0&1\end{pmatrix}.
$$
Hence both scalar $g$ matrices equal $\operatorname{diag}(2,1)$ and both scalar
$\Omega$ matrices are zero. But
$$
F^R_{xy}=i(R-R^\dagger)=\begin{pmatrix}0&i\\-i&0\end{pmatrix},
\qquad \operatorname{tr}F^R=0,\qquad \operatorname{tr}(F^R)^2=2,
$$
whereas $F^S_{xy}=0$. Also
$$
G^R_{xy}=\frac12\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
G^S_{xy}=\frac1{\sqrt2}\begin{pmatrix}0&1\\1&0\end{pmatrix},
$$
and $\mathcal Q^R_{yy}=\operatorname{diag}(0,1)$ while
$\mathcal Q^S_{yy}=I/2$. Under a frame change, $F$ conjugates and
$\operatorname{tr}F^2$ is invariant, so a gauge choice cannot repair the difference.

This is stronger than exhibiting one matrix with zero trace: **two admissible
patches have exactly the same scalar QGT at the origin, but one has nonzero traceless
curvature and different symmetric matrix data while the other has zero
curvature.** The scalar array cannot distinguish them. This does not deny that
the matrix formulas are established literature, and it does not claim that
scalar $Q$ is the only invariant obtainable from arbitrary products of $P$ and
its derivatives.

## 4. Mixed-state comparator: signs, support, and normalization

### 4.1 SLD/Bures pair — REUSED-known, independently checked signs

For a fixed smooth full-rank density path, use
$$
\partial_\mu\rho=\frac12\{L_\mu,\rho\},\qquad
Q^\rho_{\mu\nu}=\frac14\operatorname{Tr}(\rho L_\mu L_\nu),
$$
$$
F^Q_{\mu\nu}=\frac12\operatorname{Tr}(\rho\{L_\mu,L_\nu\}),\qquad
C_{\mu\nu}=\operatorname{Tr}(\rho[L_\mu,L_\nu]).
$$
Algebra gives
$$
\boxed{Q^\rho_{\mu\nu}=\frac{F^Q_{\mu\nu}}4+\frac{C_{\mu\nu}}8
 =g^B_{\mu\nu}-\frac{i}{2}\Omega^{\rm mean}_{\mu\nu},\qquad
 \Omega^{\rm mean}_{\mu\nu}=\frac{i}{4}C_{\mu\nu},}
$$
where $g^B=\operatorname{Re}Q^\rho=F^Q/4$ and
$\Omega^{\rm mean}=-2\operatorname{Im}Q^\rho$. In the eigenbasis, positive
denominators give
$$L_{\mu,ij}=\frac{2\partial_\mu\rho_{ij}}{\lambda_i+\lambda_j},\qquad
 g^B_{\mu\nu}=\frac12\sum_{ij}
 \frac{\partial_\mu\rho_{ij}\partial_\nu\rho_{ji}}{\lambda_i+\lambda_j}.
$$
The latter is Hou et al. Eq. (41), **not Eq. (42)**; Eq. (42) is the
purification-distance definition. Wang et al. Eqs. (4), (5), (16), (24), (25)
give the matching SLD, QFI, curvature, and QGT conventions.

**Signed COUNTEREXAMPLE.** Take
$$
\rho=\operatorname{diag}(3/4,1/4),\qquad L_1=\sigma_x,\qquad L_2=\sigma_y.
$$
These are actual SLDs for $\partial_1\rho=L_1/2$ and $\partial_2\rho=L_2/2$. Exact arithmetic
yields
$$
Q^\rho_{12}=\frac{i}{8},\qquad F^Q_{12}=0,\qquad C_{12}=i,\qquad
\Omega^{\rm mean}_{12}=-\frac14.
$$
The false formula $F^Q/4-iC/8$ instead returns the real number $1/8$. This test
is sensitive to both sign and normalization, unlike an absolute-value gate.

### 4.2 Conditional uniform-support specialization

**CONDITIONAL extension (proved under these exact hypotheses).** On fixed rank-$k$
support, let $\rho=P/k$, let $V,W$ be allowed real off-diagonal support tangents,
and choose the support-compatible SLDs $L_V=2V,L_W=2W$. Then
$$
\partial\rho=V/k=\frac12\{\rho,L_V\},\qquad
Q^\rho(V,W)=\frac1kQ_\Pi(V,W),
$$
$$
g^B=\frac1k g_\Pi,\qquad F^Q(V,V)=\frac4k g_\Pi(V,V),\qquad
\Omega^{\rm mean}=\frac1k\Omega_\Pi.
$$
The $F_Q=4g/k$ statement is therefore not a universal rank multiplier: it uses
the uniform populations, fixed support, and these tangent/SLD conventions.
General mixed paths have population-dependent weights. At zero denominators,
the full-rank pair sum is not to be extended silently; support-compatible
blocks require $D_{ij}=0$ whenever $\lambda_i=\lambda_j=0$, and generalized SLD
choices/support conventions must be stated.

The exact rank-two script control has $Q_\Pi(V,W)=-i$,
$\Omega_\Pi(V,W)=2$, $g_\Pi(V,V)=1$, and returns
$Q^\rho=-i/2$, $\Omega^{\rm mean}=1$, $F^Q(V,V)=2$, agreeing with $k=2$.

Finally, the **mean-Uhlmann/SLD curvature is not Hou's scalar Uhlmann form**.
Hou §III.7, Eq. (77), sets the latter to zero in its finite-dimensional ordinary
trace-preserving setting. That does not make the generally nonzero
$\Omega^{\rm mean}$ above zero, and it supplies no entropy or thermodynamic
implication.

## 5. Boundaries and decisive next tests

* The third derivative order is not an oscillator-moment exponent. D3's
  $S(k)=2M(k+1)$ bridge uses a separate spectral response carrier and positive
  gaps. No chemical, entropy, or universal time law follows here.
* The matrix pair does not supply a layer decomposition, a non-Abelian flag
  connection, or a Chern continuation theorem. D2's layer report remains the
  carrier for those statements.
* None of $Q^\nabla,E,F,G$ is a spacetime metric or Einstein curvature.
  Covariant differentiation on a parameter base is the only comparison used.
* No Lean artifact was produced or claimed in this lane. The proofs above are
  ordinary algebra/differential geometry with exact SymPy controls.

**OPEN / exact next tests.**

1. **Global independence:** construct or read a complete example of two maps
   with the same $g,\Omega$ but different $E$, not merely a pointwise nonzero
   remainder. Test: independently reproduce the metric/curvature coincidence
   and evaluate $E$ in regular coordinates before claiming functional
   independence.
2. **Non-Abelian third rung:** define a frame-covariant third object using a
   declared connection on both the base and Stiefel bundle. Test: transform it
   under a non-constant $U(2)$ gauge and a nonlinear base reparametrization,
   then check that its trace recovers (N). MAM (31) alone is not this theorem.
3. **Degenerate-base repair:** if $\det g=0$, either supply an independent
   regular connection or restrict to a regular quotient/radical treatment.
   Test: run the $P(x,y)=P(x)$ control and verify that no unguarded `$g^{-1}$`
   or wall inference enters the computation.
4. **Rank boundary:** independently test a rank-changing density path against
   the chosen support convention. Test: compare limiting full-rank SLD/Bures
   and mean-curvature expressions with the boundary definition rather than
   assigning divergent `$0^{-1}$` terms a value.

## 6. Reproduction

From the project root:
```bash
PYTHONDONTWRITEBYTECODE=1 python3 \
  research/iqgt-ladder/higher-order/higher_order_checks.py \
  > research/iqgt-ladder/higher-order/higher_order_checks.json
```
Observed on 2026-12-18: exit 0, final JSON `"status": "PASS"`, Python 3.12.14,
SymPy 1.14.0. The exact assertions cover affine/nonlinear coordinate changes,
the unit-gap non-immersion, every spherical derivative/covariant identity,
round-sphere vanishing, qutrit nonzero remainder and connection, both Stiefel
patches and their Gram normalization, the SLD sign counterexample, the Bures
pair sum, and the rank-two support normalization. No floating-point experiment
is promoted to proof. Source URLs, hashes, and access limits are in
[SOURCES.md](SOURCES.md).
