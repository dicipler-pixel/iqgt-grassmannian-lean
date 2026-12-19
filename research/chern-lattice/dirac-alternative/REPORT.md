# Dirac/CP¹ line-bundle construction and pole-normalization audit

**Lane D3. Scope.** This is an independent formulation of the elliptic candidate
through its rank-one line, not a grid model and not a relabelling of the old
sphere example. The ordinary proofs below establish the unfolded A–D gates. A
separate subsection also proves regularity, charge, and the stronger rank-one
non-immersion statement for the composition with the earlier smooth fold.
Weierstrass/Jacobi analytic facts are explicitly identified as standard input;
all chart, projector, gap, sign, and metric calculations are done here. No Lean
or physical-implementation claim is made.

## 0. Result and conventions

Let $T=\mathbb C/L$ be oriented by $dx\wedge dy$, $z=x+iy$. Define
$\ell:T\to\mathbb{CP}^1$ by $\ell=[1:\wp]$, extended in the pole chart below.
Let $P_+$ be orthogonal projection onto $\ell$ in $\mathbb C^2$, put
$P_-=I-P_+$, and define

$$H=P_+-P_-,\qquad P_s=\frac{I+sH}{2}\quad(s\in\{\pm1\}).$$

This gives a real-analytic two-band Hamiltonian on the spatial complex torus,
with ambient bundle $T\times\mathbb C^2$, exact selected cross-gap $2$, and
closed-base Chern integers $C_s=-2s$. The sign uses the project QGT convention

$$Q_s(X,Y)=\operatorname{Tr}\bigl(P_s(\partial_XP_s)(\partial_YP_s)\bigr),
\qquad g_s=\operatorname{Re}Q_s,\qquad
\Omega^s(X,Y)=-2\operatorname{Im}Q_s(X,Y),$$

and $C_s=(2\pi)^{-1}\int_T\Omega^s_{xy}\,dx\,dy$. With the same convention on
$\mathbb{CP}^1$, $P_+$ is the pullback tautological line and $P_-$ its
orthogonal complement. Reversing the base orientation reverses both displayed
Chern signs.

The pullback metric is zero, as a $2\times2$ matrix, at the four elliptic
ramification points, while $H^2=I$ and the gap $2$ remain unchanged there. The
unfolded model does **not** claim a surviving independent tangent at those
rank-zero points. The folded model in §6 additionally has an explicit point
with metric $\operatorname{diag}(0,1728/5329)$ and gap $2$.

## 1. Explicit torus and the elliptic input

For the main unfolded construction take $L=\mathbb Z+i\mathbb Z$ and the
fundamental square $0\le x,y<1$, with edge identifications

$$(1,y)\sim(0,y),\qquad(x,1)\sim(x,0).$$

The quotient charts differ by translations in $L$. The standard Weierstrass
series

$$\wp_L(z)=\frac1{z^2}+\sum_{\lambda\in L\setminus\{0\}}
\left(\frac1{(z-\lambda)^2}-\frac1{\lambda^2}\right)$$

is meromorphic, $L$-periodic, even, and has only one pole modulo $L$, of order
two at $z=0$. This is `REUSED-known` analytic input, not a finite-grid inference.
The exact locators are [DLMF 23.2.4](https://dlmf.nist.gov/23.2.E4) for the
series, [DLMF 23.2.9](https://dlmf.nist.gov/23.2.E9) for periodicity, and
[DLMF 23.9.2](https://dlmf.nist.gov/23.9.E2) for the Laurent form below;
[DLMF 23.2.10](https://dlmf.nist.gov/23.2.E10) independently records the
half-period derivative zeros used in §5. These pages were read on 2026-12-18.
Consequently $\wp$ descends to a meromorphic map on the quotient, not just on
the interior of a sampled square. Periodicity of all derivatives proves smooth
edge gluing jet-by-jet.

Near $z=0$, evenness and the displayed normalization give

$$\wp(z)=z^{-2}+O(z^2),\qquad p(z):=\wp(z)^{-1}=z^2+O(z^6). \tag{1}$$

For a regular finite value $w$, the argument principle on a torus says that the
number of preimages, with multiplicity, equals the total pole order, namely 2.
Away from the three finite critical values, there are two distinct preimages;
evenness writes them as $z$ and $-z$. Since $\wp$ is holomorphic there, each has
Jacobian $|\wp'(z)|^2>0$. Thus

$$\deg(\wp:T\to\mathbb{CP}^1)=+2. \tag{2}$$

The finite critical values and half-period calculation are recalled in §5.

## 2. The line and its two chart projectors

Write $N_w=1+|w|^2$. On the finite chart set

$$P_+^w=\frac1{N_w}\begin{pmatrix}1&\bar w\\w&|w|^2\end{pmatrix},
\qquad P_-^w=I-P_+^w.$$

These are respectively the orthogonal projections of the spans of $(1,w)$ and
$(-\bar w,1)$. At a pole of $\wp$, put $p=1/\wp$, $N_p=1+|p|^2$, and use

$$P_+^p=\frac1{N_p}\begin{pmatrix}|p|^2&p\\\bar p&1\end{pmatrix},
\qquad P_-^p=I-P_+^p,$$

the projections of the spans of $(p,1)$ and $(1,-\bar p)$. On the overlap
$w=1/p$, $(p,1)=p(1,w)$, and direct substitution gives

$$P_\pm^w(1/p)=P_\pm^p(p). \tag{3}$$

Equation (1) makes $p(z)$ holomorphic through $z=0$; the denominators never
vanish. Hence both line bundles and both projectors are real analytic at every
pole. Together with periodicity, this proves gate A through every edge and pole;
there is no exception hidden by homogeneous coordinates.

Also $H=P_+-P_-=2P_+-I$ satisfies $H^2=I$, $\operatorname{Tr}H=0$, and is
Hermitian. Its eigenvalue is $+1$ on $\ell$ and $-1$ on $\ell^\perp$. Therefore
$P_s$ selects the eigenvalue $+s$ line, the other eigenvalue is $-s$, and the
selected spectral cross-gap is exactly

$$\Delta E=(+1)-(-1)=2 \tag{4}$$

at every point, including all four later metric-null points. This proves B
without taking a limit of a normalization denominator.

For comparison, $H=n(w)\cdot\sigma$ with

$$n(w)=\frac{(2\operatorname{Re}w,2\operatorname{Im}w,1-|w|^2)}{N_w},$$

and in the pole chart

$$n(1/p)=\frac{(2\operatorname{Re}p,-2\operatorname{Im}p,|p|^2-1)}{N_p}.$$

Explicitly,

$$H^w=\frac1{N_w}\begin{pmatrix}1-|w|^2&2\bar w\\
2w&|w|^2-1\end{pmatrix},\qquad
H^p=\frac1{N_p}\begin{pmatrix}|p|^2-1&2p\\
2\bar p&1-|p|^2\end{pmatrix}. \tag{5}$$

These are the matrices used by the Dirac-normalization route; the line-bundle
construction proves their projector interpretation before normalizing anything.

## 3. Exact normalization obstructions and what they do not imply

### 3.1 The unnormalized finite-chart Dirac numerator has no pole extension

Put $h(w)=(2\operatorname{Re}w,2\operatorname{Im}w,1-|w|^2)$. Then the exact
identity is

$$|h(w)|^2=N_w^2,\qquad(h\cdot\sigma)^2=N_w^2I. \tag{6}$$

Thus $H_{\rm raw}=h(\wp)\cdot\sigma$ has eigenvalues $\pm N_\wp$ on the finite
chart and cannot extend as a finite matrix where $\wp$ has its double pole.
In particular, an assertion of global gap $2$ for the raw numerator would be
false. Under $w=1/p$ the correct covariant transformation is

$$h(1/p)=|p|^{-2}(2\operatorname{Re}p,-2\operatorname{Im}p,|p|^2-1),
\qquad N_{1/p}=|p|^{-2}N_p. \tag{7}$$

Both sides of $h/N$ must be transformed; evaluating the finite-chart fraction
at $p=0$ is meaningless. The normalized quotient is exactly the analytic
matrix $H^p$ in (5). This is the precise repair of the pole-normalization hole.

### 3.2 A normalized finite-chart eigenframe has no limit—but the bundle is smooth

The finite-chart normalized positive frame $\Psi_+^w=(1,w)/\sqrt{N_w}$ satisfies

$$\Psi_+^t\to(0,1),\qquad\Psi_+^{it}\to(0,i)\qquad(t\to+\infty).$$

So this vector frame has no continuous extension at the pole. This does not
contradict §2: both paths have projector limit $\operatorname{diag}(0,1)$ and
the pole-chart frame $\Psi_+^p=(p,1)/\sqrt{N_p}$ is analytic at $p=0$. The change
of frame cancels the direction-dependent phase.

In fact a single global nonvanishing smooth frame of either selected line is
impossible: it would trivialize that line and force its Chern integer to zero,
contrary to §4. The precise obstruction is topological, not a failure of the
projector or Hamiltonian.

## 4. Degree, orientation, and the Chern sign

Stereographic normalization satisfies

$$n^*dA_{S^2}=\frac{4}{N_w^2}\,du\wedge dv,
\qquad w=u+iv, \tag{8}$$

where $dA_{S^2}$ is the outward-oriented unit-sphere area form. Near $w=0$ this
is $4\,du\wedge dv$, so $n$ has degree $+1$ for the orientation fixed in §0.
Together with (2), $\deg(n\circ\wp)=2$.

A direct rank-one projector calculation, repeated exactly in the pole chart,
gives

$$Q_s=\frac1{N_w^2}
\begin{pmatrix}1&is\\-is&1\end{pmatrix},\qquad
(g_u,g_v)=(N_w^{-2},N_w^{-2}),\qquad
\Omega^s_{uv}=-\frac{2s}{N_w^2}. \tag{9}$$

The pole formula is identical with $(w,N_w)$ replaced by $(p,N_p)$. Hence

$$\Omega^s=-\frac{s}{2}(n\circ\wp)^*dA_{S^2}. \tag{10}$$

Since $\int_{S^2}dA=4\pi$, equations (2), (8), and (10) yield

$$\boxed{\;C_+=-2,\qquad C_-=+2.\;}$$

This is a regular-preimage degree proof plus an exact curvature-form check, not
finite-grid evidence. It also proves the global-frame obstruction stated in
§3.2. Gate C is therefore satisfied with explicitly specified orientation.

## 5. Pullback QGT and its genuine null points

Let $w(z)$ be either $\wp(z)$ in a finite chart or a holomorphic change of that
chart. If $w'=A+iB$, the real Jacobian is
$J=\left(\begin{smallmatrix}A&-B\\B&A\end{smallmatrix}\right)$ and
$J^TQ_sJ=|w'|^2Q_s$. Consequently, in base coordinates $z=x+iy$,

$$g_s=\rho\,(dx^2+dy^2),\qquad \Omega^s_{xy}=-2s\rho,
\qquad \det g_s=\rho^2,\qquad |\Omega^s_{xy}|=2\sqrt{\det g_s},$$

where

$$\rho=\frac{|\wp'|^2}{(1+|\wp|^2)^2}\quad(\wp\ne\infty),
\qquad
\rho=\frac{|p'|^2}{(1+|p|^2)^2},\quad p=1/\wp\quad(\wp\ne0). \tag{11}$$

The two expressions agree on overlaps and the second is regular at the pole.
Away from ramification, $\rho>0$.

Differentiating $\wp(z+\omega)=\wp(z)$ shows that $\wp'$ is elliptic and odd. At
each nonzero half-period $\alpha$,

$$\wp'(\alpha)=\wp'(-\alpha)=-\wp'(\alpha),$$

so $\wp'(\alpha)=0$. Since $\wp'$ has only its order-three pole at $0$, these
three zeros are simple and exhaust its zeros. For $L=\mathbb Z+i\mathbb Z$ the
full ramification locus is therefore

$$S=\left\{0,\frac12,\frac i2,\frac{1+i}{2}\right\}\pmod L.$$

At each finite $\alpha\in S$, $\wp(z)=e_\alpha+a_\alpha(z-\alpha)^2+\cdots$
with $a_\alpha\ne0$. At $0$, equation (1) supplies $p=z^2+O(z^6)$. Thus (11)
is an actual evaluation of the smooth bundle's pullback QGT, not a raw polar
coordinate singularity:

$$\boxed{\;g_s|_S=0_{2\times2},\qquad \det g_s|_S=0,\qquad
\Delta E|_S=2.\;}$$

Both tangent rows vanish at these four isolated points. No nondegenerate or
independent retained direction is claimed for the unfolded model there. At
all other points the metric has rank two. Together with §§1–4 this completes
A–D for the unfolded model. No wall or charge exchange is invoked, so E is
vacuous rather than inferred from $\det g=0$.

## 6. Folded variant: pole regularity and a surviving tangent

Let $\gamma$ be the earlier globally smooth degree-one sphere map, written as

$$\gamma(w)=w\left(5-\frac{10}{3}|w|^2+|w|^4\right)
=f(|w|)\frac{w}{|w|},\qquad
f(r)=r\left(5-\frac{10}{3}r^2+r^4\right).$$

Define $\Gamma=\gamma(\wp)$ and replace $\ell$ by $[1:\Gamma]$, with the same
orthogonal-projector construction. Smoothness at source poles is checked, not
assumed: for $p=1/\wp$ and target coordinate $\eta=1/\Gamma$,

$$\eta(p)=\frac1{\gamma(1/p)}
=\frac{p|p|^4}{1-(10/3)|p|^2+5|p|^4}, \tag{12}$$

whose denominator is nonzero near $p=0$. Hence $\Gamma$ and both line bundles
are smooth through source infinity. The Hamiltonian still has exact gap $2$.
Since $\deg\gamma=1$ and $\gamma$ is orientation-preserving near $0$, the same
preimage and integral argument gives $C_s[\Gamma]=-2s$.

For the metric calculation, write $r=|w|$. In the Euclidean $w$-chart, the
radial and angular derivative magnitudes of $\gamma$ are $f'(r)$ and $f(r)/r$.
Because $\wp$ is conformal away from its critical points, these remain
orthogonal principal directions after pullback. At $r>0$ their metric
eigenvalues, relative to $dx^2+dy^2$, are

$$\lambda_{\rm rad}=\frac{f'(r)^2|\wp'|^2}{(1+f(r)^2)^2},\qquad
\lambda_{\rm ang}=\frac{(f(r)/r)^2|\wp'|^2}{(1+f(r)^2)^2}. \tag{13}$$

At $r=1$, $f=8/3$ and $f'=0$, so $\lambda_{\rm rad}=0$. If additionally
$\wp'\ne0$, then

$$\lambda_{\rm ang}=\frac{576}{5329}|\wp'|^2>0,$$

so the metric rank is exactly one. An explicit independent retained tangent is

$$X_\varphi=\frac{i\wp}{\wp'},\qquad d\wp(X_\varphi)=i\wp.$$

It is a nonzero tangent at the torus point and

$$g(X_\varphi,X_\varphi)=\frac{f(1)^2}{(1+f(1)^2)^2}
=\frac{576}{5329}>0. \tag{14}$$

If instead $\wp'=0$, then $d(\gamma\circ\wp)=d\gamma\circ d\wp=0$ and both
eigenvalues vanish; no retained direction is claimed at such a point. At the
source pole, (12) directly controls the chart and the unfolded pole calculation
already gives rank zero. These cases must not be conflated.

### An exact lemniscatic rank-one witness

For an explicit realization of the rank-one case, specialize the lattice to
$L=2K(\mathbb Z+i\mathbb Z)$, where $K=F(\pi/2\mid1/2)$, and use the standard
Jacobi normalization

$$\wp(z)=-\frac12+\operatorname{sn}(z\mid1/2)^{-2},
\qquad \wp'^2=4\wp^3-\wp.$$

All preceding line/chart proofs apply unchanged. In particular, with
$S=\operatorname{sn}(z\mid1/2)^2$, the standard Jacobi differential equation
$(\operatorname{sn}')^2=(1-S)(1-S/2)$ and $y=S^{-1}-1/2$ imply
$y'^2=4S^{-3}(1-S)(1-S/2)=4y^3-y$ by direct algebra; this checks the stated
normalization rather than merely inheriting it. Define

$$z_0=F(\arcsin\sqrt{2/3}\mid1/2)\in(0,K).$$

Then $\operatorname{sn}(z_0\mid1/2)^2=2/3$, hence $\wp(z_0)=1$, and the
real decreasing branch gives $\wp'(z_0)=-\sqrt3$. At $z_0$ in the folded model,

$$\Gamma=8/3,\qquad
H=\frac1{73}\begin{pmatrix}-55&48\\48&55\end{pmatrix},\qquad
g=\begin{pmatrix}0&0\\0&1728/5329\end{pmatrix},\qquad
\Omega^s_{xy}=0. \tag{15}$$

Here $w_x=-\sqrt3$ is radial and $w_y=-i\sqrt3$ is angular. The $y$-direction
is therefore a verified independent retained tangent, while $H^2=I$ still
gives gap $2$ at the same point. This is an ordinary exact elliptic-function
evaluation supplemented by finite exact arithmetic, not a numerical-grid claim.

## 7. Status boundaries

* **Ordinary proof from standard elliptic input:** A–D for the unfolded model;
  A–D and the displayed rank-one witness for the folded model.
* **Standard cited analytic input:** existence, periodicity and pole valence
  of $\wp$ (DLMF locators in §1); its half-period critical points (DLMF
  23.2.10 plus the exhaustive pole-count proof in §5); and the standard Jacobi
  periods/differential equation used only for the optional explicit $z_0$.
  The ODE normalization itself is re-derived in §6.
* **Exact computation:** the symbolic chart identities, projector/gap checks,
  QGT signs, pullback identity, normalized-frame counterexample, fold pole
  chart, and finite arithmetic in `exact_checks.py`/`CHECKS.txt`.
* **Not claimed:** a microscopic tight-binding derivation, physical
  realizability, a global smooth eigenframe, a nonzero tangent at an unfolded
  ramification point, a Chern wall/jump, novelty or priority.
