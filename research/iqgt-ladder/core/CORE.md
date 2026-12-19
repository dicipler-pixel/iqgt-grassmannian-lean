# Core intrinsic QGT: residual sharpness, orientation, and complexification boundaries

**Lane:** D1, swarm `smxt2jomq/m5`  
**Scope:** finite-dimensional matrix witnesses and a general real-inner-product theorem. The Grassmannian identities below are proved algebraically for Hilbert–Schmidt tangents whenever the traces exist; no spectral gap or parameter-space immersion is needed.  
**Read-only baseline:** `research/layered-intrinsic-qgt/PROPOSITION.md`, SHA-256 `b02e1b94f9479ec0f457c703d842e9a4bb184727882755998a5e2e61fe99abe0`.

## 0. Claim ledger: what is and is not new

| Label | Result and exact status |
|---|---|
| **REUSED-known** | The frame-block identity $Q=\langle S_A,S_B\rangle_{\rm HS}$, Hermitian Gram determinant bound, compatible $J_\Pi$, and the real saturation family $aV+bJ_\Pi V$ are in the current corrected proposition. This note rederives them to fix signs and hypotheses; it does not claim priority. Mera–Ozawa two-band saturation and determinant inequalities are source-reported established literature in that anchor, not new IQGT results. |
| **PROVED-new in this artifact; no global novelty claim** | The exact **unscaled residual identity** (Theorem R below), its normalized form $\det G-\Omega^2/4=r\lVert Z\rVert_g^2$, and the recovery of the saturation coefficients from that residual. The abstract real-inner-product identity, all-case squared bound, and all-case equality criterion are checked in Lean. This is an elementary strengthening of the proof record, not a claim that the underlying determinant inequality is new mathematics. |
| **COUNTEREXAMPLE** | On the full complexified tangent, $i\operatorname{Tr}(\Pi[A,B])$ need not be real or equal $-2\operatorname{Im}Q(A,B)$. Exact $2\times2$ matrices are given below. Also, $\operatorname{rank}\Pi=1$ in a three-level space does not force every real pair to saturate. The latter control is also present in the current swarm's independently written audit script; it is a reused countertest, not a novelty claim. |
| **PROVED-new in this artifact** | A zero-layer/complex-null pair of exact examples: on a real tangent a zero layer form kills that induced layer but not necessarily the total tangent; on the complexification a nonzero induced layer can itself be $Q_\alpha$-null. |
| **REUSED-known / normalization audit** | $F_Q=4g/k$ is derived here only for the SLD convention and $\rho=\Pi/k$ undergoing unitary motion. It is not an arbitrary mixed-state identity and implies no irreversible entropy bound. |
| **OPEN formal bridge** | The Lean file proves the abstract residual theorem, not the matrix identification $X=J_\Pi V$, trace formula $\Omega=2g(X,W)$, or layer identities. Instantiating it with a matrix Frobenius inner product and a separately Lean-proved $J_\Pi$ interface is a precise next task. |

## 1. Intrinsic carrier and the real complex structure

Let $\Pi^2=\Pi=\Pi^\dagger$ and $R=I-\Pi$. The complexified off-diagonal tangent is

$$
T_\Pi^{\mathbb C}=\{A\in\mathrm{HS}:\Pi A\Pi=0,\ RAR=0\},
\qquad T_\Pi^{\mathbb R}=\{V\in T_\Pi^{\mathbb C}:V=V^\dagger\}.
$$

Both off-diagonal conditions matter. Define the two blocks

$$S_A=RA\Pi,\qquad U_A=\Pi AR,\qquad A=S_A+U_A.$$

For a real tangent, $U_V=S_V^\dagger$, so $V=S_V+S_V^\dagger$. Thus the general complex tangent has two independent blocks, whereas a real tangent is the adjoint graph of one block. The frame form is

$$Q_\Pi(A,B)=\operatorname{Tr}(\Pi A^\dagger B)
=\operatorname{Tr}(S_A^\dagger S_B)
=\langle S_A,S_B\rangle_{\rm HS}.$$

On real tangents put

$$g(V,W)=\operatorname{Re}Q(V,W)=\tfrac12\operatorname{Tr}(VW),
\qquad Q(V,W)=g(V,W)-\frac i2\Omega(V,W).$$

Self-adjointness is used in

$$\operatorname{Tr}\Pi[V,W]=Q(V,W)-Q(W,V)=2i\operatorname{Im}Q(V,W),
\qquad \Omega(V,W)=i\operatorname{Tr}\Pi[V,W]=-2\operatorname{Im}Q(V,W).$$

This is not a license to use the last two formulas on arbitrary complexified $A,B$; Section 3 gives a counterexample.

For real $V$, define

$$J_\Pi V=i[\Pi,V]=-iS_V+iS_V^\dagger.$$

It is self-adjoint, tangent, and satisfies

$$J_\Pi^2=-I,\qquad S_{J_\Pi V}=-iS_V,$$
$$g(J_\Pi V,J_\Pi W)=g(V,W),\qquad g(V,J_\Pi V)=0,$$
$$\boxed{\Omega(V,W)=2g(J_\Pi V,W)},\qquad
\Omega(V,J_\Pi V)=2g(V,V).$$

Indeed $Q(J_\Pi V,W)=iQ(V,W)$, whose real part gives the boxed sign. At $\Pi=\operatorname{diag}(1,0)$,

$$J_\Pi\sigma_x=-\sigma_y,\qquad Q(\sigma_x,\sigma_y)=i,
\qquad \Omega(\sigma_x,\sigma_y)=-2,$$
$$\Omega(\sigma_x,J_\Pi\sigma_x)=2.$$

Thus $J_\Pi V$, not literal entrywise $iV$, is the positive-orientation right angle. For nonzero self-adjoint $V$, $iV$ is anti-Hermitian and is not a real tangent. The complex scalar $\lambda=a+ib$ on the abstract real tangent is represented by $aI+bJ_\Pi$, not by multiplying the matrix $V$ entrywise by $\lambda$.

## 2. Theorem R: the exact residual deficit and every equality case

Fix real $V,W$ and write $X=J_\Pi V$. Set

$$r=g(V,V),\qquad y=g(V,W),\qquad x=g(X,W)=\Omega(V,W)/2.$$

Then $g(V,X)=0$ and $g(X,X)=r$. Define the **unscaled residual**

$$\widetilde Z=rW-yV-xX.$$

Direct bilinearity gives $g(V,\widetilde Z)=g(X,\widetilde Z)=0$, and hence

$$\boxed{
\lVert\widetilde Z\rVert_g^2
=r\left(r\,g(W,W)-y^2-x^2\right).
}\tag{R}$$

No division and no nonzero assumption are used in (R). If $r>0$, set

$$a=y/r,\qquad b=x/r,\qquad Z=W-aV-bX=\widetilde Z/r.$$

Equation (R) is equivalently the normalized identity

$$\boxed{
D-\frac{\Omega^2}{4}=r\lVert Z\rVert_g^2,\qquad
D=g(V,V)g(W,W)-g(V,W)^2.
}\tag{R$'$}$$

Consequently

$$\boxed{|\Omega(V,W)|\leq 2\sqrt D}.$$

The exact residual, rather than only a nonnegative Gram determinant, measures the squared slack $D-\Omega^2/4$.

### 2.1 Equality classification

If $V\ne0$, real-tangent rigidity gives $r>0$. By (R$'$),

$$\text{saturation}\iff Z=0
\iff W=aV+bJ_\Pi V,$$

with the explicit coefficients

$$a=\frac{g(V,W)}{g(V,V)},\qquad
b=\frac{g(J_\Pi V,W)}{g(V,V)}=\frac{\Omega(V,W)}{2g(V,V)}.$$

On this family,

$$Q(V,W)=r(a-ib),\qquad g(V,W)=ar,$$
$$g(W,W)=(a^2+b^2)r,\qquad \Omega(V,W)=2br,
\qquad D=b^2r^2.$$

This gives all cases without hiding an orientation or a factor:

* $V=0$: $\Omega=0$, $D=0$, and equality holds for every real $W$. The formula $W=aV+bJ_\Pi V$ would force $W=0$, so it is **not** necessary in this case. The unscaled residual and (R) still vanish identically.
* $V\ne0,W=0$: equality with $a=b=0$.
* Nonzero real collinearity: $b=0$, $W=aV$ with $a\ne0$, giving trivial $0=0$ saturation.
* Nonzero-curvature saturation: $V\ne0$ and $b\ne0$; then $\operatorname{sgn}\Omega=\operatorname{sgn}b$.
* Same-length orthogonal positive-orientation partner: $a=0,b=1$, i.e. $W=J_\Pi V$. Negative orientation is $a=0,b=-1$.

The residual argument also makes clear why literal complex scalar dependence of full Hermitian matrices is too strong. Equality concerns the blocks $S_V,S_W$, for which $S_W=(a-ib)S_V$; the real matrix representative of that complex line is $aV+bJ_\Pi V$.

## 3. Full complexification: quotient geometry and a raw-commutator counterexample

The frame map $A\mapsto S_A$ has kernel

$$N=\{A\in T_\Pi^{\mathbb C}:S_A=0\}=\{A=\Pi AR\}.$$

Therefore $Q$ is a positive Hermitian inner product on $T_\Pi^{\mathbb C}/N$, but only semidefinite before quotienting. If one deliberately defines the HS extensions

$$g_{\rm HS}=\operatorname{Re}Q,\qquad \Omega_{\rm HS}=-2\operatorname{Im}Q,$$

then the same Hermitian Gram determinant gives the inequality on the full complexification. Equality means complex dependence of the $S$-blocks, not necessarily of the full matrices. If $S_A\ne0$, it says $S_B=\lambda S_A$, equivalently $B-\lambda A\in N$; arbitrary $U$-block information can be invisible. The null example $A=E_{12}$ at $\Pi=\operatorname{diag}(1,0)$ has $Q(A,A)=0$ despite $A\ne0$.

Crucially, $\Omega_{\rm HS}$ is not the unrestricted raw commutator expression. Take

$$\Pi=\begin{pmatrix}1&0\\0&0\end{pmatrix},\qquad
A=E_{12}=\begin{pmatrix}0&1\\0&0\end{pmatrix},\qquad
B=E_{21}=\begin{pmatrix}0&0\\1&0\end{pmatrix}.$$

Both are complexified off-diagonal tangents, but exact multiplication gives

$$Q(A,B)=0,\qquad -2\operatorname{Im}Q(A,B)=0,$$
$$[A,B]=\operatorname{diag}(1,-1),\qquad
\boxed{i\operatorname{Tr}\Pi[A,B]=i}.$$

The safe alternatives are therefore: (i) stay on real self-adjoint tangents and use the original $\Omega=i\operatorname{Tr}\Pi[V,W]$; or (ii) on the full complexification use $Q$ and $\Omega_{\rm HS}$, quotient the null block, and do not identify $\Omega_{\rm HS}$ with the raw commutator formula. Neither alternative transfers positivity to an oblique Riesz projector.

## 4. Rank and sector calibration

The operative equality condition is complex dependence of $S_V,S_W$, not rank alone.

* If both $\operatorname{Ran}\Pi$ and $\operatorname{Ran}R$ are one-dimensional, the frame-block space is one complex dimension and every pair saturates. This is the exact two-band mechanism.
* $\operatorname{rank}\Pi=1$ alone is insufficient. In dimension three take $\Pi=\operatorname{diag}(1,0,0)$,

$$V=E_{12}+E_{21},\qquad W=E_{13}+E_{31}.$$

Then

$$g(V,V)=g(W,W)=1,\qquad g(V,W)=0,\qquad
\Omega(V,W)=0,\qquad D=1.$$

The bound is $0<2$. The blocks $S_V=E_{21}$ and $S_W=E_{31}$ are not complex dependent. Thus a correct two-band statement must not be inflated to all rank-one selected subspaces.

## 5. Zero-layer distinctions

Let $\Pi=\sum_\alpha P_\alpha$ be a finite decomposition into mutually orthogonal orthogonal projectors, $R=I-\Pi$, and use the induced tangent

$$L_\alpha(A)=P_\alpha AR+RAP_\alpha,
\qquad Q_\alpha(L_\alpha(A),L_\alpha(A))
=\operatorname{Tr}(P_\alpha A^\dagger A).$$

For a complexified tangent at $\Pi$, $AP_\alpha=RAP_\alpha$, hence

$$Q_\alpha(L_\alpha(A),L_\alpha(A))=\lVert RAP_\alpha\rVert_{\rm HS}^2.$$

If this vanishes, $RAP_\alpha=0$. For **real** $A=A^\dagger$, also $P_\alpha A=0$, so $L_\alpha(A)=0$; other layers can still carry a nonzero total tangent. On the **full complexification**, $P_\alpha AR$ need not vanish, so a nonzero induced layer can be null for its own $Q_\alpha$.

Exact witnesses in $\mathbb C^3$ use $\Pi=\operatorname{diag}(1,1,0)$ and $P_1=\operatorname{diag}(1,0,0)$:

1. Real total tangent $V=E_{23}+E_{32}$: $Q_1(L_1(V),L_1(V))=0$, $L_1(V)=0$, but $V\ne0$.
2. Complexified tangent $A=E_{13}+E_{32}$: $L_1(A)=E_{13}\ne0$, $Q_1(L_1(A),L_1(A))=0$, while $Q_\Pi(A,A)=1$.

The second example is a null-block phenomenon, not a failure of the real induced-layer decomposition or a spectral wall. These pointwise statements say nothing by themselves about gap closing or a Chern jump.

## 6. Where $F_Q=4g/k$ actually comes from

This normalization is separate from the sharp inequality. Suppose $\rho=\Pi/k$ has $k$ selected eigenvalues $1/k$ and zero complement populations, and moves unitarily with projector tangent $V=\dot\Pi$. Then $\dot\rho=V/k$. Use the standard SLD formula

$$F_Q=2\sum_{m,n:p_m+p_n>0}\frac{|\dot\rho_{mn}|^2}{p_m+p_n}.$$

Within either population sector $\dot\rho$ vanishes. Each selected–complement ordered pair contributes $2|V_{mn}|^2/k$; the two ordered pairs give $4|V_{mn}|^2/k$. Since $g(V,V)=\operatorname{Tr}(\Pi V^2)$ sums one orientation of these off-diagonal matrix elements,

$$\boxed{F_Q=\frac{4}{k}g(V,V)}$$

under precisely those population, unitary-motion, and SLD conventions. Rank $k>0$ is explicit. A differently normalized metric or initial state requires a new computation. No Fisher-to-irreversible-entropy implication is asserted.

## 7. Formal and exact computational evidence

### Formally proved here

`Residual.lean` imports only `Mathlib.Analysis.InnerProductSpace.Basic`. In an arbitrary real inner-product space it proves:

1. `IQGT.inner_residual_residual`: equation (R), without a nonzero hypothesis;
2. `IQGT.curvature_sq_le_gram`: the squared bound for $v\ne0$;
3. `IQGT.curvature_sq_eq_gram_iff`: equality iff the unscaled residual vanishes for $v\ne0$;
4. `IQGT.curvature_sq_le_gram_all`: the same bound including $v=0$;
5. `IQGT.curvature_sq_eq_gram_iff_all`: the residual equality criterion including $v=0$.

All five `#print axioms` reports contain only `propext`, `Classical.choice`, and `Quot.sound`. This is not a formal proof of the projector trace bridge listed as open above.

### Exact checks, not Lean substitutes

`core_residual_checks.py` uses exact SymPy arithmetic. It checks the symbolic qubit residual identity and saturation family, 16 seeded integer-matrix pairs in shapes $(n,k)=(3,1),(4,2)$, orientation signs, the rank-scope counterexample, the complexification counterexample, both zero-layer witnesses, and a negative control showing that dropping the equal-norm hypothesis breaks (R). Its output ends `ALL CORE RESIDUAL CHECKS PASSED`; see `core_residual_checks.json` and the receipt ledger for actual statuses.

## 8. Decisive next tests

1. **Matrix bridge in Lean:** instantiate `inner_residual_residual` with the real Frobenius inner product, define $J_\Pi$, and prove its orthogonality/equal-norm hypotheses plus $\Omega=2g(J_\Pi V,W)$ without changing the present conventions. The signed $\sigma_x,J_\Pi\sigma_x$ pair must be a regression test.
2. **Representation regression:** add the nonzero division step $Z=0\iff W=(y/r)V+(x/r)X$, and keep an explicit $V=0,W\ne0$ countertest so the representation is not generalized accidentally.
3. **Independent cold audit:** hash and elaborate the copied final source in a fresh directory with the pinned Lean 4.35.0/mathlib environment, reject any axiom beyond the three permitted ones, and compare the exact signed witnesses rather than accepting declaration counts.
4. **Cross-lane compatibility:** any layer theorem citing Section 5 must test both the real zero-layer example and the complexified null-layer example; any normalization claim citing Section 6 must recompute its population and SLD conventions before reuse.
