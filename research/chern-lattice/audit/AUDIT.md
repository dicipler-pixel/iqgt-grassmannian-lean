# D8 independent audit: elliptic lattice candidate and alternatives

**Status.** Ordinary exact mathematical verification, plus independent exact
symbolic checks. No Lean formalization and no finite-grid degree evidence are
claimed. `PROVED` below means proved in this note from the stated standard
elliptic-function and differential-topology facts; it is not a priority claim.

## Verdict

1. The **unfolded** map $z\mapsto \wp_\Lambda(z)$ gives a smooth,
   two-periodic, two-band projective Hamiltonian on $\mathbb C/\Lambda$ with
   exact selected cross-gap $2$ and project-convention Chern number $C_s=-2s$.
   Its pullback QGT metric has rank zero at exactly the three finite
   half-period ramification points and at the pole class. Thus it passes A--D
   if isolated rank-zero points satisfy D. **It does not have a surviving
   independent tangent direction at any of those four points.**
2. The composed map $\gamma\circ\wp$ also has degree $2$, gap $2$, and smooth
   pole/edge charts. On the fold locus $|\wp|=1$, its metric is rank one when
   $\wp'\ne0$. A blanket rank-one assertion without this hypothesis is false.
   After an explicit positive scaling of the lattice, every half-period
   critical value lies strictly inside the unit disc, and the whole fold locus
   has rank-one metric with a nonzero tangent direction. This passes the
   stronger D scope as well.
3. A simpler trigonometric QWZ model with mass $m=1$ also passes A--D on the
   Brillouin torus. Its gap is at least $2$, its project-convention Chern number
   is $C_s=+s$, and at $x=y=\pi/2$ its rank-one Gram matrix is exactly
   $\begin{pmatrix}1&1\\1&1\end{pmatrix}/18$ while the gap is $2\sqrt3$.
4. The naive spherical-coordinate torus alternative
   $(x,y)\mapsto(\sin y\cos x,\sin y\sin x,\cos y)$ is **not** a nonzero-Chern
   model: its degree is exactly zero. Its smoothness and rank-one metric loss
   do not repair C.

## 1. Base, projectors, and conventions

Let $\Lambda=\mathbb Z\omega_1+\mathbb Z\omega_2$, with $\omega_1,\omega_2$
independent over $\mathbb R$, and let $T=\mathbb C/\Lambda$, oriented by
$dx\wedge dy$ for $z=x+iy$. This is the actual closed base, with opposite edges
of the fundamental parallelogram identified. It may be interpreted as a
Brillouin parameter torus for a continuum two-band Hamiltonian; no microscopic
real-space hopping realization is claimed here.

For $w=u+iv$ put

$$
N(w)=\frac{(2u,2v,1-u^2-v^2)}{1+u^2+v^2},\qquad D_w=1+|w|^2.
$$

The selected-band projectors and Hamiltonian are

$$
P_s(w)=\frac{I+sN(w)\cdot\sigma}{2},\qquad H(w)=N(w)\cdot\sigma,
\qquad s\in\{+1,-1\}.
$$

In particular

$$
P_+(w)=\frac1{D_w}
\begin{pmatrix}1&\bar w\\w&|w|^2\end{pmatrix},\qquad P_-=I-P_+.
$$

These are Hermitian rank-one orthogonal projectors. The finite-chart candidate
is $P_s^\wp(z)=P_s(\wp(z))$ and $H^\wp(z)=H(\wp(z))$; the next section gives
its pole chart, so it is a bundle map on $T$, not a grid sum.

Use the prior project's conventions

$$
g(V,W)=\frac12\operatorname{Tr}(VW),\qquad
\Omega(V,W)=i\operatorname{Tr}(P[V,W]).
$$

Pauli-matrix algebra gives, for $V=\partial_xP_s$ and $W=\partial_yP_s$,

$$
g_{\mu\nu}=\frac14\partial_\mu N\cdot\partial_\nu N,
\qquad
\Omega^s_{\mu\nu}=-\frac{s}{2}N\cdot
(\partial_\mu N\times\partial_\nu N). \tag{1}
$$

This derivation, rather than inheritance of a remembered sign, fixes the Chern
sign below.

## 2. A: regularity through poles and identified edges

### 2.1 Unfolded model

The Weierstrass function is meromorphic and doubly periodic, with a double pole
only at lattice classes and local expansion

$$
\wp(z_0+\zeta)=\zeta^{-2}+O(\zeta^2),\qquad z_0\in\Lambda.
$$

Away from the pole, $P_s^\wp$ is real analytic in $(x,y)$. Around a pole use
$q=1/\wp$. It extends holomorphically by $q(z_0)=0$ and

$$
q(\zeta)=\zeta^2+O(\zeta^6),\qquad q'(\zeta)=2\zeta+O(\zeta^5). \tag{2}
$$

Since $N(1/q)=(2\operatorname{Re}q,-2\operatorname{Im}q,|q|^2-1)/(1+|q|^2)$,
the pole-chart projectors are exactly

$$
P_+(q)=\frac1{1+|q|^2}
\begin{pmatrix}|q|^2&q\\\bar q&1\end{pmatrix},\qquad
P_-(q)=\frac1{1+|q|^2}
\begin{pmatrix}1&-q\\-\bar q&|q|^2\end{pmatrix}. \tag{3}
$$

Their values at $q=0$ are respectively $\operatorname{diag}(0,1)$ and
$\operatorname{diag}(1,0)$. These formulas are real analytic in
$(\operatorname{Re}q,\operatorname{Im}q)$ and agree with the finite chart for
$q=1/w$. Hence the abstract projectors extend smoothly through the pole; the
apparent singularity of $N(w)$ as $|w|\to\infty$ is only a chart expression.

For every lattice period $\omega$, $\wp(z+\omega)=\wp(z)$ identically as a
meromorphic function. The finite-chart map and all its derivatives therefore
agree on opposite edges. The pole chart descends at the lattice-point classes.
Together these charts give a smooth projector on the quotient torus.

### 2.2 Folded model

Let

$$
f(r)=r\left(5-\frac{10}{3}r^2+r^4\right),\qquad
\gamma(w)=f(|w|)\frac{w}{|w|}=w\left(5-\frac{10}{3}|w|^2+|w|^4\right),
$$

with $\gamma(0)=0$ and $\gamma(\infty)=\infty$. It is smooth at zero because
the last expression is polynomial in $w,\bar w$. If $\zeta=1/w$ and
$\eta=1/\gamma(w)$, then

$$
\eta=\frac{\zeta|\zeta|^4}{1-\frac{10}{3}|\zeta|^2+5|\zeta|^4}, \tag{4}
$$

which is smooth at $\zeta=0$. Thus $\gamma:\mathbb{CP}^1\to\mathbb{CP}^1$ is
smooth everywhere. At a pole of $\wp$, substituting $\zeta=q=1/\wp$ into (4)
proves smoothness of $\gamma(\wp(z))$ in regular source and target charts. In
particular, no spherical coordinate singularity is being mistaken for bundle
regularity. Periodicity and edge regularity again follow from periodicity of
$\wp$ itself.

## 3. B: exact selected spectral cross-gap

Since $|N(w)|=1$ identically, $H(w)^2=I$, so its eigenvalues are $+1$ and $-1$.
The band selected by $P_s$ has $H$-eigenvalue $s$, and its orthogonal
complement has eigenvalue $-s$. Their exact separation is $2$ at every regular
chart point. The pole limits (3) are again complementary projections onto
eigenspaces of $H(\infty)=-\sigma_z$, so the same two eigenvalues and gap $2$
hold there. This is an everywhere statement, including every non-immersive
point and every fold point below. No unproved normalization or numerical gap
estimate is involved.

## 4. C: degree and signed Chern number

### 4.1 The elliptic map has degree two

Regard $\wp:T\to\mathbb{CP}^1$ as a holomorphic map. For a finite regular value
$w_0$, $\wp-w_0$ has a double pole only at the lattice class. The torus
zero/pole counting theorem therefore gives two zeros counting multiplicity;
regularity makes them two distinct simple zeros. At either preimage, writing
$\wp'=a+ib\ne0$, its real differential with respect to $(x,y)$ and $(u,v)$ is

$$
\begin{pmatrix}a&-b\\b&a\end{pmatrix},
$$

with determinant $a^2+b^2>0$. Both local degrees are $+1$, so
$\deg\wp=2$ for the orientations $dx\wedge dy$ and $du\wedge dv$.

The denominator of (1) has the exact identity

$$
N(w)\cdot(N_u(w)\times N_v(w))=\frac4{(1+|w|^2)^2}, \tag{5}
$$

and $4/(1+|w|^2)^2\,du\wedge dv$ is the unit-sphere area form, with total
integral $4\pi$. Pullback under a degree-$d$ map multiplies its integral by
$d$. Consequently (1) gives

$$
C_s^\wp:=\frac1{2\pi}\int_T\Omega^s
=-\frac{s}{2}\frac{4\pi\deg\wp}{2\pi}
=\boxed{-2s}. \tag{6}
$$

The sign here rests on the stated base/target orientations and the explicit
projector convention, not on finite-grid sampling.

### 4.2 The folded map has the same degree

The radial derivative is $f'(r)=5(r^2-1)^2\ge0$, vanishing only at the isolated
radius $r=1$. Integration therefore shows $f$ is strictly increasing; it tends
to $0$ at $r=0$ and $+\infty$ as $r\to+\infty$. Thus $\gamma$ is bijective.
Compactness makes it a homeomorphism, and its differential at $w=0$ is
$5I$, so $\deg\gamma=+1$. Smooth composition multiplies degrees:

$$
\deg(\gamma\circ\wp)=(+1)(+2)=+2.
$$

It follows that $C_s[\gamma\circ\wp]=-2s$ as well. No charge jump or exchange
is invoked: this is a direct degree/pullback calculation for each fixed map.

## 5. D: exact metric singularities and gap at the singularities

### 5.1 Unfolded rank-zero scope

For a holomorphic finite-chart value $w=\wp(z)$, write $\wp'=a+ib$. The
Cauchy--Riemann equations give $w_x=(a,b)$ and $w_y=(-b,a)$. From (1), (5), and
the analogous metric identity,

$$
\boxed{\;
g=\frac{|\wp'|^2}{(1+|\wp|^2)^2}(dx^2+dy^2),\qquad
\Omega^s_{xy}=-\frac{2s|\wp'|^2}{(1+|\wp|^2)^2}.
\;} \tag{7}
$$

At a pole, replacing $(\wp,\wp')$ by $(q,q')$ leaves the same formulas invariant:

$$
\frac{|\wp'|^2}{(1+|\wp|^2)^2}
=\frac{|q'|^2}{(1+|q|^2)^2},\qquad q=1/\wp. \tag{8}
$$

Thus the apparent blow-up in the finite-$w$ formula is removable and has the
actual smooth limit $g=0$ at $q=0$ by (2).

The finite zeros of $\wp'$ are the three nonzero half-period classes
$h_1=\omega_1/2$, $h_2=\omega_2/2$, and $h_3=(\omega_1+\omega_2)/2$. Indeed,
oddness and periodicity give $\wp'(h_i)=0$; the triple pole of $\wp'$ at zero
and zero/pole counting imply there are exactly three zeros counting
multiplicity, so these are all and are simple. Together with the pole chart,
(7)--(8) prove:

* away from $\{0,h_1,h_2,h_3\}\subset T$, $g$ is positive definite;
* at each of those four points, both tangent rows and the determinant vanish;
* the selected cross-gap remains exactly $2$ at all four points.

This establishes D in the isolated rank-zero sense. Any statement that an
independent retained tangent survives at these points would be false.

### 5.2 Folded rank-one locus and the required hypothesis

Away from zeros and poles, set $\rho=|\wp|$ and
$\lambda=\wp'/\wp=a+ib$. At $F=\gamma\circ\wp$, the target radial coordinate is
$R=f(\rho)$ and angular coordinate is $\theta=\arg\wp$. The exact differentials
are

$$
(\rho_x,\rho_y)=(\rho a,-\rho b),\qquad
(\theta_x,\theta_y)=(b,a),\qquad(R_x,R_y)=f'(\rho)(\rho_x,\rho_y).
$$

Substitution into the target metric $(dR^2+R^2d\theta^2)/(1+R^2)^2$ gives

$$
\begin{aligned}
g_{xx}&=K(\rho^2f'^2a^2+f^2b^2),\\
g_{xy}&=Kab(f^2-\rho^2f'^2),\\
g_{yy}&=K(\rho^2f'^2b^2+f^2a^2),
\end{aligned}\qquad K=(1+f^2)^{-2}. \tag{9}
$$

On the fold locus $\rho=1$, $f'(1)=0$, $f(1)=8/3$, and therefore

$$
\boxed{\;
g\big|_{|\wp|=1}=\frac{576}{5329}(d\theta)^2
=\frac{576}{5329}
\begin{pmatrix}b^2&ab\\ab&a^2\end{pmatrix},\qquad
\theta=\arg\wp.
\;} \tag{10}
$$

If $\lambda\ne0$, this matrix has determinant zero and rank exactly one. The
radial direction $a\partial_x-b\partial_y$ is a zero row, while
$b\partial_x+a\partial_y$ is independent and retained: its unit positive
direction has squared metric norm $(576/5329)|\lambda|^2>0$. If $\lambda=0$,
(10) is instead the zero matrix. **Thus nonzero $\wp'$ on the fold is
essential.**

For a stronger version valid on the entire fold locus, scale the lattice.
Write $e_i=\wp_\Lambda(h_i)$ for its three finite critical values, put
$M=\max_i|e_i|$ and $a=2+M>1$, and use $a\Lambda$. Scaling gives

$$
\wp_{a\Lambda}(z)=a^{-2}\wp_\Lambda(z/a),\qquad
\wp_{a\Lambda}(ah_i)=a^{-2}e_i.
$$

Since $|e_i|\le M<a$ and $a>1$, every $|a^{-2}e_i|<1$. The pole has value
$\infty$, also off $|\wp|=1$. Hence no critical point of $\wp_{a\Lambda}$ lies
on the fold locus. Moreover $1$ is a regular value, so it has two simple
preimages, which are $\pm z_*$ modulo $a\Lambda$. At either, (10) is an
explicit rank-one Gram evaluation; at $z_*$, $\lambda=\wp'(z_*)\ne0$.
The gap is still exactly $2$, and the degree/Chern calculation is unchanged.

### 5.3 Independent simpler QWZ realization

The following real-analytic trigonometric model avoids elliptic-function facts
entirely. On the Brillouin torus $T_B=\mathbb R^2/(2\pi\mathbb Z)^2$, define

$$
d=(\sin x,\sin y,1+\cos x+\cos y),\qquad R=|d|,\qquad N=d/R,
$$

with physical Hamiltonian $K=d\cdot\sigma$ and spectral projectors
$P_s=(I+sN\cdot\sigma)/2$. The normalized companion $N\cdot\sigma$ has the
same projectors but should not be confused with $K$ when reporting energies.
All entries and all derivatives agree on identified edges, so A is immediate.
Moreover

$$
R^2=3+2(\cos x+\cos y+\cos x\cos y)
=1+2(1+\cos x)(1+\cos y)\ge1. \tag{11}
$$

Thus no Dirac point occurs. Since $K^2=R^2I$, its two eigenvalues are $\pm R$;
$P_s$ selects $sR$, and the selected cross-gap $2R$ is everywhere at least $2$.
This is an exact lower bound, not a grid estimate.

For C, the north pole $(0,0,1)$ is a regular value. Its only preimages are
$(0,0),(0,\pi),(\pi,0)$, since $N_1=N_2=0$ forces $x,y\in\{0,\pi\}$ and the
fourth high-symmetry point $(\pi,\pi)$ maps to the south pole. Near a north
preimage, the oriented north-chart Jacobian has sign
$\operatorname{sgn}(\cos x\cos y)$, respectively $+,-,-$. Hence
$\deg N=+1-1-1=-1$. Equation (1) and the same degree/pullback formula give

$$
\boxed{C_s^{QWZ}=-s\deg N=+s.} \tag{12}
$$

For D, direct differentiation gives

$$
d\cdot(d_x\times d_y)=\cos x+\cos y+\cos x\cos y,
\qquad
N\cdot(N_x\times N_y)=R^{-3}d\cdot(d_x\times d_y).
$$

At $(x,y)=(\pi/2,\pi/2)$, $d=(1,1,1)$ and $R^2=3$. The exact normalized
derivatives are

$$
N_x=N_y=\frac{(1,1,-2)}{3\sqrt3},
$$

and therefore

$$
\boxed{\;
g=\frac14
\begin{pmatrix}|N_x|^2&N_x\cdot N_y\\N_x\cdot N_y&|N_y|^2\end{pmatrix}
=\frac1{18}\begin{pmatrix}1&1\\1&1\end{pmatrix}.
\;} \tag{13}
$$

This has kernel direction $\partial_x-\partial_y$ and rank exactly one;
$\partial_x+\partial_y$ is independent and retained because
its norm under (13) is $2/9>0$. The curvature numerator and
$\Omega_{xy}^s$ vanish there, while $2R=2\sqrt3$ remains the exact selected
cross-gap. No coordinate singularity is involved.

This QWZ example is a genuine smooth two-band Bloch/projector model on the
Brillouin torus. It does not rely on the Weierstrass construction and makes no
additional claim of microscopic or experimental completeness.

## 6. E: no wall or jump is being inferred

All Chern statements above are for individually smooth maps on a fixed closed
torus. Gram rank loss is not used as evidence for a Chern change. In the
unfolded model the curvature density vanishes at the four critical points; on
the fold (10), the curvature density also vanishes because $f'(1)=0$. Neither
local vanishing alters the independently computed global degree. No QGT value
is assigned to any singular continuation wall because no continuation wall is
part of either construction.

## 7. Exact alternative obstruction

On $T_0=\mathbb R^2/(2\pi\mathbb Z)^2$, define

$$
N_t(x,y)=(\sin y\cos x,\sin y\sin x,\cos y).
$$

This formula is smooth at the poles and across all torus edges. Direct
calculation gives

$$
g=\begin{pmatrix}\sin^2y/4&0\\0&1/4\end{pmatrix},\qquad
N_t\cdot(\partial_xN_t\times\partial_yN_t)=-\sin y,
$$

so its metric is rank one at $y=0,\pi$ and its selected gap is again $2$.
Nevertheless

$$
\frac1{2\pi}\int_{T_0}\Omega^s
=\frac{s}{4\pi}\int_0^{2\pi}\!\!\int_0^{2\pi}\sin y\,dx\,dy=0.
$$

Explicitly, the target $(1,0,0)$ has preimages $(0,\pi/2)$ and
$(\pi,3\pi/2)$, with opposite oriented area densities $-1$ and $+1$.
Therefore this candidate satisfies A, B, and D but fails C. Restricting $y$ to
$[0,\pi]$ does not silently fix this: its $y=0$ and $y=\pi$ values differ, so
that interval alone does not provide the stated periodic torus map.

## 8. F: independent exact computation receipt

From `.ultramath/smxt45yqa/m8/`:

```bash
PYTHONDONTWRITEBYTECODE=1 python3 audit_checks.py > audit_checks.json
sha256sum audit_checks.py audit_checks.json
```

Observed exit status was $0$, with SymPy 1.14.0 and
`ALL EXACT SYMBOLIC ASSERTIONS PASSED` for 79 named assertions. SHA-256:

```text
08914887d5e1940cec47cae0aef3b31cec97faf6ae9527d8d3ff16dbadd971ce  audit_checks.py
24e8172bd705b7f25ec3180ba0702483f5a93a245b5b04ae1c1b62a7eb25814f  audit_checks.json
```

The script independently checks stereographic normalization, metric and area
signs, finite and pole-chart projector idempotence/Hermiticity/frame
orientation, direct matrix QGT signs at exact rational samples, the
$\gamma$ infinity chart, general folded metric/determinant/rank-one formulas,
the QWZ norm/gap identity, north preimages, exact singular Gram matrix and
matrix curvature, and the trigonometric counterexample. These are exact
finite-chart calculations, not replacements for the degree arguments above.

**Standard inputs independently replayed in the source lane.** DLMF 1.2.9
(2026-12-15), equations 23.2.4 (series), 23.2.9--10 (periods and half-period
zeros), and 23.9.2 (Laurent series), together with the ordinary torus
argument principle and regular-value degree theorem, are the external inputs.
The local proof of ramification and the oriented covering integral is given
above. Exact source URLs, body hashes, access boundaries, and McMullen's
independent degree-two statement are recorded in the D7 source ledger reviewed
in `ARTIFACT_REVIEW.md`; no novelty conclusion is drawn from those sources.

**Preserved failure.** The first run failed the infinity-chart scalar check:
I had mistakenly coded `1/(h_at_inv/t)` rather than `1/h_at_inv`, producing the
nonzero residual $3t^2(t-1)/(15t^2-10t+3)$. The code was corrected, not the
mathematical formula, and the rerun then passed. During self-review I also
caught a draft QWZ normalization mismatch: $N\cdot\sigma$ has constant gap
$2$, whereas the asserted variable gap $2R$ belongs to the physical
$K=d\cdot\sigma$. Section 5.3 now uses $K$ and its spectral projectors, and the
harness separately checks $K^2=3I$ at the singular metric point. The $c_1=0$
trigonometric result and the rank-zero failure of an unqualified fold claim
are substantive candidate failures and are retained above.

No machine-formal proof of elliptic analysis or degree is claimed. The
separate cross-artifact review records a later cold Lean rebuild of the
candidate-connected finite-matrix core and the non-final derivative failures;
see `ARTIFACT_REVIEW.md`. No numerical spectral or degree theorem, novel
physical realization, universal wall law, or novelty/priority claim is made.
