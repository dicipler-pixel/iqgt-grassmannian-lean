# Intrinsic quantum geometric tensor and the ladder of momentum

## Separated carriers, higher-order information, and exact counterexamples

**Working synthesis, 18 December 2026**  
**Status:** mathematical reconstruction and independent review; no publication,
priority, experimental-validation or complete-general-relativity claim.


### Abstract

This paper renews an **intrinsic quantum geometric tensor (IQGT)** programme
without requiring space and time to be unified in one metric carrier. Its first
object is an orthogonal spectral projector on a Hilbert space, not a spacetime
metric and not an arbitrary parameter matrix. The geometry is specified before
an eigenframe, coordinate choice or physical evolution law is chosen. For real
projector tangents the intrinsic tensor has the form $Q=g-i\Omega/2$, with the
sharp oriented-area bound $|\Omega|\le 2\sqrt{\det g}$. We give an exact
residual characterization of its deficit, including every zero and orientation
case. An abstract real-inner-product version of that identity is checked in
Lean; the projector/Frobenius instantiation is kept distinct as unfinished
scope.

The **ladder of momentum** is defined on positive spectral gaps and allowed
transition amplitudes. For matching conventions $S(k)=2\operatorname{pairSum}(k+1)$.
Moving its real index $k$ reweights one fixed spectrum rather than moving time.
Its effective gap $\rho_k=S(k+1)/S(k)$ increases by a normalized variance and
approaches the greatest active gap at positive infinity and the smallest at
negative infinity. The conditional IQGT rung is $g_{DD}=S(-3)/2$ for the
specified Sylvester response and polarization. This relation is exact, not a
new oscillator sum rule. Complete scalar moments do not determine signed
curvature: exact qutrit couplings share every scalar moment, including every
odd rung, yet one has $\Omega=-4$ and the other has $\Omega=0$.

For actual moving layers, an external induced jet is separated from an
internal flag jet. The internal QGT sum is real, so internal motion carries
metric cost while its signed Berry-curvature contribution cancels. This gives
an exact defect $Q_{\rm total}=\sum Q_{\rm own}-\mathcal I$, but no universal
ordering of the total and own-layer scalar bounds. A smooth degree-one sphere
map then demonstrates that an entire interior circle of Gram-null metric can
coexist with constant spectral gap and a nonzero Chern integral. Pointwise
Gram loss is not a bundle wall.

The tensor hunt is extended without renaming the literature. Ordinary rank-
three arrays require affine coordinates or a base-connection correction;
Levi–Civita correction can still leave imaginary extrinsic information. Scalar
QGT loses more than traceless non-Abelian curvature: it also loses symmetric
matrix data and frame-connection content. Exact Stiefel patches share scalar
QGT while having different matrix metrics and zero versus nonzero internal
curvature. Mixed SLD/Bures and uniform-support identities retain their own
sign and population conventions; full-rank formulas are not extended freely
through rank boundaries.

Finally we compare, without identifying, this reconstruction with Einstein's
operational transformations, Minkowski's explicit indefinite geometry and the
1916 covariant field equations. The common methodological content is carrier
selection, continuation hypotheses, normalization and falsification. It does
not supply a QGT-to-gravity, Chern-to-Bianchi or Fisher-to-entropy implication.
An explicit bath and its slow-driving model remain separate physical
hypotheses. Unrestricted entropy production is not claimed.

---

## 1. Which objects are allowed to speak

Let $X$ be a parameter space, $H(x)$ a Hamiltonian and
$\gamma:X\to\operatorname{Gr}(k,\mathcal H)$ a selected orthogonal projector
map. The slots

$$\text{base parameters }x,\qquad H(x),\qquad \gamma(x),\qquad
\text{physical evolution} \tag{1}$$

are distinct. The base may contain a coordinate called time, but this does not
put that coordinate inside the Grassmannian. Conversely, an intrinsic projector
need not select a physical clock, an occupation number or a dissipative process.
No two of these slots should trade under the same word “intrinsic.”

**The design rule.** Start with the carrier to be transported, with its rank,
regularity and connection class. Then compute in any convenient chart.
Coordinates may compress, hide or confuse this information; they do not change
the target carrier by being nonlinear or non-Euclidean.

### 1.1 Fixed tensor convention

At an orthogonal projector $\Pi$ on a Hilbert space, set $R=I-\Pi$. Upon the
complexified tangent, consider off-diagonal operators $A$ satisfying
$\Pi A\Pi=RAR=0$, and write $S_A=RA\Pi$. Real tangents additionally satisfy
$A=A^\dagger$. Then

$$Q_\Pi(A,B)=\operatorname{Tr}(\Pi A^\dagger B)
  =\langle S_A,S_B\rangle_{\rm HS}. \tag{2}$$

For real $V,W$,

$$Q_\Pi(V,W)=g_\Pi(V,W)-\frac i2\Omega_\Pi(V,W),\qquad
g_\Pi(V,W)=\frac12\operatorname{Tr}(VW). \tag{3}$$

Self-adjointness, used in the next identity, cannot be omitted:

$$\Omega_\Pi(V,W)=i\operatorname{Tr}(\Pi[V,W])
 =-2\operatorname{Im}Q_\Pi(V,W). \tag{4}$$

A common alternative convention $Q=g+i\Omega/2$ reverses $\Omega$, while
preserving the absolute determinant inequality. Sign-sensitive Berry/Chern
computations therefore require a calibrated frame, not only a magnitude gate.

The canonical complex structure on real tangents is

$$J_\Pi V=i[\Pi,V],\qquad S_{J_\Pi V}=-iS_V,$$
$$J_\Pi^2=-1,\qquad g(J_\Pi V,J_\Pi W)=g(V,W),\qquad
g(V,J_\Pi V)=0,$$
$$\Omega(V,W)=2g(J_\Pi V,W),\qquad \Omega(V,J_\Pi V)=2g(V,V). \tag{5}$$

At the standard qubit $P=\operatorname{diag}(1,0)$, $J_P\sigma_x=-\sigma_y$.
One has $Q(\sigma_x,\sigma_y)=i$ and $\Omega=-2$. Literal $iV$ is generally
anti-Hermitian, not a saturation partner in the real tangent. Universality of
two-band saturation comes from a one-complex-dimensional frame sector, not
mere rank one. In a three-level model, a rank-one projector admits disjoint
independent off-diagonal blocks and hence strict pairs.

### 1.2 A sharp bound as an exact residual

Set $X=J_\Pi V$, $r=g(V,V)$, $y=g(V,W)$ and $x=g(X,W)=\Omega(V,W)/2$.
Define

$$Z_0=rW-yV-xX. \tag{6}$$

The two inner products of $Z_0$ with $V$ and $X$ vanish. Exact bilinearity
then gives

$$\boxed{\;\lVert Z_0\rVert_g^2=r\bigl(rg(W,W)-y^2-x^2\bigr). \;} \tag{7}$$

For nonzero real $V$, divide by $r$, put $a=y/r$ and $b=\Omega/(2r)$. With
$D=g(V,V)g(W,W)-g(V,W)^2$,

$$\boxed{\;D-\frac{\Omega^2}{4}
  =r\left\lVert W-aV-bJ_\Pi V\right\rVert_g^2\ge0. \;} \tag{8}$$

This proves $|\Omega|\le2\sqrt D$ and turns saturation into a **necessary and
sufficient self-adjoint partner form** $W=aV+bJ_\Pi V$. The residual, not just
deficiency of a determinant, measures the squared distance from that partner.
It makes the orientation explicit: curvature has the sign of $b$.

The zero cases cannot be dropped into somebody’s quotient silently:

* $V=0$: inequality is $0=0$ for every real $W$, but the partner formula is not
  necessary, and $W$ need not vanish. The unscaled residual still vanishes.
* $V\ne0,W=0$: ordinary saturation with $a=b=0$.
* $V,W$ real-collinear: $b=0$ and ordinary $0=0$.
* nonzero-curvature saturation: $V\ne0$ and $b\ne0$.
* $a=0,b=1$ is the normalized positive-orientation right angle; $b=-1$
  reverses orientation.

**Status.** The determinant inequality and suitable-J saturation are established
literature, not claimed anew. The residual organization and normalized
coefficient recovery are new local proof bookkeeping here, not a global
novelty finding. The file `core/Residual.lean` (SHA-256
`4332ab20b5a9993306a9945234497f2e624be570e8519531120e945bf6dacad6`)
proves (7), its squared bound and its all-case residual criterion for an
abstract real inner-product space. Its five axiom reports contain only
`propext`, `Classical.choice` and `Quot.sound`. The additional projector
Frobenius instantiation, $J_\Pi$, and full metric/Chern interpretation are
**not** thereby Lean-proved.

### 1.3 Complexified and oblique exceptions constrain the statement

The full complexification needs care. At $\Pi=\operatorname{diag}(1,0)$ and
$A=E_{12},B=E_{21}$, one computes $Q(A,B)=0$ but
$i\operatorname{Tr}(\Pi[A,B])=i$. The raw commutator does not extend (4)
freely. If instead one defines $\Omega_{\rm HS}=-2\operatorname{Im}Q$, then
the Hermitian Cauchy–Schwarz bound survives, with a complex-proportionality
condition on the frame blocks and a possible null block to quotient out.
Neither route exports the real tangent simplification.

Positivity also fails on non-normal Riesz projectors. For
$$\Pi=\begin{pmatrix}1&1\\0&0\end{pmatrix},\qquad
 V_\Pi=\begin{pmatrix}-1&4\\1&1\end{pmatrix},$$
the algebraic tangent conditions hold, yet
$\operatorname{Tr}(\Pi V_\Pi^\dagger V_\Pi)=-1$. Its complementary idempotent
admits an analogous value $-1/4$. Thus a gap alone does not save a raw
oblique form. An orthogonal range projector or changed inner product repair
introduces a new geometric carrier with its own hypotheses; it does not
retroactively certify the naive one. Obliquity itself is not a Chern wall.

---

## 2. The oscillator ladder without a fictitious clock

### 2.1 Carrier and normalization

Choose a nondegenerate selected state $|0\rangle$, a complete allowed excited
resolution and positive cross-gaps $\Delta_m=E_m-E_0>0$. Write
$a_m=\langle m|D|0\rangle$ for one scalar Hermitian dipole $D$, and use the
fixed-polarization convention

$$f_m=2\Delta_m|a_m|^2,\qquad S(k)=\sum_m f_m\Delta_m^k. \tag{9}$$

A continuum must be included in the sum/integral whenever present. Degenerate
angular averages can introduce extra normalization factors, so the factor two
is a convention, not an invariant of all physical dipoles.

The existing spectral moment notation is
$$M(p)=\operatorname{pairSum}(p)=\sum_m|a_m|^2\Delta_m^p. \tag{10}$$

It follows immediately that
$$\boxed{S(k)=2M(k+1),\qquad M(-2)=S(-3)/2.} \tag{11}$$
These are normalized reindexing, not new theorems. Log-convexity
$M(p)^2\le M(p-1)M(p+1)$ is likewise reused Cauchy–Schwarz material. For a
nonzero finite positive measure, its exact defect has the useful form
$$M(p-r)M(p+r)-M(p)^2
 =\frac12\sum_{i,j}w_iw_j\Delta_i^{p-r}\Delta_j^{p-r}
 (\Delta_i^r-\Delta_j^r)^2\ge0. \tag{12}$$
The single-active-gap equality case is visible. Zero-weight channels and
repeated gaps do not spoil it.

Positive active support or suitable integrability is essential for negative
exponents. As one cutoff illustration, $d\mu(x)=x\,dx$ restricted to
$[\delta,1]$ gives
$$S_\delta(-2)=2(1-\delta),\qquad S_\delta(-3)=-2\log\delta.$$
The former tends to the finite value 2 and the latter diverges. A finite
ordinary polarizability rung therefore cannot manufacture a finite metric rung
without a floor or matching density condition.

### 2.2 The response tangent, with its signed perturbation

A dipole $D$ is not automatically a Grassmannian tangent. For
$$H(\lambda)=H_0+\lambda D,$$
first-order perturbation gives the response
$$\langle m|V_D|0\rangle=-\frac{a_m}{\Delta_m},\qquad
\langle0|V_D|m\rangle=-\frac{a_m^*}{\Delta_m}\quad(m\ne0). \tag{13}$$
Changing the field to $H_0-\lambda D$ changes both signs. The simultaneous
reversal of both tangent arguments leaves $Q,g,\Omega$ unchanged, but it does
not let one omit a consistent sign convention in a proof. Exact two-level
branch computation verifies (13), including the eigenvalue equation. This
is a declared convention with an exact regression test, rather than a sign silently inferred from spectral magnitudes.

Under a positive-gap, fixed selected-state hypothesis and these particular
couplings,
$$\boxed{g_{DD}=M(-2)=\frac12S(-3)=\beta_0.} \tag{14}$$
Here $\beta_0$ is non-adiabatic dipole polarizability in the matching Mitroy–
Safronova–Clark convention. The identification is valuable **conditional
cross-terminology**, not a new object or an unrestricted Fisher/dissipation
claim. Rank-$k$ occupied states, changing occupations and non-normal projectors
need separate blocks and separate proofs.

Below the smallest active gap the familiar expansion is local to that region:
$$\alpha(x)=S(-2)+x^2S(-4)+x^4S(-6)+\cdots. \tag{15}$$
It does not promise continuation through poles, nor reconstruct handedness
from scalar even rungs alone. Original PDF locators in the atomic review must
not be silently interchanged with automatically renumbered HTML locators.

### 2.3 The real ladder: variance-weighted effective gaps

On finite positive nonzero support define
$$\nu_k(m)=\frac{f_m\Delta_m^k}{S(k)},\qquad
 \rho_k=\frac{S(k+1)}{S(k)}=\mathbb E_{\nu_k}[\Delta]. \tag{16}$$
Each $\nu_k$ is a probability distribution on **one fixed spectrum**:
changing $k$ changes the weighting, not the atom and not elapsed time. At once,
$\Delta_{\min}\le\rho_k\le\Delta_{\max}$ and

$$\boxed{\;\rho_{k+1}-\rho_k
 =\frac{\operatorname{Var}_{\nu_k}(\Delta)}{\rho_k}
 =\frac{S(k+2)S(k)-S(k+1)^2}{S(k+1)S(k)}\ge0. \;} \tag{17}$$

Hence $\rho_k\to\Delta_{\min}$ as $k\to-\infty$ and
$\rho_k\to\Delta_{\max}$ as $k\to+\infty$. Two distinct active gaps make each
step strict; one active gap makes the whole sequence constant.

This is a mathematically honest staircase of weighting, not a chemical peel
clock and not a time variable. At the conditional IQGT rung,
$$\rho_{-3}=\frac{S(-2)}{S(-3)}=\frac{\alpha(0)}{2g_{DD}}. \tag{18}$$
The ratio of polarizability to metric belongs to the same tilted-mean gap
sequence. Describing it as additional “inertial time” would be a new physical
postulate, not a consequence of (18).

Spectral variations can likewise be separated from time dynamics:
$$\delta\log S(k)=\mathbb E_{\nu_k}[\delta\log f]
 +k\mathbb E_{\nu_k}[\delta\log\Delta]. \tag{19}$$
A change of fixed electron number, charge, occupation or Hamiltonian must be
declared before using this as a response formula. A differential in spectrum
space is not $d/dt$.

### 2.4 Information not recoverable from scalar rungs

In a common unit-gap three-level model let $V_x$ couple $|0\rangle$ equally to
two excited states. Give $V_y^A$ equal and $V_y^B$ opposite imaginary couplings.
Both have $g_{xx}=g_{yy}=2,g_{xy}=0$ and, for every real polarization and every
real $k$, exactly $S(k)=4(c^2+s^2)$. Yet
$$Q_{xy}^A=2i,\quad \Omega_{xy}^A=-4;\qquad
Q_{xy}^B=0,\quad \Omega_{xy}^B=0. \tag{20}$$

The first pair saturates ($|\Omega|=4$), the second is strict. Complete scalar
moment data cannot distinguish these models or recover their sign. A
handed-light or curvature observable needs additional tensor/coupling data,
not merely more scalar rungs. Scalar oscillator formulas remain useful—this is
a missing-information warning, not an attack on them.

Likewise single-rung nonuniqueness is explicit: at fixed $p_0$, replacing
$(\Delta_i,w_i)$ by $(c\Delta_i,c^{-p_0}w_i)$ leaves $M(p_0)$ unchanged and
scales $M(p)$ by $c^{p-p_0}$. At $p_0=-2$, $c=2$, one gets unchanged $M(-2)$
but quadrupled $M(0)$. Same selected rung; different weight distribution and
moment ladder.

Finally, Thomas–Reiche–Kuhn $S(0)=N$ has a fixed-particle hypothesis. Changing
the ion charge changes electron number, so a universal conserved budget across
ionization is not supplied by the fixed-$N$ theorem.

---

## 3. Moving layers: induced geometry versus internal motion

### 3.1 A corrected decomposition

Let $\Pi=\sum_\alpha P_\alpha$ be a finite mutually orthogonal orthogonal
split and $R=I-\Pi$. For a total complexified tangent $A$ define the induced
layer tangent
$$L_\alpha(A)=P_\alpha AR+RAP_\alpha. \tag{21}$$
Then
$$Q_{P_\alpha}(L_\alpha A,L_\alpha B)=\operatorname{Tr}(P_\alpha A^\dagger B),
\qquad Q_\Pi(A,B)=\sum_\alpha
 Q_{P_\alpha}(L_\alpha A,L_\alpha B). \tag{22}$$
This is a Parseval decomposition of frame blocks, not the compressed sum
$\sum Q_{P_\alpha}(P_\alpha AP_\alpha)$; the latter is zero on real tangents.
It gives induced-row scalar bounds, not a proof that every own-layer metric
adds without a cross term.

### 3.2 The exact moving-jet defect

For smoothly varying layers and two real parameters, write
$V_\alpha=\partial_xP_\alpha$, $W_\alpha=\partial_yP_\alpha$, and
$$E_\alpha=L_\alpha(V),\ F_\alpha=L_\alpha(W),\qquad
I_\alpha=V_\alpha-E_\alpha,\ J_\alpha=W_\alpha-F_\alpha. \tag{23}$$
The external and internal terms are real tangents at $P_\alpha$, and
$$\sum_\alpha E_\alpha=\partial_x\Pi,\qquad \sum_\alpha I_\alpha=0.$$
External/internal cross traces vanish, yielding
$$Q_{P_\alpha}(V_\alpha,W_\alpha)
=Q_{P_\alpha}(E_\alpha,F_\alpha)+Q_{P_\alpha}(I_\alpha,J_\alpha).$$
Consequently, with $\mathcal I=\sum_\alpha Q_{P_\alpha}(I_\alpha,J_\alpha)$,
$$\boxed{\;Q_\Pi(V,W)=\sum_\alpha Q_{P_\alpha}(V_\alpha,W_\alpha)
 -\mathcal I(V,W). \;} \tag{24}$$

To show that $\mathcal I$ is real, take rectangular cross-layer blocks
$A_{\alpha\beta}=P_\alpha I_\beta P_\beta$ and
$B_{\alpha\beta}=P_\alpha J_\beta P_\beta$. The zero internal sums imply
$A_{\alpha\beta}+A_{\beta\alpha}^\dagger=0$, and likewise for $B$. Pairing
opposite ordered directions gives
$$\boxed{\;\mathcal I(V,W)=\sum_{\alpha<\beta}
 2\operatorname{Re}\operatorname{Tr}(A_{\alpha\beta}^\dagger B_{\alpha\beta}).\;}
  \tag{25}$$

The essential distinction is now exact: **own-layer curvatures add, while
internal metric costs subtract from the total**. Internal Berry curvature can
be nonzero in each layer but cancel in total. This is not the same assertion as
(22), where the induced tangent is constructed from the total input rather
than from independent layer paths.

For real Gram matrices, $C^{\rm own}_\alpha=C^{\rm ext}_\alpha+C^{\rm int}_\alpha$.
Because the last term is positive semidefinite,
$\sqrt{\det C^{\rm ext}_\alpha}\le\sqrt{\det C^{\rm own}_\alpha}$, and the
induced-row bound is no larger than its total and actual-own counterparts.
There is no universal order between $B_{\rm own}$ and $B_\Pi$.

Two actual-path tests fix the direction:
* a pure internal sphere rotation has $B_\Pi=0$ but $B_{\rm own}=1$;
* two separately crossing layer paths can have $B_{\rm own}=0$ but $B_\Pi=4$.

This avoids both panes of false confidence: zero local external motion does
not render the moving layers inert, and zero individual layer determinant does
not erase a nonzero total determinant. A further audit example isolates
proportionality rather than phase cancellation. Let two disjoint layers have
$V=v_1+v_2$ and $W=J_\Pi v_1+2J_\Pi v_2$ in $\mathbb C^4$. Each
one-complex-block layer saturates with aligned curvature sign: their
$(D_\alpha,\Omega_\alpha)$ are $(1,2)$ and $(4,4)$, and the induced bound is
6. But the total has
$$g(V,V)=2,\quad g(W,W)=5,\quad g(V,W)=0,\quad
 \Omega(V,W)=6,\quad \det G=10,$$
so its bound is $2\sqrt{10}>6$. Thus layer-by-layer saturation with aligned
signs is still insufficient: the complex/$J$ ratios must also agree.
This extra example does not contradict the induced-row bound; it identifies
the Minkowski deficit rather than curvature cancellation as the missing part.

### 3.3 A genuine global non-immersion

On $\mathbb C\cup\{\infty\}$ with ordinary stereographic sphere coordinates,
take
$$\gamma(z)=z\left(5-\frac{10}{3}|z|^2+|z|^4\right),\qquad
 f(r)=r^5-\frac{10}{3}r^3+5r. \tag{26}$$
Then $f'(r)=5(r^2-1)^2\ge0$; $f$ is strictly increasing, $\gamma$ has degree
one, and the infinity chart is
$$\eta(\zeta)=\frac{\zeta|\zeta|^4}
 {1-\frac{10}{3}|\zeta|^2+5|\zeta|^4}.$$
Only the interior circle $r=1$ has derivative zero; hence $\gamma$ is
non-immersive on a full circle, not just a coordinate pole. Its ordinary two-
band projector remains smooth with spectral gap 2. Direct component
computation gives
$$g_{rr}=\frac{f'^2}{(1+f^2)^2},\qquad
 g_{\phi\phi}=\frac{f^2}{(1+f^2)^2},\qquad
 \Omega^s_{r\phi}=-\frac{2sff'}{(1+f^2)^2}. \tag{27}$$
At $r=1$, $g=\operatorname{diag}(0,576/5329)$ and $\Omega^s_{r\phi}=0$. Yet
$$\frac1{2\pi}\int\Omega^s
 =s\left[\frac1{1+f^2}\right]_0^\infty=-s. \tag{28}$$

**The global charge survives an entire metric-null row.** Local curvature
density can vanish on that row without a spectral wall or a bundle
discontinuity. This is the correct separation between pullback immersion and
bundle continuation; saturation can even hold identically along the radial
model. It does not imply that every singular continuation is harmless.

For contrast, the cap $\gamma_0=z/(1+|z|^2)$ has degree zero, but can have
nondegenerate nonconstant metric at an interior point. Topological triviality
does not imply constant embedding. A translated monopole remains the actual
continuation-wall example: selected projectors cannot be defined at the gap
closing, and the two bands exchange layer Chern charges $-1,+1$ while their
sum stays zero. No new wall QGT is assigned at the gap closing.

---

## 4. Higher-order geometry and what it adds

### 4.1 Broadly available hierarchy, carefully local coordinate scope

For a $C^3$ orthogonal projector with $D_\alpha=\partial_\alpha P$ and
$D_{\beta\gamma}=\partial_\beta\partial_\gamma P$, define
$$Q_{\alpha;\beta\gamma}
 =\operatorname{Tr}(P D_\alpha D_{\beta\gamma}). \tag{29}$$
An odd product of three off-diagonal tangents has zero diagonal blocks.
Differentiating the rank-two array therefore yields
$$\partial_\alpha Q_{\beta\gamma}
 =Q_{\beta;\alpha\gamma}+\overline{Q_{\gamma;\alpha\beta}}, \tag{30}$$
and hence
$$\partial_\alpha g_{\beta\gamma}
 =\operatorname{Re}(Q_{\beta;\alpha\gamma}+Q_{\gamma;\alpha\beta}),$$
$$\partial_\alpha\Omega_{\beta\gamma}
 =-2\operatorname{Im}(Q_{\beta;\alpha\gamma}-Q_{\gamma;\alpha\beta}).$$

These formulas and the higher projector hierarchy are established by
Avdoshkin–Popov and Mitscherling–Avdoshkin–Moore; they are not new IQGT
inventory. The genuine raw rank-three citation is Avdoshkin–Popov Eq. 32, not
only the symmetric-$T$ symplectic parametrization in Eq. 36. MAM Eq. 31 is a
two-state construction containing second and three-first-derivative terms,
not the base-coordinate repair below.

General base coordinates $x=x(y)$ give
$$Q^{(y)}_{a;bc}=J^\alpha_aJ^\beta_bJ^\gamma_cQ^{(x)}_{\alpha;\beta\gamma}
 +J^\alpha_aH^\delta_{bc}Q^{(x)}_{\alpha\delta}. \tag{31}$$
The Hessian term prevents ordinary third derivatives from being a general
(0,3) tensor. For $P(x)=(1+x^2)^{-1}[[1,x],[x,x^2]]$, $\operatorname{Tr}(PP_xP_{xx})$
changes from 0 at the origin to $2a$ under $x=y+ay^2$, even with pointwise
Jacobian one. Gauge invariance is not a substitute for base-coordinate
transformation.

With a declared base connection, use
$$\boxed{Q^\nabla_{\alpha;\beta\gamma}
 =\operatorname{Tr}\left[P D_\alpha
 \left(D_{\beta\gamma}-\Gamma^\delta_{\beta\gamma}D_\delta\right)\right].}
 \tag{32}$$
This genuinely transforms as a complex (0,3) tensor and depends on the chosen
connection. A difference of connections is itself a tensor, so the connection
has to be stated—not recruited invisibly after the fact. Affine changes are
the smaller alternative class that preserves the raw form. Changing to a flat
chart at a point makes the raw and corrected forms agree there.

### 4.2 Levi–Civita remainder, including nonzero extrinsic information

For nondegenerate base $g$, the metric can be inverted. From (30),
$$g_{\varepsilon\delta}\Gamma^\delta_{\beta\gamma}
 =\operatorname{Re}Q_{\varepsilon;\beta\gamma}. \tag{33}$$
The connection correction (32) therefore satisfies
$\operatorname{Re}Q^{\rm LC}=0$. Introducing the real remainder
$$E_{\alpha;\beta\gamma}=\widetilde\Gamma_{\alpha;\beta\gamma}
 -\Omega_{\alpha\delta}\Gamma^\delta_{\beta\gamma},
 \qquad Q^{\rm LC}_{\alpha;\beta\gamma}=-\frac i2E_{\alpha;\beta\gamma},
 \tag{34}$$
we see that $E$ keeps imaginary/extrinsic information rather than merely
renaming the lower Christoffel symbol. This $E$ is not automatically the fully
symmetric $T$ of Avdoshkin–Popov Eq. 36, whose symplectic inverse construction
requires nondegenerate $\omega$.

On round $\mathbb{CP}^1$, the eight corrected components vanish exactly,
although six raw components can be nonzero. Local intrinsicalness and absence
of raw third derivatives are thus not equivalent. On the other hand, at
$(x,y)=(1,0)$ on the normalized pure-state patch
$$\psi(x,y)=\frac{(1,x,x+iy)^\top}{\sqrt{1+2x^2+y^2}},$$
one gets $g=2I/9$, $\Omega_{xy}=-2/9$, and two nonzero corrected remainder
values
$$E_{x;xy}=E_{x;yx}=\frac19,\qquad E_{y;yy}=\frac29. \tag{35}$$

The Levi–Civita correction does not always erase extrinsic information. This
is a local nonzero witness, not yet two globally distinct maps with identical
$g,\Omega$ and different $E$. That stronger reconstruction remains open in the
present synthesis.

If base $g$ is singular, (33) cannot be inverted in the first place. A
non-immersive point with unit spectral gap illustrates why changing to an
external connection or a carefully scoped quotient is not optional decoration.
It is not a spectral catastrophe or a Chern jump by fiat.

### 4.3 Full non-Abelian information is not scalar completeness

Let $U$ be a local Stiefel frame, $U^\dagger U=I_k$, and put
$P=UU^\dagger$, $Z_\mu=(I-P)U_\mu$, and
$$\mathcal Q_{\mu\nu}=Z_\mu^\dagger Z_\nu,\qquad Q_{\mu\nu}
 =\operatorname{tr}\mathcal Q_{\mu\nu},$$
$$F_{\mu\nu}=i(\mathcal Q_{\mu\nu}-\mathcal Q_{\nu\mu}),\qquad
 G_{\mu\nu}=\tfrac12(\mathcal Q_{\mu\nu}+\mathcal Q_{\nu\mu}). \tag{36}$$
Then $\Omega_{\mu\nu}=\operatorname{tr}F_{\mu\nu}$. Scalar $g$ also retains
only a trace of $G$. The source warning is stronger than “traceless curvature
is missing”: $F$ alone does not generally recover the frame connection $A$,
and a full account names $\mathcal Q,F,G,A$ explicitly.

Two admissible rank-two Stiefel patches make the loss precise. Let $Y_B=(0;B)$
in $\mathbb C^2\oplus\mathbb C^2$, with the other normalized derivative $(0;I)$
in the same space and basis $U_0=(I;0)$. Take $B=R$ nilpotent, with a single 1
in the upper-right corner, and $B=S$ an off-diagonal matrix with entries
$1/\sqrt2$. In both cases the scalar QGT is $\operatorname{diag}(2,1)$ with zero
scalar $\Omega$ and the same scalar $g$. But $F^R\ne0$ and traceless, whereas
$F^S=0$; moreover $\mathcal Q^R_{yy}=\operatorname{diag}(0,1)$ versus
$\mathcal Q^S_{yy}=I/2$, and the symmetric matrix $G_{xy}$ differs as well.
Thus an identical scalar metric/curvature pair cannot distinguish them. No
unitary gauge choice makes these frame matrices identical.

This is a missing-information counterexample, not a denial of established
matrix-QGT literature and not a proof that arbitrary products of $P$ and
projector derivatives can produce no further scalar invariants. A future
Stiefel lift must say which information and which base/frame connections it
retains.

### 4.4 Mixed-state comparator without boundary overreach

For a smooth full-rank density path, define
$$\partial_\mu\rho=\tfrac12\{L_\mu,\rho\},\qquad
Q^\rho_{\mu\nu}=\tfrac14\operatorname{Tr}(\rho L_\mu L_\nu),$$
$$F^Q_{\mu\nu}=\tfrac12\operatorname{Tr}(\rho\{L_\mu,L_\nu\}),\qquad
 C_{\mu\nu}=\operatorname{Tr}(\rho[L_\mu,L_\nu]). \tag{37}$$
Then
$$Q^\rho=\frac{F^Q}{4}+\frac C8
 =g^B-\frac i2\Omega^{\rm mean},\qquad
 \Omega^{\rm mean}=\frac{i}{4}C.$$
At $\rho=\operatorname{diag}(3/4,1/4)$, $L_1=\sigma_x$ and $L_2=\sigma_y$,
this gives $Q=i/8$, $F^Q=0$, $C=i$ and $\Omega^{\rm mean}=-1/4$. The tempting
$F^Q/4-iC/8$ instead returns the real value $1/8$. This is an operative sign
and factor check.

On uniform fixed rank-$k$ support, let $\rho=\Pi/k$ and choose the
support-compatible SLD $L=2V$ for an allowed off-diagonal tangent $V$.
Then
$$Q^\rho(V,W)=\frac1kQ_\Pi(V,W),\qquad
 F_Q=\frac4k g_\Pi(V,V), \tag{38}$$
with $\Omega^{\rm mean}=\Omega_\Pi/k$. Fixed populations, tangent class and
SLD choice are essential. Boundary support makes some SLD entries arbitrary,
and zero denominators cannot be silently assigned finite values. The SLD or
mean-Uhlmann curvature is not the separately defined scalar Uhlmann form
from another chapter of the literature; confusion of labels would be a
category error.

---

## 5. The thread to Einstein: source comparison without unification

### 5.1 Operational covariance to explicit spacetime geometry

Einstein's 1905 paper supplies synchronization, relativity of simultaneity and
coordinate transformations, with spherical-light-wave compatibility. The
complete finite bilinear Minkowski invariant proved in our E1 module is a
modern strengthening, not a verbatim historical claim. The original facsimile
p.906 uses cosine in the outer denominator of its speed formula; the proofread
Wikisource sine variant gives $7/25$ rather than $7/16$ on the decisive test
and is not attributed to the original publication.

Explicit four-dimensional indefinite geometry belongs to the checked
Minkowski 1909 separate offprint rather than being silently read wholly into
Einstein 1905. That later discussion introduces world points/lines, its $G_c$
group and proper time, and explicitly credits Einstein for equal treatment of
$t,t'$. This accurate separation matters for IQGT’s design choice: a spectral
projector and its indeterminations need not be Minkowski’s combined spacetime.

In 1913 the Entwurf presents Riemann machinery but leaves the final generally
covariant second-order gravitational problem unresolved. November 1915 revises
matter and coordinate hypotheses. The literal intermediate Mercury displays
give $5/4$, whereas the root-relation correction gives the printed $3/4$.
The 25 November source equation no longer requires the earlier trace-free
matter assumption. Four-dimensional trace algebra, not geometry by label,
proves its equivalence to the modern trace-reversed form under the proper
inverse. In 1916, equation (53) retains its source presentation and
unimodular-coordinate restriction rather than being replaced by a convenient
arbitrary-coordinate Ricci identification.

### 5.2 What is genuinely shared as method

The common structural discipline is:
1. define an object before a coordinate chart;
2. distinguish inverse, metric, frame and regularity assumptions;
3. test signed normalization with explicit witnesses;
4. separate local differential identities from global/topological constancy;
5. replace a physical carrier only with its model hypotheses, not by analogy.

The useful Einstein/Palomar countercases are those of pointwise Lorentzian
inverse data, capricious signs and source-edition defects—not a QGT equation in
a spacetime disguise. Covariant differentiation on a base space is a valid
comparison between (32) and ordinary Christoffel-index corrections; it does
not identify those connections or curvatures.

A local Bianchi/tensor divergence identity is not the Chern integer on a closed
projector bundle. The proposal $(C_+,C_-)=(0,0)\to(-1,+1)\to(0,0)$ is a layer
bundle exchange, not Einstein-tensor conservation. Contraction of a Riemannian
tensor does not derive a Chern number, and neither supplies a bath lag
coefficient.

The completed Palomar integration currently records 78 fresh Lean roots and
546 registered axiom prints, with a complete artifact-free cold gate under
Lean 4.35.0 and mathlib HEAD
`56a005855ea17e0b0958f73ec801ae140b0a1679`. Its accepted member submissions
are finite/local and source-bounded. It is not a whole-GR certificate or
physical validation. Classical and quantum metrics cannot be identified just
because both have signature conventions and component arrays.

### 5.3 Revision is not a victory narrative

IQGT’s own revisions illustrate the same methodological correction as any
careful tensor development:
* early broad Fisher/entropy language went beyond its physical assumptions;
* v3 withdrew unrestricted irreversible-entropy production and identified the
  missing Stiefel/frame information;
* v4–v7 replaced it by explicit instantaneous-Gibbs targets, bath lag,
  populations and leading slow-driving bounds.

An orthogonal projector has fixed spectrum under unitary motion, so its
entropy stays constant. No intrinsic bath follows from its curvature. The
verified slow-driving model has an actual Gibbs target, lag and population
weights. Its specialized rotating-sector and full excess-work statements are
bounded by that model; there is still no universal all-$\chi$ bound in this
paper.

Mera/Roy/MAM and the moving-layer literature precede the new formulation.
Yamagishi integration supplied only a bounded method baseline, not a direct
IQGT or moment-ladder monograph and not a global no-prior-art certificate.
Yamagishi is not repeated here as a substitute for the precise literature
needed on projectors, state geometry or spectral weights.

---

## 6. What has actually been proved, reused, repaired or left open

### 6.1 Newly organized proof here — no worldwide priority verdict

* Exact residual characterization (7)–(8), with orientation and all zero cases;
  an abstract Lean residual theorem, with matrix/J/trace bridge explicitly open.
* Moving-layer defect (24)–(25) and real block pairing for internal flag motion,
  plus both own/total bound orderings.
* Effective-gap staircase (16)–(18), plus moment/support counterexamples and the
  complete-scalar-ladder blindness example (20).
* Smooth degree-one non-immersive radial map with interior Gram-null circle,
  constant gap and nonzero Chern integral (26)–(28).
* Covariant complex derivative split (32)–(34) and explicit nonzero corrected
  remainders (35).
* Exact matrix/Stiefel, SLD-sign/support, oblique and rung nonuniqueness controls.
* Energy-scaling witness: $H_c(q)=c(q\sigma_x+\sigma_z)/2$ leaves the lower
  projector and its entire QGT hierarchy unchanged while $\Delta=c\sqrt{q^2+1}$
  and fixed-amplitude moments $M(p)$ scale as $c^p$. Base-time $q=\lambda t$
  leaves the target unchanged but pulls $g$ back with a $\lambda^2$ factor.

Each is proved by ordinary exact algebra or elementary differential geometry,
not claimed as a novel universal law. These are local mathematical refinements
and explicit counterexamples rather than a claim that nobody previously noticed
these structures.

### 6.2 Already established mathematics, deliberately cited rather than renamed

* Sharp QGT/metric determinant inequality and two-band saturation;
* fixed-induced layer decomposition and closed-surface Chern continuation;
* raw projector hierarchy, third-array metric/curvature derivative identities;
* moving-layer metric cross term and Abelian traced-curvature additivity;
* frame matrix geometry and mean-Uhlmann/Bures/SLD formulas and their support
  restrictions;
* Cauchy oscillator moments, fixed-particle sum rules, and non-adiabatic
  dipole polarizability at $S(-3)/2$;
* Einstein/Lorentz/Minkowski source transformations and conditional
  field/matter/conservation calculations from the completed finite/local
  Einstein integration.

A citation is not certified by keyword similarity. AP raw rank three is Eq. 32,
while Eq. 36 serves symmetric-$T$/symplectic content. MAM Eq. 31 is not the
base-Hessian correction. Roy’s $B=-\Omega$ in the present matched rank-one
convention, although the determinant bound has the same magnitude form.
Mitroy’s original PDF equation locators and current automatically renumbered
HTML numbers must be kept distinct.

### 6.3 Exact counterexamples and failed inferences

* Raw commutator used on arbitrary complexified tangents.
* Rank one alone as sufficient for saturation.
* $V=0$ as an unnoticed exception to a universal partner representation.
* Nonzero obliquity interpreted as automatic positivity or automatic Chern wall.
* Scalar odd moments used to reconstruct signed curvature or handedness.
* Full scalar metric considered sufficient for non-Abelian or full frame data.
* Ordinary third derivatives called a diffeomorphism tensor without restriction.
* Own-layer metrics assumed to add, or induced and actual layer paths confused.
* Nonzero Gram determinant loss automatically equated with gap closing,
  singularity, divergent Berry curvature or Chern jump.
* One metric rung treated as spectral/chemical/time identification.
* Unitary/state geometry invoked as an intrinsic entropy mechanism.

The correct response to each is a stated hypothesis, a replacement carrier,
a model-specific derivation, or a decisive countertest—not a stronger slogan.

### 6.4 Open programme

1. Prove the residual theorem’s full matrix/Frobenius/$J_\Pi$ bridge and a
   nonzero division corollary in Lean, retaining the $V=0,W\ne0$ case.
2. Lift moving-layer decomposition to justified infinite-layer topology and
   to an actual flag/non-Abelian connection, recording which $\mathcal Q,F,G,A$
   information is retained.
3. Build an explicitly gapped nonzero-Chern **lattice** example realizing a
   genuine det-$g$ null point, with the spectral continuation certificate
   evaluated independently of the metric rank.
4. Build or verify two complete maps with identical $g,\Omega$ but differing
   extrinsic remainder $E$, not just differing at one point.
5. Formulate boundary SLD/support rules and test whether each selected
   mixed-state identity survives rank change without inventing $0^{-1}$ terms.
6. Test independently tabulated fixed-polarization spectra, including continua
   and every angular/normalization factor. Do not reconstruct hydrogen from
   reported fractions alone.
7. For physical chemistry/time, preregister an independent data test with a
   kill criterion. Actual changing amplitudes, not fixed-amplitude fantasies,
   determine scaling.
8. Preserve incomplete Einstein analytic/corpus work and primary access holes;
  do not offer component hashes as replacement for full source fidelity.
9. Derive all open bath bounds from a specified physical model. No
   all-$\chi$ guess should be adopted from a scalar expression alone.

The programme becomes fuller by exposing exactly which data stop a proposed
bridge, not by declaring that hidden completion occurred.

---

## 7. Reproduction and status vocabulary

### Formal evidence

`core/Residual.lean` is the only new Lean proof in this synthesis. It proves
five abstract residual declarations under Lean 4.35.0 and the pinned current
mathlib, with permitted axioms only. Its copied hash and five `#print axioms`
reports were independently checked. The file does not prove matrix
Grassmannian geometry, Chern transport, mixed-state geometry or dissipation.
Archived `Spectral.lean` artifacts remain source-reported until rebuilt.

### Exact computational evidence

The following can be run without network access in the existing environment.
Their outputs are exact symbolic falsification controls, not a replacement for
the ordinary proofs above:

```sh
python3 research/iqgt-ladder/moments/checks.py
python3 research/iqgt-ladder/core/core_residual_checks.py
python3 research/iqgt-ladder/layers/check_layers.py
python3 research/iqgt-ladder/higher-order/higher_order_checks.py
python3 research/iqgt-ladder/calc/exact_models.py
python3 research/iqgt-ladder/notes/history/check_separation.py
python3 research/iqgt-ladder/audit/independent_checks.py
```

The exact-model suite covers 109 assertions, including wall exchange,
Stiefel matrices, third-index signs, mixed-state and oblique controls.
Separate scripts cover the moments, moment-blind pair, moving layers, radial
map and raw/covariant component equations. Their records distinguish
`PROVED-new` (proved here, no first-in-literature claim), `REUSED-known`,
`CONDITIONAL`, `COUNTEREXAMPLE` and `OPEN`.

### Source/status boundaries

This manuscript is a reconstruction, not a new physical validation. No data
claim beyond explicit algebraic/integrable demonstrations is endorsed.
Named primary sources are checked as full texts where available; abstracts
are never used as substitutes for an equation whose status is unknown. Any
remaining scalar/time/non-Abelian novelty, physical realization or worldwide
priority question remains open unless independently proved.

The genuinely durable thread is smaller and more useful than a unification
claim: **define the object, state the transport class, test the sign, retain
the missing frame information, and let the physical model earn its own
hypotheses**. That is how the IQGT project and its Einstein comparison remain
connected without sacrificing the original separation of projective geometry
from spacetime.
