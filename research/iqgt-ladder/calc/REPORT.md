# D5 — exact models and countertests for IQGT / ladder geometry

**Lane scope.** Small explicit models, independent arithmetic, and negative controls.
Every computational statement below is reproduced by `exact_models.py`; its canonical
output is `exact_models.out.json`. The present suite has **109 exact assertions,
PASS**. It uses no random samples and no floating-point approximation.

**Status vocabulary.** `REUSED-known` means the general statement is established
literature or is already in the supplied corrected proposition, and this lane only
recomputes a special case. `PROVED-new` means a new explicit fixture or derivation
in this work, proved by the displayed finite algebra, **not** a literature-priority
claim. `COUNTEREXAMPLE` refutes only the displayed overstatement. None of these
results is Lean-formalized.

Conventions throughout are
$$
Q_P(A,B)=\operatorname{Tr}(PA^\dagger B)=g(A,B)-\frac i2\Omega(A,B),\qquad
\Omega(A,B)=i\operatorname{Tr}(P[A,B]),
$$
and, for real off-diagonal tangents, $g(V,W)=\operatorname{Tr}(VW)/2$.
For an orthogonal projector $P$, $R=I-P$ and $J_PV=i[P,V]$.

## 1. Results ledger

| Item | Status | Exact conclusion and scope |
|---|---|---|
| Qubit partner family | **REUSED-known; independently derived** | $W=aV+bJ_PV$ is self-adjoint and gives $\Omega=2b$, $\det G=b^2$ at the north-pole qubit with $V=\sigma_x$. Positive signed saturation has $b\ge0$; $b<0$ reverses orientation. Literal $iV$ is anti-Hermitian. |
| Zero tangent | **COUNTEREXAMPLE to an unguarded “iff partner” wording** | At $V=0,W=\sigma_x$, $\Omega=0$ and $\det G=0$, so the absolute inequality is equality, but $W\ne aV+bJ_PV=0$. The partner classification must retain $V\ne0$ or add the zero case separately. |
| Rank normalization | **REUSED-known; exact rank-two control** | With $\rho=P/k,L=2V$, $Q_\rho=Q_P/k$ and $F_Q=4g/k$ on the specified tangent. Duplicating a qubit twice doubles projector $Q$, while the normalized mixed-state $Q$ is unchanged. |
| Fixed-total induced layers | **PROVED-new explicit fixture of a known decomposition** | Two layers have $Q_1=i,Q_2=-i$, $Q=0$, $(\Omega_1,\Omega_2,\Omega)=(-2,2,0)$. The full bound is $4$, with per-layer slack $S=0$, signed-cancellation slack $T=4$, Minkowski slack $M=0$. A nonzero total tangent also has an exactly zero induced first layer. |
| Moving layers | **REUSED-known formula; exact negative control** | An internal rotation has $g_1=g_2=1/4$, $\operatorname{Tr}(P_1'P_2')=-1/2$, and $g_1+g_2+\operatorname{Tr}(P_1'P_2')=0$. Its moving-layer terms are not $L_\alpha(dP)=0$, so there is no conflict with fixed-total induced additivity. |
| Wall exchange versus Gram loss | **REUSED-known wall; PROVED-new added Gram-null tangent pair** | The exact sphere model has $\deg n_\mu=1$ for $|\mu|<1$, $0$ for $|\mu|>1$, and $C_s=-s\deg n_\mu$. A separately chosen nonzero tangent pair has $\det G=\mu^4\det G_{\theta\phi}$, hence Gram loss at $\mu=0$ inside the nonzero-Chern chamber. Chern jumps occur only at $\mu=\pm1$, where the smooth rank-one projectors fail to exist. |
| Rank-3 arrays | **REUSED-known general formulas; PROVED-new exact fixtures** | A nonlinear coordinate change with unit pointwise Jacobian changes the ordinary third array. The explicitly transformed connection Hessian repairs it. A separate stereographic qubit satisfies both derivative identities with nonzero metric and curvature derivatives. |
| Traceless non-Abelian sector | **COUNTEREXAMPLE, new global Stiefel frame** | An explicit orthonormal $4\times2$ frame gives $F_{xy}\ne0$, $\operatorname{tr}F_{xy}=0$, $\operatorname{tr}(F_{xy}^2)=8$, while scalar projector $Q_{xy}=\Omega_{xy}=0$. The traced scalar QGT cannot recover full internal curvature. |
| Mixed-state SLD sign | **COUNTEREXAMPLE and REUSED-known normalization, symbolically extended** | For $\rho=\operatorname{diag}(p,1-p)$, $L_x=\sigma_x,L_y=\sigma_y$, $Q=i(2p-1)/4$. The identity is $Q=F/4+C/8$; with $\Omega=iC/4$, equivalently $Q=F/4-i\Omega/2$. The tempting $F/4-iC/8$ is wrong; at $p=3/4$ it gives $1/8$ instead of $i/8$. |
| Rank-deficient SLD support | **COUNTEREXAMPLE to boundary uniqueness** | At $P=\operatorname{diag}(1,0)$, $L=\begin{pmatrix}0&1\\1&\ell\end{pmatrix}$ solves the same $x$-SLD equation for every real $\ell$. Full-rank uniqueness cannot be silently extended to the boundary. |
| Oblique positivity/bounds | **COUNTEREXAMPLE, new exact witnesses** | For an idempotent of algebraic gap $1$, genuine algebraic tangents give raw $h_\Pi(V,V)=-1$ and $h_R(V,V)=-1/4$. Gap alone does not repair positivity. Explicit orthogonal-range and $G$-inner-product repairs are recorded. |

The table deliberately does **not** infer an entropy law, a chemical/time law,
a spacetime metric, a Chern jump from Gram loss, or a universal obstruction to
transport. There is no conjectural physical claim in this lane.

## 2. Saturation, orientation, zero cases, and normalization

### 2.1 Exact qubit arithmetic

Take
$$
P=\begin{pmatrix}1&0\\0&0\end{pmatrix},\qquad V=\sigma_x,\qquad
J_PV=-\sigma_y,\qquad W=aV+bJ_PV
=\begin{pmatrix}0&a+ib\\a-ib&0\end{pmatrix}.
$$
Thus $W$ is self-adjoint for real $a,b$. With $S_A=RAP$,
$$
S_V=\begin{pmatrix}0&0\\1&0\end{pmatrix},\qquad
S_W=(a-ib)S_V.
$$
Direct trace evaluation gives
$$
Q(V,W)=a-ib,\qquad g(V,V)=1,\quad g(V,W)=a,\quad
 g(W,W)=a^2+b^2,
$$
$$
\Omega(V,W)=2b,\qquad \det G=b^2.
$$
Consequently $|\Omega|=2\sqrt{\det G}$ for both orientations. The signed
statement $\Omega=2\sqrt{\det G}$ holds exactly when $b\ge0$. Nonzero
curvature saturation requires $b\ne0$. The matrix identity
$(iV)^\dagger=-iV$ is the explicit reason not to use literal $iV$ as a real
self-adjoint partner.

For a coordinate-independent check, let $P=(I+\mathbf n\cdot\sigma)/2$,
$V=\mathbf v\cdot\sigma$, $\mathbf n\cdot\mathbf v=0$, and similarly for
$W$. Then
$$
J_PV=-(\mathbf n\times\mathbf v)\cdot\sigma,\qquad
 g(V,W)=\mathbf v\cdot\mathbf w,\qquad
 \Omega(V,W)=-2\mathbf n\cdot(\mathbf v\times\mathbf w).
$$
This agrees with the displayed signs.

The zero case is not a technicality that can be hidden by “nonzero curvature.”
At $V=0,W=\sigma_x$, both sides of the absolute inequality vanish although
$W$ is nonzero. Thus the linear-dependence/partner classification needs either
$V\ne0$ or a separate trivial-zero clause.

### 2.2 Rank-$k$ normalization is attached to $\rho=P/k$

For real off-diagonal $V,W$, the SLD equation for $\rho=P/k$ and
$D_\mu=V_\mu/k$ is solved by $L_\mu=2V_\mu$, since
$\{P,V\}=V$. It follows that
$$
Q_\rho=\frac14\operatorname{Tr}(\rho L_VL_W)=\frac1kQ_P,
\qquad F_Q=4\operatorname{Re}Q_\rho(V,V)=\frac{4g(V,V)}k.
$$
The script realizes this with $P=P_0\oplus P_0$, $V=\sigma_x\oplus\sigma_x$,
$W=\sigma_y\oplus\sigma_y$: projector $Q_{xy}=2i$, normalized mixed
$Q_{xy}=i$, and $F_{xx}=4=4g_{xx}/2$. This is not a claim that every
normalization of every rank-$k$ state gives the same equation.

## 3. Induced layers, slack, and genuinely moving layers

In basis order $(0,1,2,3)$, let
$$
P_1=E_{00},\quad P_2=E_{11},\quad P=P_1+P_2,\quad R=I-P,
$$
$$
V_1=E_{02}+E_{20},\quad W_1=-iE_{02}+iE_{20},\quad
V_2=E_{13}+E_{31},\quad W_2=iE_{13}-iE_{31}.
$$
For $V=V_1+V_2,W=W_1+W_2$, the induced tangents
$L_\alpha(A)=P_\alpha AR+RAP_\alpha$ are exactly $V_\alpha,W_\alpha$.
Their layer values and the total are
$$
Q_1=i,\quad Q_2=-i,\quad Q=0;\qquad
\Omega_1=-2,\quad\Omega_2=2,\quad\Omega=0.
$$
Meanwhile $g(V,V)=g(W,W)=2$, $g(V,W)=0$, so $D=4$.
Each layer has $D_\alpha=1$ and saturates its own absolute bound. Therefore
$$
S=\sum_\alpha(2\sqrt{D_\alpha}-|\Omega_\alpha|)=0,
$$
$$
T=|\Omega_1|+|\Omega_2|-|\Omega_1+\Omega_2|=4,
$$
$$
M=2\sqrt D-\sum_\alpha2\sqrt{D_\alpha}=0,
\qquad S+T+M=4=2\sqrt D-|\Omega|.
$$
This is an exact separation of signed cancellation from Gram slack and from the
Minkowski deficit. Also $L_1(V_2)=0$ although $V_2\ne0$ and
$g_P(V_2,V_2)=1$; raw per-layer rigidity is not total rigidity.

A different warning is needed for moving layers. Put
$$
P_1(t)=\frac12\begin{pmatrix}
1+\cos t&\sin t\\\sin t&1-\cos t
\end{pmatrix},\qquad P_2(t)=I-P_1(t).
$$
Then $P=P_1+P_2=I$ is fixed and $dP=0$, but
$$
g_{P_1}(P_1',P_1')=g_{P_2}(P_2',P_2')=\frac14,
\qquad \operatorname{Tr}(P_1'P_2')=-\frac12.
$$
The own-layer metric sum $1/2$ is not total $g_P=0$; including the known
cross term gives zero. Nor does this contradict Section 3's fixed-total induced
identity: $P_\alpha'$ moves with $P_\alpha$, whereas
$L_\alpha(dP)=L_\alpha(0)=0$. Conflating those two statements recreates the
very layer error the corrected proposition warns against. This one-parameter
model cannot test internal Berry curvature; the two-direction fixtures in
`research/iqgt-ladder/layers/REPORT.md` are needed for that separate point.

## 4. A true wall exchange with a separate Gram-null event

Let $q=\mathbf u(\theta,\phi)\in S^2$ and
$$
H_\mu(q)=(q-\mu e_z)\cdot\sigma,\qquad
r^2=1-2\mu\cos\theta+\mu^2,\qquad
\mathbf n_\mu=\frac{\mathbf u-\mu e_z}{r},\qquad
P_s=\frac{I+s\mathbf n_\mu\cdot\sigma}{2}.
$$
Away from $\mu=\pm1$, $r$ never vanishes on the sphere. Direct projector
arithmetic gives the **component**
$$
\Omega_s(\partial_\theta,\partial_\phi)
=i\operatorname{Tr}P_s[P_{s,\theta},P_{s,\phi}]
=-\frac{s}{2}\frac{(1-\mu\cos\theta)\sin\theta}{r^3}.
$$
Writing components avoids any ambiguous factor-of-two convention in a vector
expression containing $d\mathbf n\wedge d\mathbf n$.

To compute the degree without numerical integration, set $u=\cos\theta$.
Since
$$
\frac{d}{du}\frac{u-\mu}{\sqrt{1-2\mu u+\mu^2}}
=\frac{1-\mu u}{(1-2\mu u+\mu^2)^{3/2}},
$$
the angular integral reduces to
$$
I(\mu)=\int_{-1}^1\frac{1-\mu u}{(1-2\mu u+\mu^2)^{3/2}}\,du
=\frac{1-\mu}{|1-\mu|}+\frac{1+\mu}{|1+\mu|}
=\begin{cases}2,&|\mu|<1,\\0,&|\mu|>1.\end{cases}
$$
Thus $\deg n_\mu=I/2$ and
$$
C_s=\frac1{2\pi}\int\Omega_s(\partial_\theta,\partial_\phi)\,d\theta\,d\phi
=-s I/2=-s\deg n_\mu.
$$
The two bands therefore have
$$
(C_+,C_-)=\begin{cases}(0,0),&|\mu|>1,\$-1,+1),&|\mu|<1.
\end{cases}
$$
As $\mu$ increases, their jumps are $(-1,+1)$ at $-1$ and $(+1,-1)$
at $+1$, while $C_++C_-=0$ in each smooth chamber. At either wall there is
one gapless $q$, so no value is assigned to a nonexistent smooth rank-one
bundle.

Now choose, at the same off-wall projectors,
$$
A=P_{s,\theta},\quad B=P_{s,\phi},\qquad
V=A+\mu B,\quad W=(1-\mu)A+\mu B.
$$
The coefficient matrix from $(A,B)$ to $(V,W)$ has determinant $\mu^2$.
Consequently
$$
\det G_{VW}=\mu^4\det G_{AB},\qquad
\det G_{AB}=\frac{(1-\mu\cos\theta)^2\sin^2\theta}{16r^6}.
$$
At $\mu=0$ and generic $(\theta,\phi)$, $V=W=A\ne0$, so this is genuine
tangent-pair Gram degeneracy, not a zero Hamiltonian or a zero chart vector.
Nevertheless $C_s=-s$ on both sides of $\mu=0$. The example separates a
pointwise selected-pair event from the true bundle jumps at $\mu=\pm1$.
It does not prove that every gap closing forces a jump.

## 5. Higher-index information: ordinary array, covariance, and nonzero signs

### 5.1 One-parameter nonlinear-coordinate countertest

Define
$$
f(x)=x+\frac a2x^2,\qquad
P(x)=\frac12(I+\sin f\,\sigma_x+\cos f\,\sigma_z).
$$
At $x=0$,
$$
P=\begin{pmatrix}1&0\\0&0\end{pmatrix},\qquad
P_x=\frac12\sigma_x,\qquad
P_{xx}=\frac a2\sigma_x-\frac12\sigma_z.
$$
For $C=\operatorname{Tr}(PP_xP_{xx})$, exact multiplication yields
$$
C_x=\frac a4,\qquad g_{xx}=\frac14,\qquad
\partial_xg_{xx}=\frac a2=2\operatorname{Re}C_x.
$$
Under $x=y+by^2$, $dx/dy|_0=1$ but
$$
C_y=\frac a4+\frac b2.
$$
In particular, $a=0$ changes $C$ from $0$ to $b/2$ under a nonlinear
coordinate change with unit Jacobian. Under the affine scaling $x=cy$,
the homogeneous law $C_y=c^3C_x$ does hold.

For an explicitly supplied base connection, use
$$
C^\nabla=\operatorname{Tr}\big[P P_x(P_{xx}-\Gamma P_x)\big].
$$
At the point, the 1D connection transformation is
$\Gamma_y=2b+\Gamma_x$. If $\Gamma_x=\gamma$, then both charts return
$$
C_x^\nabla=C_y^\nabla=\frac{a-\gamma}{4}.
$$
This is an exact fixture of the connection repair, not a new claim to invent
higher-order projector geometry or a substitute for the general tensor proof.

### 5.2 Two-parameter derivative identities with nonzero witnesses

For the stereographic qubit
$$
\mathbf n(x,y)=\frac{(2x,2y,1-x^2-y^2)}{1+x^2+y^2},
\qquad P=(I+\mathbf n\cdot\sigma)/2,
$$
all derivatives at $(x,y)=(1,2)$ are rational. There
$\mathbf n=(2/3,2/3,-2/3)$ and
$$
P=\begin{pmatrix}1/6&1/6-i/3\\1/6+i/3&5/6\end{pmatrix}.
$$
With $Q_{\alpha;\beta\gamma}=\operatorname{Tr}(PP_\alpha P_{\beta\gamma})$,
the rank-two values are
$$
Q_{xx}=Q_{yy}=\frac1{36},\qquad Q_{xy}=\frac i{36},\quad Q_{yx}=-\frac i{36}.
$$
The third array is
$$
\begin{array}{c|c|c|c|c}
Q_{x;xx}&Q_{x;xy}=Q_{x;yx}&Q_{x;yy}&Q_{y;xx}&Q_{y;xy}=Q_{y;yx}\\ \hline
-1/108+i/54&-1/54-i/108&1/108-i/54&1/54+i/108&-1/108+i/54
\end{array}
$$
and $Q_{y;yy}=-1/54-i/108$. All eight specializations of
$$
\partial_\alpha g_{\beta\gamma}
=\operatorname{Re}(Q_{\beta;\alpha\gamma}+Q_{\gamma;\alpha\beta})
$$
and all eight ordered-index specializations of
$$
\partial_\alpha\Omega_{\beta\gamma}
=-2\operatorname{Im}(Q_{\beta;\alpha\gamma}-Q_{\gamma;\alpha\beta})
$$
are asserted exactly. In particular,
$\partial_xg_{xx}=-1/54$ and the sign-sensitive curvature tests contain
$$
\partial_x\Omega_{xy}=\frac1{27},\qquad
\partial_y\Omega_{xy}=\frac2{27}.
$$
Thus these tests are not vacuous $0=0$ checks. The general identities are
source-reported established projector calculus; only this exact fixture and its
independent verification are contributed here.

## 6. Full non-Abelian loss in a globally orthonormal frame

Let
$$
B=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad
U(x,y)=\frac1{\sqrt{1+x^2+y^2}}
\begin{pmatrix}I_2\\xI_2+yB\end{pmatrix}.
$$
Because $B^\dagger=-B$ and $B^\dagger B=I_2$, the $xy$ cross terms cancel
and $U^\dagger U=I_2$ identically, not merely at the origin. Set $P=UU^\dagger$.
At the origin,
$$
U_x=\begin{pmatrix}0\\I_2\end{pmatrix},\qquad
U_y=\begin{pmatrix}0\\B\end{pmatrix},\qquad I-P=\operatorname{diag}(0,0,I_2).
$$
For $Q^{\rm cov}_{xy}=U_x^\dagger(I-P)U_y$, this gives
$$
Q^{\rm cov}_{xy}=B,\qquad Q^{\rm cov}_{yx}=-B,\qquad
F_{xy}=i(Q^{\rm cov}_{xy}-Q^{\rm cov}_{yx})=2iB
=\begin{pmatrix}0&2i\\-2i&0\end{pmatrix}.
$$
Therefore
$$
F_{xy}^\dagger=F_{xy},\qquad \operatorname{tr}F_{xy}=0,\qquad
F_{xy}^2=4I_2,\qquad \operatorname{tr}(F_{xy}^2)=8.
$$
Yet $\operatorname{Tr}(PP_xP_y)=\operatorname{tr}B=0$ and
$i\operatorname{Tr}(P[P_x,P_y])=\operatorname{tr}F_{xy}=0$.
This is a direct information-loss counterexample. It neither denies the earlier
matrix-QGT literature nor claims that scalar and matrix conventions are identical.
It isolates the traceless-curvature sector only: here the symmetric matrix
$G_{xy}=(Q^{\rm cov}_{xy}+Q^{\rm cov}_{yx})/2$ is zero, so this is not also a
separate matrix-metric-loss witness. The primary-source ledger at
`research/iqgt-ladder/sources/LEDGER.md` (MAM Eqs. 42–46) additionally requires
retaining matrix $G$ and warns that curvature does not recover the full frame
connection. Adding only traceless $F$ therefore does not complete rank-$m$
geometry.

## 7. Mixed states, signs, support, and oblique geometry

### 7.1 SLD signs and normalization

For $0<p<1$, let
$$
\rho=\operatorname{diag}(p,1-p),\qquad D_x=\frac12\sigma_x,
\quad D_y=\frac12\sigma_y,\quad L_x=\sigma_x,\quad L_y=\sigma_y.
$$
Then $D_\mu=\{\rho,L_\mu\}/2$ exactly. Define
$$
Q=\frac14\operatorname{Tr}(\rho L_xL_y),\qquad
F=\frac12\operatorname{Tr}(\rho\{L_x,L_y\}),\qquad
C=\operatorname{Tr}(\rho[L_x,L_y]),\qquad \Omega=\frac{iC}{4}.
$$
Direct evaluation gives
$$
Q=\frac{i(2p-1)}4,\qquad F=0,\qquad C=2i(2p-1),\qquad
\Omega=\frac12-p,
$$
and hence $Q=F/4+C/8=F/4-i\Omega/2$. By contrast,
$$
\frac F4-\frac{iC}{8}=\frac{2p-1}{4}
$$
is real. At $p=3/4$, the correct and wrong expressions are respectively
$i/8$ and $1/8$, so absolute-value or sign-blind tests do not repair this.

The Hou-convention Bures pair sum for $D_x$ has two off-diagonal terms,
each of squared magnitude $1/4$, and denominator $p+(1-p)=1$. Therefore
$g^B_{xx}=1/4$, equal to $\operatorname{Re}Q_{xx}$.
At $p=1$, the canonical off-diagonal choice recovers
$Q_P(\sigma_x/2,\sigma_y/2)=i/4$ and $\Omega=-1/2$.
This computation does **not** establish arbitrary rank-deficient mean-Uhlmann
continuity. Indeed, at $P=\operatorname{diag}(1,0)$,
$$
L_x(\ell)=\begin{pmatrix}0&1\\1&\ell\end{pmatrix}
$$
solves the same $x$-SLD equation for every real $\ell$: the kernel-kernel
entry is unconstrained. Support/tangent conventions must be stated separately.

### 7.2 Oblique positivity cannot be inferred from a gap

Take
$$
\Pi=\begin{pmatrix}1&1\\0&0\end{pmatrix},\qquad
R=I-\Pi=\begin{pmatrix}0&-1\\0&1\end{pmatrix}.
$$
These are complementary idempotents, with spectrum $\{0,1\}$ for $\Pi$.
The genuine algebraic-tangent conditions at $\Pi$ are
$\Pi V\Pi=RVR=0$. Two exact choices are
$$
V_\Pi=\begin{pmatrix}-1&4\\1&1\end{pmatrix},\qquad
V_R=\begin{pmatrix}-1&-1/2\\1&1\end{pmatrix}.
$$
Both satisfy the tangent conditions, yet
$$
\operatorname{Tr}(\Pi V_\Pi^\dagger V_\Pi)=-1,\qquad
\operatorname{Tr}(R V_R^\dagger V_R)=-\frac14.
$$
These witnesses lie in the algebraic complexified tangent of an idempotent, not
in the positive real orthogonal-projective tangent locus. They are precisely why
non-normal replacement geometry must be explicit.

For reference, the orthogonal projector onto the constant range is
$P=\operatorname{diag}(1,0)$. The alternative inner product
$$
G=R^\dagger R+\Pi^\dagger\Pi
=\begin{pmatrix}1&1\\1&3\end{pmatrix},\qquad
\operatorname{spec}G=\{2-\sqrt2,2+\sqrt2\},
$$
satisfies $G\Pi=\Pi^\dagger G$ and $G\ge(2-\sqrt2)I$, with
$2-\sqrt2>1/2$. Thus a repair is available, but raw positivity is not an
automatic consequence of the fixed algebraic gap. The constant smooth range
also shows that obliquity itself is no topological wall.

## 8. Proof/source/conjecture boundary and decisive next tests

### What is proved here

The identities in Sections 2–7 are finite exact algebra. The report gives the
matrices and the decisive trace/determinant/integration calculations, and the
script checks 109 exact residuals. The new two-chamber Gram/Chern separation,
the global non-Abelian frame, and the displayed oblique witnesses are proved
counterexamples/fixtures. **No theorem in this lane is Lean-formalized**, and no
global smooth manifold, general covariance, arbitrary-rank support, or entropy
result is claimed.

### What is source-reported / established literature

The real-complexified saturation theorem, induced-tangent decomposition, moving
layer metric cross term, smooth-bundle Chern continuation class, higher-order
projector derivative identities, matrix QGT, and SLD/Bures formulas are reused
from the supplied corrected proposition and the prior-art/moment anchors. The
script verifies special instances; it is not evidence of historical novelty.
D5 did not fetch or re-read the primary papers; its initial literature
attributions were source-reported through the local anchors. Before submission,
it read the compatible higher-index and non-Abelian source restrictions in
`research/iqgt-ladder/sources/LEDGER.md` and the moving-layer theorem in
`research/iqgt-ladder/layers/REPORT.md`. The dedicated source lane retains the
primary-source access/evidence burden for general attribution. No new
Yamagishi search, no all-$\chi$ bound, and no unrestricted Fisher-to-entropy
implication is made.

### What remains open or speculative

Nothing in these fixtures proves that Gram degeneracy is generally independent
of every other invariant, that every wall exchanges charge, that an arbitrary
non-normal Riesz problem has a unique preferred replacement geometry, or that
any mixed-state formula extends across rank change without extra support data.
No chemical, temporal, thermodynamic, Einstein-curvature, or combined-spacetime
interpretation is inferred. There is no new conjecture to smuggle into the
integrated paper.

### Exact decisive next tests

1. **Cold reproducibility:** run the script in a clean directory, compare its
   JSON byte-for-byte with `exact_models.out.json`, and verify the receipt hashes.
   A mutation should flip at least one named exact residual.
2. **Layer compatibility:** apply $L_\alpha$, not $P_\alpha AP_\alpha$, in
   any independent proof of the slack decomposition; test the moving-layer
   rotation against any claim that own-layer metrics are additive.
3. **Wall sign:** independently repeat the degree calculation in a south-pole
   eigenframe and require $C_+=-1,C_-=+1$ inside. Test $\mu=0$ as a
   non-jump and $\mu=\pm1$ as points where no smooth bundle value is assigned.
4. **Higher-index proof obligation:** extend the symbolic check to an arbitrary
   2D nonlinear coordinate map with the full two-index connection transformation.
   The present 1D repaired calculation and rational 2D derivative checks do not
   replace that general proof.
5. **Mixed support:** formulate the rank-deficient tangent/support restrictions,
   then test whether the selected generalized-SLD convention preserves every
   claimed pure-state limit. Do not infer uniqueness from the full-rank formula.
6. **Oblique repair:** compute the proposed $G$-adjoint form on the two exact
   negative witnesses and compare it with the orthogonal-range construction;
   reject any raw-form bound that still returns a negative diagonal value.

## 9. Reproduction

From this directory:
```bash
python3 exact_models.py > exact_models.out.json
```
Expected headline result:
```text
status = PASS
exact_assertions_passed = 109
python = 3.12.14
sympy = 1.14.0
```
The exact run receipt and content hashes are in `RUN_RECEIPT.txt`. No Lean
compilation, external network mutation, publication, or modification of the
read-only anchors/prior artifacts was performed.
