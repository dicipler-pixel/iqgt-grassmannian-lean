# A complete two-periodic gapped Chern model with singular pullback QGT

## Outcome and status

The Hamiltonian

$$
H(x,y)=\sin x\,\sigma_x+\sin y\,\sigma_y+(-1+\cos x+\cos y)\,\sigma_z
$$

on the **Brillouin torus** $(\mathbb R/2\pi\mathbb Z)^2$ satisfies gates A–D. Its selected line bundles have signed Chern integers $\mp1$, its selected cross-gap is everywhere at least $2$, and its actual pullback QGT has an exactly determined singular locus. At $p_*=(\pi/2,\pi/2)$ the QGT rank is one, with an explicit nonzero retained tangent, and the spectral gap is $2\sqrt3$.

This is an ordinary exact mathematical construction supported by exact matrix algebra. It is not a finite-grid Chern computation, a spherical-coordinate model of the base, or a claim about a particular material. No novelty or priority claim is made. No jump or singular continuation wall is invoked, so gate E has no additional premise to verify.

## 1. Conventions and gate A: regular line bundles on a genuine torus

Identify $z=x+iy$ and take the complex torus

$$
T=\mathbb C/L,\qquad L=2\pi\mathbb Z+2\pi i\mathbb Z,
$$

oriented by $dx\wedge dy$. Equivalently, use the fundamental cell $[0,2\pi)^2$ with opposite edges identified in the same orientation. This is the momentum-space/Brillouin torus in lattice units, not a real-space torus and not a relabelling of $S^2$.

With the standard Pauli matrices, write

$$
d=(d_1,d_2,d_3)=(\sin x,\sin y,-1+\cos x+\cos y),\qquad
r=|d|,\qquad n=d/r.
$$

Then

$$
H=d\cdot\sigma=
\begin{pmatrix}
d_3&d_1-id_2\\
d_1+id_2&-d_3
\end{pmatrix}.
$$

Define, for $s\in\{+1,-1\}$,

$$
P_s=\frac12\left(I+s\,n\cdot\sigma\right)
=\frac1{2r}
\begin{pmatrix}
r+s d_3&s(d_1-id_2)\\
s(d_1+id_2)&r-s d_3
\end{pmatrix}.
$$

The exact identity $H^2=r^2I$ gives $(n\cdot\sigma)^2=I$. Consequently $P_s^2=P_s=P_s^\dagger$, $\operatorname{tr}P_s=1$, and $P_++P_-=I$. Thus $\operatorname{Ran}P_s$ is a smooth orthogonal complex line subbundle of the trivial $\mathbb C^2$ bundle.

Section 2 proves $r\ge1$ before this normalization is used. Hence $d/r$ and every component of $P_s$ are real-analytic, not merely smooth. Moreover

$$
H(x+2\pi,y)=H(x,y)=H(x,y+2\pi),
$$

and the same holds for $P_s$ and all derivatives because the entries are periodic real-analytic functions. This proves regularity through every edge, including all transverse jets. There are no poles, phase gluing conditions, spherical coordinate charts on the base, or grid sums.

The QGT convention is the one used in the preceding project report:

$$
Q^s_{\mu\nu}=\operatorname{tr}\bigl(P_s\,\partial_\mu P_s\,\partial_\nu P_s\bigr),
\qquad g_{\mu\nu}=\operatorname{Re}Q^s_{\mu\nu},
\qquad \Omega^s_{\mu\nu}=-2\operatorname{Im}Q^s_{\mu\nu}.
\tag{1}
$$

## 2. Gate B: exact positive selected spectral cross-gap

Since $H^2=r^2I$ and $H$ has trace zero, its eigenvalues are $+r$ and $-r$. More directly,

$$
H P_s=s rP_s,\qquad H(I-P_s)=-s r(I-P_s),
$$

so $P_s$ selects eigenvalue $sr$ and its orthogonal complement has eigenvalue $-sr$. The selected cross-gap is therefore exactly

$$
\Delta_{\rm spec}(x,y)=2r(x,y),
$$

for either sign $s$.

Set $a=\cos x$, $b=\cos y$. Direct expansion gives

$$
\begin{aligned}
r^2
&=\sin^2x+\sin^2y+(-1+\cos x+\cos y)^2\\
&=3-2a-2b+2ab
=1+2(1-a)(1-b).
\end{aligned}
\tag{2}
$$

Because $a,b\in[-1,1]$, both factors in $(1-a)(1-b)$ lie in $[0,2]$. Hence

$$
1\le r^2\le9,\qquad 1\le r\le3,\qquad \boxed{2\le\Delta_{\rm spec}\le6.}
$$

The lower endpoint is attained whenever $\cos x=1$ or $\cos y=1$, and the upper endpoint at $x=y=\pi$. This is an exact uniform estimate on the quotient torus, including every edge. No positivity is inferred from a numerical normalization.

## 3. Gate C: signed degree and closed-base Chern integer

The target $S^2$ is oriented by its outward-normal area form: at $q\in S^2$, tangent vectors $u,v$ are positively oriented when $q\cdot(u\times v)>0$.

We use the regular-value degree theorem for the north pole $N=(0,0,1)$. If $n(x,y)=N$, then $\sin x=\sin y=0$ and $d_3>0$. Modulo $2\pi$, the only possibilities are the four points $x,y\in\{0,\pi\}$, where $d_3$ is respectively

$$
\begin{array}{c|cccc}
(x,y)&(0,0)&(\pi,0)&(0,\pi)&(\pi,\pi)\\ \hline
d_3&1&-1&-1&-3 .
\end{array}
$$

Thus $n^{-1}(N)=\{(0,0)\}$. At this unique preimage, $r=1$, $d=N$, and

$$
\partial_xd=(1,0,0),\qquad \partial_y d=(0,1,0).
$$

Because $d$ is orthogonal to both velocities there,

$$
D n_{(0,0)}(\partial_x)=(1,0,0),\qquad
D n_{(0,0)}(\partial_y)=(0,1,0).
$$

The differential is therefore an isomorphism onto $T_NS^2$ and sends the oriented base frame to the oriented target frame. The local mapping degree is $+1$, and uniqueness of the preimage proves

$$
\boxed{\deg n=+1.}
\tag{3}
$$

This argument uses only a regular value and its exact preimage; it does not rely on the QGT being nonsingular everywhere.

For the Chern sign, let $F_s$ be the unitary Chern-connection curvature of the line $\operatorname{Ran}P_s$, normalized by $c_1=(i/2\pi)[F_s]$. In a unitary local frame,

$$
F_s=\operatorname{tr}(P_s\,dP_s\wedge dP_s),\qquad iF_s=\Omega^s,
$$

where $\Omega^s$ is the two-form associated with (1). Proposition 1 below gives $\Omega^s=-(s/2)n^*\omega_{S^2}$. Since $\int_{S^2}\omega_{S^2}=4\pi$,

$$
C_s:=\frac1{2\pi}\int_T\Omega^s
=-\frac{s}{4\pi}\int_T n^*\omega_{S^2}
=-s\deg n.
$$

With the stated orientations, the closed-base integers are

$$
\boxed{\deg n=1,\qquad C_{+1}=-1,\qquad C_{-1}=+1.}
\tag{4}
$$

In particular these are the Chern integers of the actual rank-one bundles, not a determinant-zero inference or an absolute-value assignment.

## 4. General two-band QGT/rank identity

**Proposition 1.** Let $d:M\to\mathbb R^3\setminus\{0\}$ be smooth, put $r=|d|$, $n=d/r$, and define $P_s$ and $Q^s$ as above. In any local coordinates, set $a=\partial_xd$, $b=\partial_yd$, and $\Delta=d\cdot(a\times b)$. Then

$$
Q^s_{\mu\nu}
=\frac14\,\partial_\mu n\cdot\partial_\nu n
+\frac{is}{4}\,n\cdot(\partial_\mu n\times\partial_\nu n),
\tag{5}
$$

$$
g_{\mu\nu}
=\frac{r^2\,\partial_\mu d\cdot\partial_\nu d
-(d\cdot\partial_\mu d)(d\cdot\partial_\nu d)}{4r^4},
\tag{6}
$$

$$
\Omega^s_{xy}=-\frac{s\Delta}{2r^3},
\qquad
\boxed{\det g=\frac{\Delta^2}{16r^6}=\frac{(\Omega^s_{xy})^2}{4}.}
\tag{7}
$$

**Proof.** Pauli multiplication and $\operatorname{tr}(\sigma_j\sigma_k)=2\delta_{jk}$ give

$$
\operatorname{tr}(P_s\partial_xP_s\partial_yP_s)
=\frac14\partial_xn\cdot\partial_yn
+\frac{is}{4}n\cdot(\partial_xn\times\partial_yn),
$$

which is (5), and its real and imaginary parts give $g$ and $\Omega$ in convention (1). Differentiating $n=d/r$ gives

$$
\partial_\mu n=\frac1r\left(\partial_\mu d-d\,\frac{d\cdot\partial_\mu d}{r^2}\right),
$$

from which (6) and $n\cdot(\partial_xn\times\partial_yn)=\Delta/r^3$ follow immediately.

Finally, Lagrange's identity for vectors in $\mathbb R^3$ gives

$$
\det g=\frac1{16}\left(|\partial_xn|^2|\partial_yn|^2
-(\partial_xn\cdot\partial_yn)^2\right)
=\frac1{16}|\partial_xn\times\partial_yn|^2.
$$

Both velocities are tangent to the unit sphere, so their cross product is normal to it; its length is therefore $|n\cdot(\partial_xn\times\partial_yn)|=|\Delta|/r^3$. This proves (7). $\square$

The proposition also separates spectral and metric rank: $d\ne0$ controls the gap, whereas $\Delta=0$ exactly controls loss of two-dimensional QGT rank.

## 5. Gate D: the full singular locus and an explicit surviving tangent

Put

$$
u=1-\cos x,\qquad v=1-\cos y.
$$

For this model (2) and direct cross-product expansion give

$$
r^2=1+2uv,
\qquad
\Delta=\cos x+\cos y-\cos x\cos y=1-uv.
$$

Therefore (6)–(7) specialize to

$$
\Omega^s_{xy}=-\frac{s(1-uv)}{2(1+2uv)^{3/2}},
\qquad
\boxed{\det g=\frac{(1-uv)^2}{16(1+2uv)^3}.}
\tag{8}
$$

Thus the exact pullback-metric singular locus is

$$
\boxed{\mathcal S=\{(x,y)\in T:(1-\cos x)(1-\cos y)=1\}.}
$$

Off $\mathcal S$ the determinant is strictly positive. At every point of $\mathcal S$, $r^2=3$ and the selected gap remains exactly $2\sqrt3$. We do not claim that the rank is one at every point of $\mathcal S$; the following explicit point certifies a retained tangent where claimed.

At $p_*=(\pi/2,\pi/2)$,

$$
d_*=(1,1,-1),\qquad r_*=\sqrt3,\qquad
\partial_xd=\partial_yd=(0,0,-1).
$$

The regular normalized map has velocities

$$
A_*:=D n_{p_*}(\partial_x)=D n_{p_*}(\partial_y)
=-\frac{(1,1,2)}{3\sqrt3}\ne0,
\qquad |A_*|^2=\frac29.
$$

Hence

$$
D n_{p_*}(\partial_x-\partial_y)=0,
\qquad D n_{p_*}(\partial_x+\partial_y)=2A_*\ne0,
$$

so the actual differential of $n$, and equivalently of the projector, has rank exactly one. Equation (6), or $g_{\mu\nu}=\frac14\partial_\mu n\cdot\partial_\nu n$, gives

$$
\boxed{
g(p_*)=\frac1{18}
\begin{pmatrix}
1&1\\
1&1
\end{pmatrix},\qquad \det g(p_*)=0,\qquad \Omega^s_{xy}(p_*)=0.}
\tag{9}
$$

The nonzero row/column is not a coordinate artifact: $x,y$ are regular global coordinates on the universal cover of the torus, $P_s$ is real-analytic there, and the computed Gram null and retained vectors are genuine torus tangent vectors. Also

$$
H(p_*)=\begin{pmatrix}-1&1-i\\1+i&1\end{pmatrix},\qquad H(p_*)^2=3I,
$$

so the selected gap at this exact metric-null point is $2\sqrt3$. Gates B and D therefore hold simultaneously.

## 6. Gate F: exact reproducible checks and limits

From the project root, run

```bash
PYTHONDONTWRITEBYTECODE=1 python3 research/chern-lattice/model/check_qwz.py \
  > research/chern-lattice/model/check-output.txt
sha256sum research/chern-lattice/model/check_qwz.py \
  research/chern-lattice/model/check-output.txt
```

The checked run exited **0** and reported **57 exact assertions passed** under Python 3.12.14 and SymPy 1.14.0. The checks include the explicit Hermitian matrix, separate periodicities, $H^2=r^2I$, both projectors and their selected/complementary eigenvalues, normalization derivatives, the determinant/curvature formulas, direct finite-matrix QGT evaluations for both signs at three exact points, the unique north-pole preimage filter and its differential, and the exact rank-one/null/retained tangent data at $p_*$.

Source SHA-256:

`07f3ef978b58d543d31fc2752e8eb5418d06483f471033ecc42dfe982a2cb1e2`

Output SHA-256:

`806c2128e6d560c4d74c7a6652b020749df0d09b38e857555dcba8795ed2fc30`

The output is `research/chern-lattice/model/check-output.txt`, with status `PASS`. These are exact symbolic checks and falsification support for the ordinary proof. The Chern integer is proved above by the regular-value degree theorem, not by a finite-grid integral. No Lean elaboration was attempted in this lane, and no machine-formal proof is claimed.

### Gate ledger

- **A — proved locally:** real-analytic orthogonal line projectors on $\mathbb C/(2\pi\mathbb Z+2\pi i\mathbb Z)$, with separate full edge periodicity and no poles.
- **B — proved locally:** exact spectrum $\{\pm r\}$ and uniform selected gap $2r\in[2,6]$.
- **C — proved using the standard regular-value degree theorem:** $\deg n=1$; the sign and Chern integral are derived explicitly, giving $C_s=-s$.
- **D — proved locally:** exact determinant-zero locus, exact rank-one QGT at $p_*$, a nonzero retained tangent, and gap $2\sqrt3$ there.
- **E — not invoked:** there is no wall or claimed charge exchange.
- **F — ordinary exact proof plus 57 reproducible exact checks:** no numerical topology claim, no formal Lean claim, and no physical or novelty overclaim.
