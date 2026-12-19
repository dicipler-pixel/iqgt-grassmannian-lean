# The oscillator-moment ladder and its precise IQGT bridge

**Lane D3, 2026-12-18.** Mathematical scope: finite or explicitly integrable
oscillator spectra, in Hartree atomic units where the VOTKP convention applies.
This is not a claim that the moment index is time, mechanical momentum, a
spacetime coordinate, or an entropy variable.

**Reading rule for labels.** `REUSED-known` records established mathematics or
literature and is not a novelty claim. `PROVED-new` means proved in this lane and
new as an organization of the present artifacts, not a claim of global priority;
the proofs are elementary enough that independent prior statements would be
unsurprising. `CONDITIONAL` means the identification needs the hypotheses stated
with it. `COUNTEREXAMPLE` is exact. `OPEN` needs a model or new evidence.

## 1. Carrier, conventions, and the index shift

Let the selected state $|0\rangle$ be nondegenerate, let the excited resolution
be complete for the formulas below, and put

$$
\Delta_m=E_m-E_0>0,\qquad a_m=\langle m|D|0\rangle\in\mathbb C.
$$

For one fixed scalar Hermitian dipole component $D$, the convention used by
VOTKP v3.4A §37 is

$$
f_m:=2\Delta_m|a_m|^2,\qquad S(k):=\sum_m f_m\Delta_m^k.
\tag{1}
$$

The continuum belongs to the sum/integral when present. The factor $2$ is not
universal notation: Mitroy–Safronova–Clark Eq. (11), for example, includes
$1/[3(2J_g+1)]$ angular averaging. Formula (1) and the formulas below must first
be put in the same polarization and degeneracy convention.

For a finite index set $\mathcal I$, real amplitudes $A_i$ and positive gaps
$\Delta_i$, the existing IQGT library definition is

$$
M(p):=\operatorname{pairSum}(p)=\sum_{i\in\mathcal I}A_i^2\Delta_i^p,
\qquad p\in\mathbb Z.
\tag{2}
$$

Complex dipoles are covered by replacing $A_i^2$ with $w_i=|a_i|^2$. The
following equivalent notation is used throughout:

$$
M(p)=\int_{(0,\infty)}x^p\,d\mu(x),\qquad
\mu=\sum_iw_i\delta_{\Delta_i},\quad w_i\ge0.
\tag{3}
$$

### Result 1 — **REUSED-known / PROVED algebraically here: exact normalization**

With $w_m=|a_m|^2$ and $f_m=2\Delta_mw_m$,

$$
\boxed{S(k)=2M(k+1)},\qquad
\boxed{S(-3)=2M(-2),\qquad \tfrac12S(-3)=M(-2)}.
\tag{4}
$$

Indeed $2M(k+1)=\sum_m2w_m\Delta_m^{k+1}=\sum_mf_m\Delta_m^k$.
For finite positive support this is valid for every **real** $k$, not just an
integer. Empty support or all-zero couplings gives $S(k)=M(p)=0$; logarithms and
moment ratios below are then undefined, although the non-logarithmic
inequalities still hold with both sides zero.

Strictly positive gaps are essential for negative powers. In particular, a
programming language's totalized $0^{-n}=0$ convention is not a physical moment
assignment at a gap closing.

## 2. What exactly is the IQGT object at rung $-3$?

Let $\Pi=|0\rangle\langle0|$. The dipole $D$ itself is generally not a
Grassmannian tangent. For the electric-field sign convention
$H(\lambda)=H_0+\lambda D$, define $V_D=\partial_\lambda\Pi(\lambda)|_{\lambda=0}$.
First-order perturbation theory gives the off-diagonal response tangent, with all
other blocks zero and

$$
\langle m|V_D|0\rangle=-\frac{a_m}{\Delta_m},\qquad
\langle0|V_D|m\rangle=-\frac{a_m^*}{\Delta_m}\quad(m\ne0).
\tag{5}
$$

Indeed, differentiating the selected eigenvector gives
$(H_0-E_0)|\dot0\rangle=(E_1-D)|0\rangle$, hence
$\Delta_m\langle m|\dot0\rangle=-a_m$. This is the finite Sylvester/Kato
step. It requires the positive cross-gap and the smooth nondegenerate selected
state; it cannot be inferred merely by seeing an inverse-gap sum.

**Exact sign control.** Take $H_0=\operatorname{diag}(0,\Delta)$ and
$D=\sigma_x$. For $H_+(\lambda)=H_0+\lambda D$, an exact unnormalized ground
eigenvector is $(1,y_+(\lambda))$ with

$$
y_+(\lambda)=-\frac{2\lambda}{\Delta+\sqrt{\Delta^2+4\lambda^2}}
=-\frac{\lambda}{\Delta}+O(\lambda^2),
$$

so the projector derivative is $V_D^+=-\sigma_x/\Delta$. For
$H_-(\lambda)=H_0-\lambda D=H_+(-\lambda)$, the branch reverses and the
projector derivative is $+\sigma_x/\Delta$. `checks.py` verifies the exact
eigenvalue equation and both projector derivatives, not just the series.
Reversing a parameter thus reverses the tangent; using the same reversal in both
arguments leaves $Q(V_x,V_y)$, $g(V_x,V_y)$, and $\Omega(V_x,V_y)$ unchanged.

For two such real parameters $x,y$, with couplings $D_x,D_y$ and response
tangents $V_x,V_y$, define

$$
Q_{xy}=\operatorname{Tr}(\Pi V_xV_y),\qquad
g_{xy}=\operatorname{Re}Q_{xy}=\tfrac12\operatorname{Tr}(V_xV_y),\qquad
\Omega_{xy}=i\operatorname{Tr}(\Pi[V_x,V_y])=-2\operatorname{Im}Q_{xy}.
$$

Then

$$
Q_{xy}=\sum_{m\ne0}\frac{a^*_{x,m}a_{y,m}}{\Delta_m^2},\qquad
g_{xy}=\sum_{m\ne0}\frac{\operatorname{Re}(a^*_{x,m}a_{y,m})}{\Delta_m^2},
\tag{6}
$$

where $a_{x,m}=\langle m|D_x|0\rangle$. For a single direction this gives

$$
\boxed{g_{DD}=M(-2)=\tfrac12S(-3)}.
\tag{7}
$$

**Status: CONDITIONAL extension / cross-terminology identification.** Equation
(7) is exact under (1), (5), the fixed selected state, and the same polarization
convention. It is not a rank-$k$ theorem without summing the actual occupied
resolution and checking the tangent blocks. It is not a statement for a raw
non-normal Riesz projector, for which positivity needs the replacement geometry
in the core proposition.

There is also established prior art on both sides of the equality:

* Mitroy–Safronova–Clark (2010), original-PDF Eq. (33), defines the non-adiabatic dipole
  polarizability $\beta_0=\sum_mf_m/(2\Delta_m^3)=\tfrac12S(-3)$.
* The projector/Sylvester calculation gives the same inverse-gap-squared sum as
  the quantum metric.

The useful synthesis is therefore
$\beta_0=g_{DD}$ **for this response tangent and normalization**. Neither the
Cauchy-moment ladder nor $\tfrac12S(-3)$ is a new object. The scalar equality
(7) also does not identify $\Omega$ with a scalar odd rung; see §7.

## 3. Log-convexity, with an exact defect identity

The existing `pairSum_sq_le` statement is, for integer $p$ and positive gaps,

$$
M(p)^2\le M(p-1)M(p+1).
$$

It is standard Cauchy–Schwarz/Hölder geometry and is **REUSED-known**, not a new
ladder theorem. The following exact form also handles real powers and exposes
its equality case.

### Result 2 — **REUSED-known, sharpened bookkeeping here**

For finite support, $w_i\ge0$, $\Delta_i>0$, and real $p,r$,

$$
\begin{aligned}
\mathcal D_M(p,r)&:=M(p-r)M(p+r)-M(p)^2\\
&=\frac12\sum_{i,j}w_iw_j\Delta_i^{p-r}\Delta_j^{p-r}
       (\Delta_i^r-\Delta_j^r)^2\ge0.
\end{aligned}
\tag{8}
$$

The same identity in the $S$ convention is

$$
\boxed{
S(k-r)S(k+r)-S(k)^2
=\frac12\sum_{i,j}f_if_j\Delta_i^{k-r}\Delta_j^{k-r}
       (\Delta_i^r-\Delta_j^r)^2\ge0.}
\tag{9}
$$

*Proof.* Expand the squares on the right of (8). The two square terms give the
two products $M(p-r)M(p+r)$ after using symmetry in $i,j$; the cross term gives
$-2M(p)^2$. Multiplication by $1/2$ completes the identity. Equation (9) is the
same calculation with weights $f_i$ and exponent $k$. $\square$

For nonzero total weight and $r\ne0$, equality holds precisely when all active
transitions ($w_i>0$, respectively $f_i>0$) have one common gap. Zero-weight
channels and repeated gaps do not spoil equality. At $r=1$ this recovers the
adjacent-rung inequality; at $k=-2$ it gives

$$
S(-2)^2\le S(-3)S(-1)
\quad\Longleftrightarrow\quad
\alpha(0)^2\le 2g_{DD}S(-1),
\tag{10}
$$

where $\alpha(0)=S(-2)$ in convention (1).

For a general positive measure, (3) and Hölder imply that the set of real $p$
for which $M(p)<\infty$ is convex and $p\mapsto\log M(p)$ is convex on that
domain (with the zero-measure case treated separately). Finiteness at every
negative rung must not be assumed without a gap floor or an integrability
hypothesis; §7 gives an exact divergence.

## 4. The genuine staircase: effective gaps and variance increments

Assume finite support and nonzero total oscillator weight, so $S(k)>0$ for all
real $k$. Define the $k$-tilted probability weights and the adjacent effective
gap by

$$
\nu_k(i)=\frac{f_i\Delta_i^k}{S(k)},\qquad
\rho_k:=\frac{S(k+1)}{S(k)}=\mathbb E_{\nu_k}[\Delta].
\tag{11}
$$

Let $\Delta_{\min}$ and $\Delta_{\max}$ be the least and greatest **active**
gaps.

### Result 3 — **PROVED-new organization here; standard moment mathematics**

For every real $k$,

$$
\Delta_{\min}\le\rho_k\le\Delta_{\max},
\tag{12}
$$

and

$$
\boxed{\rho_{k+1}-\rho_k
=\frac{\operatorname{Var}_{\nu_k}(\Delta)}{\rho_k}
=\frac{S(k+2)S(k)-S(k+1)^2}{S(k+1)S(k)}\ge0.}
\tag{13}
$$

Consequently $\rho_k$ is nondecreasing, with
$\rho_k\to\Delta_{\min}$ as $k\to-\infty$ and
$\rho_k\to\Delta_{\max}$ as $k\to+\infty$. If at least two distinct active gaps
occur, the inequalities in (13) and the strict inequalities
$\Delta_{\min}<\rho_k<\Delta_{\max}$ hold at every finite $k$; with one active
gap, $\rho_k$ is that gap for every $k$.

*Proof.* Equation (11) makes $\rho_k$ a probability mean, giving (12). Also
$\rho_{k+1}=\mathbb E_{\nu_k}[\Delta^2]/\mathbb E_{\nu_k}[\Delta]$, which is
exactly (13). Positive variance makes the step strict. For the lower limit,
divide numerator and denominator by $\Delta_{\min}^k$; only minimum-gap atoms
survive as $k\to-\infty$. Replacing $\Delta_{\min}$ by $\Delta_{\max}$ and
letting $k\to+\infty$ gives the upper limit. $\square$

This is a defensible “staircase”: each increment is a normalized variance, not a
time step. Negative $k$ tilts the same spectrum toward small gaps; positive $k$
tilts it toward large gaps. No transition occurs when $k$ changes—only the
weighting changes.

At the IQGT rung, (11) becomes

$$
\Delta_{\mathrm{eff}}^{(-3)}:=\rho_{-3}
=\frac{S(-2)}{S(-3)}=\frac{\alpha(0)}{2g_{DD}},
\qquad
\Delta_{\min}\le\frac{\alpha(0)}{2g_{DD}}\le\Delta_{\max}.
\tag{14}
$$

Equivalently,
$\alpha(0)/(2\Delta_{\max})\le g_{DD}\le\alpha(0)/(2\Delta_{\min})$,
with equality only in the single-active-gap case. This identifies the physical
meaning of the ratio without introducing an unproved dynamical “inertia.”

For smooth real $k$, the equivalent logarithmic reading is

$$
\frac{d}{dk}\log S(k)=\mathbb E_{\nu_k}[\log\Delta],\qquad
\frac{d^2}{dk^2}\log S(k)=\operatorname{Var}_{\nu_k}(\log\Delta)\ge0.
\tag{15}
$$

Thus log-convexity and the monotone staircase are two views of the same spectral
measure, not two independent physical laws.

## 5. A precise delta calculus for changing spectra

Treat $(f_i,\Delta_i)$ as independent positive coordinates for a differential
comparison of two nearby spectra. Then, to first order,

$$
\boxed{\delta S(k)=\sum_i\left(\Delta_i^k\delta f_i
+k f_i\Delta_i^{k-1}\delta\Delta_i\right),}
\tag{16}
$$

and, when $S(k)>0$,

$$
\delta\log S(k)=\mathbb E_{\nu_k}[\delta\log f]
+k\,\mathbb E_{\nu_k}[\delta\log\Delta].
\tag{17}
$$

If the independent coordinates are instead $(a_i,\Delta_i)$, one must use
$f_i=2\Delta_i|a_i|^2$ consistently; equivalently,

$$
\delta M(p)=\sum_i\left(2a_i\Delta_i^p\delta a_i
+p a_i^2\Delta_i^{p-1}\delta\Delta_i\right)
\tag{18}
$$

for real $a_i$. Equations (16)–(18) are **PROVED-new bookkeeping here**, not a
physical response theorem. A physical $\delta$ needs a declared change of state,
Hamiltonian, occupation, or preparation. In particular, changing electron number
is not a fixed-particle oscillator-strength peel, and a differential in spectrum
space is not $d/dt$.

## 6. The even-rung expansion and its domain

In convention (1), the lossless scalar polarizability away from resonances is

$$
\alpha(x)=\sum_m\frac{2\Delta_m|a_m|^2}{\Delta_m^2-x^2}
=\sum_m\frac{f_m}{\Delta_m^2-x^2},
$$

where $x=\hbar\omega$ has energy units. For $|x|<\Delta_{\min}$, geometric
series converge absolutely in the finite-support case and give

$$
\boxed{\alpha(x)=S(-2)+x^2S(-4)+x^4S(-6)+\cdots.}
\tag{19}
$$

This is **REUSED-known**: Mitroy–Safronova–Clark original-PDF Eq. (26) states the same
expansion. It is local to the subgap domain (with the corresponding Stieltjes
integral condition for a continuum), not a convergent formula through a pole.
Only even negative rungs enter this scalar expansion. It does not follow that
odd rungs are a complete handed-light or curvature observable.

## 7. Exact counterexamples and negative controls

### 7.1 **COUNTEREXAMPLE: $S(-2)$ can stay finite while $S(-3)$ diverges**

Take the absolutely continuous coupling measure $d\mu(x)=x\,dx$ on $(0,1]$ and
retain $x\ge\delta>0$. By $S_\delta(k)=2\int_\delta^1x^{k+1}d\mu(x)$,

$$
S_\delta(k)=2\int_\delta^1x^{k+2}dx
=\begin{cases}
2(1-\delta^{k+3})/(k+3),&k\ne-3,\\
-2\log\delta,&k=-3.
\end{cases}
\tag{20}
$$

Hence $S_\delta(-2)=2(1-\delta)\to2$, whereas
$S_\delta(-3)=-2\log\delta\to+\infty$. The moment domain is exactly $k>-3$.
Thus a finite polarizability rung does not imply a finite metric rung when the
gap floor is removed. Every finite-$\delta$ model still obeys log-convexity;
there is no contradiction and no infinite value assigned at zero gap.

### 7.2 **COUNTEREXAMPLE: the complete scalar ladder is blind to curvature**

Use basis $(|0\rangle,|1\rangle,|2\rangle)$ and
$H_0=\operatorname{diag}(0,1,1)$, so the nondegenerate ground state has gap
$\Delta=1$ to both excited states; let $\Pi=\operatorname{diag}(1,0,0)$.
The matrices below are chosen directly as response tangents: in the $H_0+\lambda D$
convention above their dipoles are $D=-V$, consistent with the negative blocks in
(5). All scalar strengths depend only on amplitude moduli. Put

$$
V_x=\begin{pmatrix}0&1&1\\1&0&0\\1&0&0\end{pmatrix},\qquad
V_y^A=\begin{pmatrix}0&-i&-i\\i&0&0\\i&0&0\end{pmatrix},\qquad
V_y^B=\begin{pmatrix}0&-i&i\\i&0&0\\-i&0&0\end{pmatrix}.
$$

For either model $M\in\{A,B\}$,

$$
g_{xx}=g_{yy}=2,\quad g_{xy}=0,
$$

but $Q_{xy}^A=2i$, $Q_{xy}^B=0$, hence

$$
\boxed{\Omega_{xy}^A=-4,\qquad \Omega_{xy}^B=0.}
\tag{21}
$$

Model $A$ saturates $|\Omega|\le2\sqrt{g_{xx}g_{yy}-g_{xy}^2}=4$; model $B$ is
strict. Yet for **every real** $c,s$ and $V_e=cV_x+sV_y^M$, the excited
amplitudes are $(c+is,c+is)$ in model $A$ and $(c+is,c-is)$ in model $B$. Their
squared norms have the same total $2(c^2+s^2)$ at the common gap. Therefore

$$
S_A^{(e)}(k)=S_B^{(e)}(k)=4(c^2+s^2)
\tag{22}
$$

for every real polarization and every real $k$ in this unit-gap example. All
scalar moments, including every odd rung and the full real metric matrix, agree,
while the curvature and saturation status differ. No functional of scalar
$S(k)$ alone can recover $\Omega$ or its sign. Handed-light formulas require
additional tensor/coupling information and a separate derivation.

### 7.3 **COUNTEREXAMPLE to a universal cross-charge conserved budget**

The Thomas–Reiche–Kuhn statement referred to by the primary review is $S(0)=N$
for a fixed $N$-electron dipole sum. An ionization step changes $N$, so the
unchanged hypothesis fails: in the simplest fixed-state bookkeeping $S(0)$
changes from $N$ to $N-1$. This does not invalidate the fixed-$N$ theorem; it
invalidates transporting that theorem across the peel without redeclaration.
Threshold ratios also omit $|a_m|^2$, so they cannot determine the moment
measure (3).

No universal chemical or time law follows from (1)–(18). A time law additionally
needs a driven Hamiltonian/path and a dynamical equation; an open-system claim
needs its own bath and initial conditions. None is supplied by a spectral moment.

## 8. What is actually new, reused, conditional, or open

| Claim | Status here |
|---|---|
| $S(k)=2M(k+1)$, so $S(-3)/2=M(-2)$ | **REUSED-known**, exact normalization reuse |
| $M(p)^2\le M(p-1)M(p+1)$ and single-gap equality | **REUSED-known**; existing `pairSum` scope |
| $\tfrac12S(-3)$ as non-adiabatic polarizability and the even-rung expansion | **REUSED-known**, 2010 review Eqs. (26), (33) |
| Defect identities (8)–(9) with active-support equality bookkeeping | **PROVED-new packaging here**, elementary Lagrange/Cauchy identity; no priority claim |
| Effective-gap staircase (11)–(15), including variance increments and limits | **PROVED-new organization here**, not a chemical/time law |
| $\beta_0=g_{DD}$ | **CONDITIONAL extension**, only for the specified response tangent and matched normalization |
| General-measure log-convex domain | **CONDITIONAL** on finiteness/integrability, with (20) as boundary control |
| Handed light or odd scalar rungs determine curvature | **COUNTEREXAMPLE** as a general claim, by §7.2; special models remain open |
| Universal conservation over ionization or a moment-derived time/entropy law | **COUNTEREXAMPLE / unsupported**, not a theorem of this framework |

No Lean theorem is claimed in this lane. The archived `Spectral.lean` is source
evidence for the prior definitions and statements, not a build reproduced here.
The exact script `checks.py` verifies arithmetic and matrices; it is falsification
support, not a substitute for the proofs above.

## 9. Decisive next tests

1. **Normalization replay.** For one nondegenerate fixed-polarization spectrum,
   independently tabulate gaps and dipole amplitudes (including continuum), then
   test $f_m=2\Delta_m|a_m|^2$, $\alpha(0)=S(-2)$, and $g_{DD}=S(-3)/2$ in one
   unit system. Repeat with a degenerate angular-averaged convention rather than
   silently reusing the factor $2$.
2. **Curvature countertest.** Compute a proposed handed-light observable in both
   three-level models of §7.2. Identical scalar absorption moments but different
   signed responses would demonstrate exactly which extra tensor information the
   observable uses; a formula based only on scalar $S(k)$ must return the same
   value and therefore cannot recover both curvatures.
3. **Gap-cutoff test.** Recompute negative rungs with declared lower cutoffs and
   continuum integration. A claim of finite $S(-3)$ must exhibit a gap floor or
   an integrable small-gap density; (20) is the minimal divergent control.
4. **Staircase falsification.** On every finite nonzero spectrum, check strict
   increase of $\rho_k$ when two active gaps differ and equality throughout for
   one active gap. Any violation indicates arithmetic, normalization, or support
   error, not new physics.
5. **Cross-charge and time claims.** Re-evaluate $S(0)$ after every change of
   electron number. For any proposed time law, preregister the driven path,
   clock observable, and independent prediction; moment values at one state are
   not enough evidence.

## Sources

Full source details and access boundaries are in `SOURCES.md`. The principal
primary reference is J. Mitroy, M. S. Safronova, and C. W. Clark, *Theory and
applications of atomic and ionic polarizabilities*, arXiv:1004.3567v1 (2010),
original-PDF Eqs. (10)–(11), (26)–(27), and (32)–(33).
