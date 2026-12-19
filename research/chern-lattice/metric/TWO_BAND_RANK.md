# Two-band QGT rank certificate and the trigonometric torus application

This note isolates the metric calculation proved fully in
[`../model/TRIGONOMETRIC_QWZ.md`](../model/TRIGONOMETRIC_QWZ.md).
It uses $Q^s_{\mu\nu}=\operatorname{tr}(P_s\partial_\mu P_s\partial_\nu P_s)$,
$g=\operatorname{Re}Q$, and $\Omega^s=-2\operatorname{Im}Q^s$.

## General determinant/rank formula

For $d:M\to\mathbb R^3\setminus\{0\}$, let $r=|d|$, $n=d/r$, and
$P_s=(I+s n\cdot\sigma)/2$. If $a=\partial_xd$, $b=\partial_y d$, and
$\Delta=d\cdot(a\times b)$, then

$$
Q^s_{\mu\nu}=\frac14\partial_\mu n\cdot\partial_\nu n
+\frac{is}{4}n\cdot(\partial_\mu n\times\partial_\nu n),
$$

$$
g_{\mu\nu}=\frac{r^2\partial_\mu d\cdot\partial_\nu d
-(d\cdot\partial_\mu d)(d\cdot\partial_\nu d)}{4r^4},
\qquad
\Omega^s_{xy}=-\frac{s\Delta}{2r^3},
$$

and

$$
\boxed{\det g=\frac{\Delta^2}{16r^6}=\frac{(\Omega^s_{xy})^2}{4}.}
$$

Indeed, Pauli-matrix multiplication gives the first formula, and
$\partial_\mu n=r^{-1}(\partial_\mu d-r^{-2}d(d\cdot\partial_\mu d))$ gives the
second. Lagrange's identity gives
$16\det g=|\partial_xn\times\partial_yn|^2$. Since both derivatives are
 tangent to the unit sphere, this is $|\Delta|^2/r^6$. Gap positivity depends
on $r>0$, independently of $\Delta$.

## Exact application

For the Brillouin-torus Hamiltonian

$$
H=(\sin x,\sin y,-1+\cos x+\cos y)\cdot\sigma,
$$

put $u=1-\cos x$ and $v=1-\cos y$. Then

$$
r^2=1+2uv,\qquad \Delta=1-uv,
$$

so

$$
2r\in[2,6],\qquad
\Omega^s_{xy}=-\frac{s(1-uv)}{2(1+2uv)^{3/2}},\qquad
\det g=\frac{(1-uv)^2}{16(1+2uv)^3}.
$$

The exact singular locus is $uv=1$; on it $r^2=3$ and the selected gap is
$2\sqrt3$. At $p_*=(\pi/2,\pi/2)$,

$$
D n_*(\partial_x)=D n_*(\partial_y)
=-\frac{(1,1,2)}{3\sqrt3},\qquad |D n_*(\partial_x)|^2=\frac29.
$$

Therefore the differential has rank one, with null tangent
$\partial_x-\partial_y$ and retained tangent $\partial_x+\partial_y$, and

$$
g(p_*)=\frac1{18}\begin{pmatrix}1&1\\1&1\end{pmatrix},
\qquad \Omega^s_{xy}(p_*)=0.
$$

This is the actual projector/QGT pullback in regular torus coordinates, not a
raw coordinate singularity. No assertion is made that every point of $uv=1$
has rank one; the displayed point proves the claimed rank-one case. Exact
matrix checks and their SHA-256 receipt are recorded in the main report.
