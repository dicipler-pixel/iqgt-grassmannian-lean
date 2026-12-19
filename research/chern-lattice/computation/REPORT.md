# D6 independent arithmetic and numerical certificate

**Status: ordinary proof plus exact symbolic computation. No Lean proof is
claimed.** The numerical section is falsification support only. This is an
independent special fixture for the elliptic construction, not a novelty or
microscopic-locality claim.

## Outcome against the gate

For the explicit square torus below, both $H=n\circ\wp$ and its composition
with the earlier smooth fold $\gamma$ have a regular two-periodic bundle (A),
exact selected cross-gap $2$ (B), and signed Chern number $-2s$ (C). The
unfolded metric has rank zero at the four ramification points (D), with no
surviving tangent claimed there. The folded model additionally has exact rank
one on $|\wp|=1$, including an explicit point $z_0$ where one tangent row is
zero and an independent nonzero tangent is exhibited. The gap remains $2$ at
all these points. No jump or singular continuation wall is invoked (E is not
used).

The base is an abstract **Brillouin/parameter torus** $\mathbb C/L$. Reading
its coordinates as quasimomenta gives a continuum two-band Bloch Hamiltonian;
this certificate does not establish finite-range hopping or any further
microscopic physical realism.

## 1. Explicit elliptic fixture and regular projectors (A)

Let $K=F(\pi/2\mid 1/2)$ and use the Jacobi parameter (not modulus) $m=1/2$.
On

$$T=\mathbb C/L,\qquad L=2K\mathbb Z+2iK\mathbb Z,\qquad z=x+iy,$$

a standard exact parametrization of the Weierstrass function with
$(g_2,g_3)=(1,0)$ is

$$\wp(z)=-\frac12+\operatorname{sn}(z\mid 1/2)^{-2}.$$

Here $S=\operatorname{sn}^2$ obeys $\operatorname{cn}^2=1-S$ and
$\operatorname{dn}^2=1-S/2$. From
$\wp'=-2\operatorname{cn}\operatorname{dn}/\operatorname{sn}^3$,

$$(\wp')^2=\frac{4(1-S)(1-S/2)}{S^3}=4\wp^3-\wp.$$

The last equality is an exact polynomial identity checked in `checks.py`.
The standard inverse-elliptic-integral definition of $\operatorname{sn}$
gives its derivative and the periods $2K$ and $2iK$ of
$\operatorname{sn}^2$; the numerical code independently tests these periods
but does not replace that standard theorem. The finite half-period values are
$1/2,0,-1/2$, and $g_2^3-27g_3^2=1\ne0$.

For $w\in\mathbb{CP}^1$ define

$$H(w)=\frac1{1+|w|^2}
\begin{pmatrix}1-|w|^2&2\bar w\\2w&|w|^2-1\end{pmatrix},
\qquad P_s(w)=\frac12(I+sH(w)),\quad s=\pm1.$$

Near $w=\infty$, put $\zeta=1/w=u+iv$ and use

$$H_\infty(\zeta)=H(1/\zeta)=\frac1{1+|\zeta|^2}
\begin{pmatrix}|\zeta|^2-1&2\zeta\\2\bar\zeta&1-|\zeta|^2\end{pmatrix}.$$

The charts agree exactly on their overlap, and $H_\infty$ is smooth at
$\zeta=0$. At the double pole of $\wp$, $\zeta=1/\wp=z^2h(z)$ with $h$
holomorphic and $h(0)=1$. Thus $H(\wp(z))$ and $P_s(\wp(z))$ are smooth through
the pole. Both are $L$-periodic, including all derivatives, so the two
identified edges are merely quotient coordinates and require no cutoff or
matching regularization.

For the folded model use

$$\gamma(w)=wA(|w|^2),\qquad A(q)=5-\frac{10}{3}q+q^2.$$

At source and target infinity, with $\zeta=1/w$ and
$\eta=1/\gamma(1/\zeta)$,

$$\eta=\frac{\zeta|\zeta|^4}{1-\frac{10}{3}|\zeta|^2+5|\zeta|^4}.$$

This is smooth at $\zeta=0$. On the torus pole chart its leading term is
$z^2|z|^8$, a real polynomial with zero differential at the origin. Hence
$n\circ\gamma\circ\wp$ and its projectors are also smooth at the pole. This
proves regularity, rather than hiding the point in a raw $|w|=\infty$
coordinate singularity.

## 2. Exact positivity of the selected cross-gap (B)

In either chart, $H^\dagger=H$, $\operatorname{Tr}H=0$, and $H^2=I$.
Consequently its spectrum is $\{-1,+1\}$ and $P_s$ selects eigenvalue $s$:

$$HP_s=sP_s,\qquad P_s=P_s^\dagger=P_s^2,\qquad
\operatorname{Tr}P_s=1.$$

The unselected eigenvalue is $-s$, so the exact cross-gap is
$|s-(-s)|=2$ for both signs, at every edge, pole, ramification point, and fold
point. The symbolic harness checks all matrix identities entrywise in both
charts and for both signs; it does not infer positivity from a grid minimum.

## 3. QGT convention, orientation, and exact degree/Chern sign (C)

Use

$$Q_s(V,W)=\operatorname{Tr}\big(P_s\,dP_s(V)^\dagger dP_s(W)\big),\quad
g_s=\operatorname{Re}Q_s,\quad
\Omega^s=i\operatorname{Tr}P_s[dP_s,dP_s],\quad
C_s=\frac1{2\pi}\int_T\Omega^s,$$

with $dx\wedge dy$ orientation. Direct differentiation of the projector gives,
in either target chart,

$$g_s=\frac{|dw|^2}{(1+|w|^2)^2},\qquad
\Omega^s=-\frac{s}{2}n^*\omega_{S^2},$$

where $\omega_{S^2}$ is outward area. In particular
$n^*\omega_{S^2}=4(1+|w|^2)^{-2}du\wedge dv$, so $n$ has degree $+1$.

Fix

$$z_0=F\big(\arcsin\sqrt{2/3}\mid 1/2\big)\in(0,K).$$

By the inverse-integral definition, $\operatorname{sn}(z_0)^2=2/3$, hence
$\wp(z_0)=1$. Since $z_0$ is in the increasing-
$\operatorname{sn}$ real interval, $\wp'(z_0)<0$; the differential equation
then gives $\wp'(z_0)=-\sqrt3$. Evenness gives the second preimage $-z_0$,
with derivative $+\sqrt3$. They are distinct modulo $L$ because
$0<2z_0<2K$. Moreover $w=1$ is not one of the four critical values
$\infty,1/2,0,-1/2$.

The pole-order two valency of $\wp$ (the argument-principle zero/pole count for
an elliptic function) leaves no additional preimages. Each of the displayed
preimages has real holomorphic Jacobian

$$\det\begin{pmatrix}\pm\sqrt3&0\\0&\pm\sqrt3\end{pmatrix}=3>0.$$

The signs in the two matrices are separate, not mixed: at $z_0$ the map is
$-\sqrt3I$ and at $-z_0$ it is $+\sqrt3I$. Therefore the local-preimage degree
of $\wp$ is $+2$, and

$$\boxed{\deg(n\circ\wp)=2,\qquad C_s=-s\deg(n\circ\wp)=-2s.}$$

Thus $C_+=-2$ and $C_-=+2$. Reversing the torus orientation reverses both
signs.

For the fold, $f(r)=rA(r^2)$ has $f'(r)=5(r^2-1)^2\ge0$, with only an isolated
critical radius, and $A(q)$ has discriminant $-80/9$ with $A(0)=5$. The previous
smooth degree-one map is therefore a homeomorphism, orientation-preserving at
zero where $\gamma(w)=5w+O(|w|^2w)$. Consequently
$\deg(\gamma\circ\wp)=\deg\gamma\deg\wp=2$ and the folded Chern number is also
$-2s$. **The two preimages above prove the unfolded degree; they are not being
mislabelled as regular preimages of the folded map.** At those points folding
is critical. The folded degree uses composition, or equivalently the exact
pullback-integral degree formula.

## 4. Actual metric degeneracy and retained tangent (D)

Away from the pole, the holomorphic chain rule gives

$$g_{n\circ\wp}=K(z)(dx^2+dy^2),\qquad
K=\frac{|\wp'|^2}{(1+|\wp|^2)^2},\qquad
\Omega^s_{xy}=-2sK,\qquad\det g=K^2.$$

The three half-periods are precisely the finite zeros of $\wp'$, by its pole
order three. At those points both projector tangents vanish. At the pole use
$\zeta=z^2h(z)$ instead:

$$K=\frac{|\zeta'|^2}{(1+|\zeta|^2)^2}=4|z|^2+O(|z|^6).$$

Hence the unfolded differential and metric have rank zero at exactly the four
ramification points $0,K,iK,(1+i)K$. Their bundles remain regular and their
selected gap is exactly $2$. No independent retained tangent is claimed at
these four rank-zero points.

At $z_0$, before folding,

$$g=\frac34I,\qquad \Omega^s_{xy}=-\frac{3s}{2}.$$

After folding, $f'(1)=0$ and $f(1)=8/3$. The target stereographic metric gives
the angular coefficient

$$\frac{f(1)^2}{(1+f(1)^2)^2}=\frac{576}{5329}.$$

At $z_0$, $\wp_x=-\sqrt3$ and $\wp_y=-i\sqrt3$; the radial direction is killed
and the angular direction is multiplied by $-\sqrt3$. Direct projector
matrices at the folded point are

$$H=\frac1{73}\begin{pmatrix}-55&48\\48&55\end{pmatrix},\qquad
\partial_xP_s=0,\qquad
\partial_yP_s=-\frac{24s\sqrt3}{73}\,\sigma_y.$$

Here $48^2+55^2=73^2$, so the displayed point still has $H^2=I$ and gap $2$.
The nonzero $\partial_yP_s$ is an independent retained tangent, and

$$\boxed{g_{xx}=g_{xy}=0,\qquad
g_{yy}=\frac12\operatorname{Tr}(\partial_yP_s)^2
=\frac{1728}{5329}>0,\qquad \Omega^s_{xy}=0.}$$

Thus $\det g=0$ with exact rank one, not merely a coordinate singularity.

More generally, on $|\wp|=1$, no half-period lies there (their finite values
have modulus $0$ or $1/2$). The locus is nonempty, since it contains
$\pm z_0$, and the folded metric is

$$g_{\gamma\circ\wp}=\frac{576}{5329}
\left(\operatorname{Im}\frac{d\wp}{\wp}\right)^2.$$

If $e^{-i\arg\wp}\wp'=q_1+iq_2\ne0$, then
$t=q_2\partial_x+q_1\partial_y$ is nonzero and has
$g(t,t)=(576/5329)|\wp'|^4>0$. Hence the entire nonempty fold locus has exact
metric rank one. The four rank-zero ramification points lie off it.

## 5. Counterexample preserved: the naive trigonometric suspension

For

$$n(x,y)=(\sin y\cos x,\sin y\sin x,\cos y),\qquad (x,y)\in[0,2\pi)^2,$$

direct projector matrices give gap $2$ and

$$g=\operatorname{diag}\left(\frac{\sin^2y}{4},\frac14\right),\qquad
\Omega^s_{xy}=\frac{s}{2}\sin y.$$

The plus sign follows from
$n\cdot(n_x\times n_y)=-\sin y$. But

$$\frac1{2\pi}\int_0^{2\pi}\!\!\int_0^{2\pi}\Omega^s_{xy}\,dx\,dy=0$$

for both $s=\pm1$. Its metric-degenerate collapsed circles therefore do **not**
supply gate C. This is an exact obstruction for that alternative, not a finite-
grid inference.

## 6. Computation status and boundaries

`checks.py` finishes with **85 exact symbolic assertions** and 19
high-precision point/period/pole residual assertions. Exact arithmetic covers
both matrix charts, idempotence and ranks, the QGT signs for both $s$, the
$\operatorname{sn}$ polynomial identity, regular-value Jacobians, the folded
matrices above, the infinity charts, and the trigonometric counterexample.

At 70 decimal working precision all 19 residuals are below $10^{-52}$. The
$80^2$ midpoint grid at 45-digit precision gives

$$\int_T\lambda_{\rm unfolded}\,dxdy
 =6.28318530717958647692528676656\ldots,$$

$$\int_T\lambda_{\rm folded}\,dxdy
 =6.28318534197018148177687121854\ldots,$$

against $2\pi=6.28318530717958647692528676656\ldots$. Their residuals are
respectively $-5.37\times10^{-39}$ and $+3.479\times10^{-8}$. These are
**computation-only numerical checks**, not degree proofs, exact rank tests, or
uniform lower-bound evidence. The known failures and corrections are recorded
in `FAILURES.md`.

No jump, charge exchange, or QGT value at a continuation wall is used. All
rank loss occurs inside one smooth, everywhere-gapped chamber. Weakening the
metric does not itself create a Chern jump.
