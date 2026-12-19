# Induced layers, internal flag motion, and wall tests

**Lane D2, 2026-12-18. Status vocabulary:** `PROVED-new` means a new result in this synthesis, proved here, **not** a claim of global publication priority. `REUSED-known` means retained from the supplied corrected proposition or the cited primary literature. `COUNTEREXAMPLE` is an exact falsifying example. `CONDITIONAL` and `OPEN` have their ordinary meanings. The proofs below are ordinary algebraic/differential-geometric proofs; no Lean artifact is claimed.

**Read-only anchor checked:** `research/layered-intrinsic-qgt/PROPOSITION.md`, SHA-256 `b02e1b94f9479ec0f457c703d842e9a4bb184727882755998a5e2e61fe99abe0`. Also checked: the legacy trajectory memo and the current `research/palomar-einstein/REPORT.md`; this lane uses no superseded “Einstein pending” status.

## 0. Outcome

The corrected induced-layer theorem was already in the anchor. What was still missing was an exact account of **actual derivatives of independently moving layers**. This report supplies it:

1. An actual layer tangent splits into an external induced part and an internal flag part. The two parts are orthogonal in that layer's QGT. Summing the internal QGTs gives a **real** form: internal flag motion has a metric cost, while its signed Berry-curvature contributions cancel in total.
2. This gives a defect formula relating the total QGT, the sum of actual own-layer QGTs, and the induced-row QGTs. It also shows why an own-layer metric sum need not order against the total metric bound, although the induced-layer sum remains the smallest of the three scalar bounds considered here.
3. A new explicit smooth degree-one radial sphere map becomes non-immersive on an entire interior circle. Its pullback metric has a zero radial row and zero determinant there, the gap stays fixed, and its Chern integral stays nonzero. This is stronger than a pole-only coordinate artifact.
4. The standard two-chamber monopole translation is retained as the contrasting genuine continuation wall: layer charges exchange at gap closings, their direct sum stays trivial, and no QGT value is assigned at the singular point.

| Item | Status |
|---|---|
| Induced tangents $L_\alpha(A)=P_\alpha AR+RAP_\alpha$ and $Q_\Pi=\sum Q_{P_\alpha}(L_\alpha A,L_\alpha B)$ | REUSED-known |
| External/internal jet splitting and exact QGT defect, Theorem M | **PROVED-new** |
| Reality of summed internal QGT, hence internal metric cost and total internal curvature cancellation | **PROVED-new** |
| Non-ordering of own-layer and total scalar bounds | **COUNTEREXAMPLE** |
| Smooth degree-one non-immersion on an interior circle with unchanged nonzero Chern integral | **PROVED-new construction / COUNTEREXAMPLE** |
| Closed-surface Chern homotopy constancy and direct-sum additivity | REUSED-known |
| Translated monopole two-chamber jumps | REUSED-known |
| Any universal force, entropy law, or jump from Gram rank loss | **COUNTEREXAMPLE / not claimed** |

## 1. Fixed conventions and the reused induced-layer statement

All projectors below are finite-dimensional orthogonal projectors, though the fixed-point formulas extend with the usual Hilbert–Schmidt domain hypotheses. Let
$$\Pi=\sum_{\alpha=1}^mP_\alpha,\qquad P_\alpha P_\beta=\delta_{\alpha\beta}P_\alpha,
\qquad R=I-\Pi.$$
Use $Q_P(A,B)=\operatorname{Tr}(PA^\dagger B)$ on complexified off-diagonal tangents. On real Hermitian tangents,
$$Q_P=g_P-\frac i2\Omega_P,\qquad
 g_P(V,W)=\frac12\operatorname{Tr}(VW),\qquad
 \Omega_P(V,W)=i\operatorname{Tr}(P[V,W])=-2\operatorname{Im}Q_P(V,W).$$
This sign convention is used in every signed formula below.

For a total complexified tangent $A$ at $\Pi$, the induced tangent is
$$E_\alpha:=L_\alpha(A)=P_\alpha AR+RAP_\alpha.$$
It is a genuine tangent at $P_\alpha$, not a compressed block, and
$$Q_{P_\alpha}(L_\alpha A,L_\alpha B)=\operatorname{Tr}(P_\alpha A^\dagger B),
\qquad Q_\Pi(A,B)=\sum_\alpha Q_{P_\alpha}(L_\alpha A,L_\alpha B). \tag{I}$$
No gap or parameter smoothness is needed for (I). The proof is the frame-block Parseval identity: with $S_A=RA\Pi$, the $\alpha$ term is $\langle S_AP_\alpha,S_BP_\alpha\rangle_{\rm HS}$. In particular $P_\alpha AP_\alpha=0$, so replacing $L_\alpha(A)$ by $P_\alpha AP_\alpha$ would collapse the sum to zero.

For real induced layer terms write $q_\alpha=z_\alpha-i\omega_\alpha/2$, $C_\alpha=\bigl(\begin{smallmatrix}x_\alpha&z_\alpha\\z_\alpha&y_\alpha\end{smallmatrix}\bigr)$, $D_\alpha=\det C_\alpha$, and $D=\det\sum_\alpha C_\alpha$. The anchor's proved chain is
$$|\Omega|\le\sum_\alpha|\omega_\alpha|
 \le B_{\rm ind}:=2\sum_\alpha\sqrt{D_\alpha}
 \le B_\Pi:=2\sqrt D. \tag{SL}$$
The exact deficit is $B_\Pi-|\Omega|=S+T+M$, with per-layer Gram, signed-cancellation, and Minkowski terms. This report does not reinterpret per-layer slack as total slack.

## 2. The moving-layer defect theorem

Suppose the layers vary smoothly in real parameters $(x,y)$. Put
$$V_\alpha=\partial_xP_\alpha,\quad W_\alpha=\partial_yP_\alpha,
\qquad V=\partial_x\Pi=\sum_\alpha V_\alpha,\quad W=\partial_y\Pi=\sum_\alpha W_\alpha.$$
Define the **external** and **internal** jets
$$E_\alpha=L_\alpha(V),\qquad F_\alpha=L_\alpha(W),\qquad
I_\alpha=V_\alpha-E_\alpha,\qquad J_\alpha=W_\alpha-F_\alpha. \tag{J}$$

### Lemma 1: the split is genuine and sums correctly

For every $\alpha$,
$$V_\alpha=E_\alpha+I_\alpha,\qquad
\sum_\alpha E_\alpha=V,\qquad \sum_\alpha I_\alpha=0,$$
and similarly for $W$. Here $E_\alpha$ is the part of $V_\alpha$ between $\operatorname{Ran}P_\alpha$ and $\operatorname{Ran}R$, whereas $I_\alpha$ is supported between $\operatorname{Ran}P_\alpha$ and $\operatorname{Ran}(\Pi-P_\alpha)$. Both are real tangents at $P_\alpha$.

**Proof.** Differentiating $P_\alpha P_\beta=0$ for $\alpha\ne\beta$ and multiplying on the left by $P_\alpha$ and right by $R$ gives $P_\alpha V_\beta R=0$; taking adjoints gives $RV_\beta P_\alpha=0$. Summing over $\beta$ proves $P_\alpha VR=P_\alpha V_\alpha R$ and $RVP_\alpha=RV_\alpha P_\alpha$, hence $\sum E_\alpha=V$. Derivative idempotence eliminates all other blocks. The internal sum is $\sum V_\alpha-\sum E_\alpha=V-V=0$. $\blacksquare$

### Theorem M: exact QGT defect

With notation (J),
$$Q_{P_\alpha}(V_\alpha,W_\alpha)
 =Q_{P_\alpha}(E_\alpha,F_\alpha)+Q_{P_\alpha}(I_\alpha,J_\alpha), \tag{M1}$$
because external/internal cross traces vanish. Consequently, if
$$\mathcal I(V,W):=\sum_\alpha Q_{P_\alpha}(I_\alpha,J_\alpha),$$
then
$$\boxed{\;Q_\Pi(V,W)=\sum_\alpha Q_{P_\alpha}(V_\alpha,W_\alpha)-\mathcal I(V,W).\;} \tag{M2}$$
Most importantly,
$$\boxed{\;\operatorname{Im}\mathcal I(V,W)=0.\;} \tag{M3}$$
Therefore
$$g_\Pi(V,W)=\sum_\alpha g_{P_\alpha}(V_\alpha,W_\alpha)-\mathcal I(V,W),
\qquad \Omega_\Pi(V,W)=\sum_\alpha\Omega_{P_\alpha}(V_\alpha,W_\alpha), \tag{M4}$$
and $\mathcal I(V,V)=\sum_\alpha g_{P_\alpha}(I_\alpha,I_\alpha)\ge0$.

**Proof of reality.** For $\alpha\ne\beta$ define rectangular blocks
$$A_{\alpha\beta}=P_\alpha I_\beta P_\beta,\qquad
B_{\alpha\beta}=P_\alpha J_\beta P_\beta.$$
From $\sum_\gamma I_\gamma=0$, compression by $P_\alpha(\cdot)P_\beta$ gives
$$A_{\alpha\beta}+A_{\beta\alpha}^\dagger=0,$$
and similarly for $B$. Direct expansion gives
$$Q_{P_\alpha}(I_\alpha,J_\alpha)
 =\sum_{\beta\ne\alpha}\operatorname{Tr}(A_{\beta\alpha}^\dagger B_{\beta\alpha}).$$
Pair the ordered indices $(\alpha,\beta)$ and $(\beta,\alpha)$, and set $A=A_{\alpha\beta}$, $B=B_{\alpha\beta}$. Their sum is
$$\operatorname{Tr}(AB^\dagger)+\operatorname{Tr}(A^\dagger B)
 =2\operatorname{Re}\operatorname{Tr}(A^\dagger B).$$
Thus
$$\boxed{\;\mathcal I(V,W)=\sum_{\alpha<\beta}
 2\operatorname{Re}\operatorname{Tr}(A_{\alpha\beta}^\dagger B_{\alpha\beta}).\;} \tag{M5}$$
This is real; for $W=V$ it is a sum of squared HS norms. Equation (M4) follows from $Q=g-i\Omega/2$. $\blacksquare$

**Interpretation.** (M1) is not the induced-row identity (I), and $L_\alpha(V)$ need not equal $dP_\alpha$. The total projector externalizes the internal jets. Internal terms can be nonzero in every individual layer both in metric and curvature; only their **sum of signed curvatures** cancels. There is no assertion that each internal curvature vanishes.

For two layers, $I_2=-I_1$ and $J_2=-J_1$. On the $x$-diagonal, the metric equation is the familiar
$$g_\Pi(V,V)=g_1(V_1,V_1)+g_2(V_2,V_2)+\operatorname{Tr}(V_1V_2),
\qquad \operatorname{Tr}(V_1V_2)=-\mathcal I(V,V).$$
For several layers, $\mathcal I$ is exactly minus the sum of cross terms. Mera–Mitscherling v2 Eq. (11) gives the two-layer metric equation, Eq. (12) gives its transition-element expression, and the prose between them states Abelian Berry-curvature additivity. Their Eq. (5) uses $F^{\rm MM}=\operatorname{Tr}(P\,dP\wedge dP)$, whose components obey $\Omega^{\rm IQGT}=iF^{\rm MM}$; multiplication by $i$ preserves additivity, but the two signed conventions must not be mixed. The block-level reality formula (M5) is the additional explicit derivation here, not a replacement citation for that literature.

## 3. Consequence for total and partial slack

For the two parameter directions, let $C^{\rm ext}_\alpha,C^{\rm int}_\alpha,C^{\rm own}_\alpha$ be the real $2\times2$ metric Gram matrices of $(E_\alpha,F_\alpha)$, $(I_\alpha,J_\alpha)$, and $(V_\alpha,W_\alpha)$ under $Q_{P_\alpha}$, and put $C^{\rm int}_{\rm tot}=\sum_\alpha C^{\rm int}_\alpha$. The theorem says
$$C^{\rm own}_\alpha=C^{\rm ext}_\alpha+C^{\rm int}_\alpha,
\qquad C_\Pi=\sum_\alpha C^{\rm ext}_\alpha
 =\sum_\alpha C^{\rm own}_\alpha-C^{\rm int}_{\rm tot}. \tag{G}$$
All three matrices in the first equation are PSD. Adding a PSD matrix increases the determinant of a real PSD $2\times2$ matrix, so
$$\sqrt{\det C^{\rm ext}_\alpha}\le\sqrt{\det C^{\rm own}_\alpha}.$$
Define
$$B_{\rm own}:=2\sum_\alpha\sqrt{\det C^{\rm own}_\alpha}.$$
Because own-layer Berry curvatures sum to $\Omega_\Pi$, both $|\Omega_\Pi|\le B_{\rm own}$ and $|\Omega_\Pi|\le B_\Pi$ hold. Together with (SL),
$$\boxed{\;B_{\rm ind}\le B_\Pi,\qquad B_{\rm ind}\le B_{\rm own}.\;} \tag{B}$$
**There is no universal ordering of $B_{\rm own}$ and $B_\Pi$.** The next two exact examples prove both strict directions. Thus substituting actual own-layer metric Gram matrices for induced-row matrices is not a refinement of (SL), even though final curvature additivity looks simpler.

At saturation, all zero cases must be retained: a zero internal part is a genuinely zero tangent, not a hidden layer metric; a zero external part does not imply $V_\alpha=0$. Total rigidity belongs to $\sum_\alpha C^{\rm ext}_\alpha$, while own-layer rigidity belongs separately to each $C^{\rm own}_\alpha$.

## 4. Exact negative controls for the two orderings

### 4.1 Pure internal motion: $0=B_\Pi<B_{\rm own}=1$

In $\mathbb C^2$, identify $\Pi=I$ and set
$$P_1(\theta,\phi)=\frac12\bigl(I+\mathbf n(\theta,\phi)\cdot\boldsymbol\tau\bigr),
\qquad P_2=\Pi-P_1,$$
with the usual unit sphere $\mathbf n$. At $\theta=\pi/2,\phi=0$,
$$P_{1,2}=\frac12(I\pm\tau_x),\qquad
V_1=-V_2=-\frac12\tau_z,\qquad W_1=-W_2=\frac12\tau_y,$$
so $V=W=0$. The external jets vanish. Exact Pauli multiplication gives, for each layer,
$$g_{VV}=g_{WW}=\frac14,\quad g_{VW}=0,\qquad
\Omega_1=-\frac12,\quad\Omega_2=+\frac12.$$
Hence $Q_{P_1}(V_1,W_1)=i/4$, $Q_{P_2}(V_2,W_2)=-i/4$, their sum has zero real and imaginary internal total, and
$$B_\Pi=0,\qquad B_{\rm own}=1,\qquad \Omega_\Pi=0.$$
This is the two-direction version of “the total QGT is blind to an internal rotation”; it also shows the individual internal curvatures need not vanish.

### 4.2 No internal motion: $0=B_{\rm own}<B_\Pi=4$

In $\mathbb C^4$, take two smooth orthogonal layer paths
$$\psi_1(x,y)=\cos(x+y)e_1+\sin(x+y)e_3,\qquad
\psi_2(x,y)=\cos(x-y)e_2+\sin(x-y)e_4,$$
with $P_\alpha=|\psi_\alpha\rangle\langle\psi_\alpha|$ and $\Pi=P_1+P_2$. At $x=y=0$, in matrix units,
$$V_1=W_1=E_{13}+E_{31},\qquad V_2=-W_2=E_{24}+E_{42}.$$
There is no motion into the other selected layer, so all internal jets vanish and the actual and external layer QGTs agree. Directly,
$$Q_{P_1}(V_1,W_1)=1,\qquad Q_{P_2}(V_2,W_2)=-1,$$
while $V=V_1+V_2$ and $W=W_1+W_2$ satisfy
$$g_\Pi(V,V)=g_\Pi(W,W)=2,\qquad g_\Pi(V,W)=0,\qquad \Omega_\Pi=0.$$
Therefore each own-layer metric determinant is zero, but the total determinant is four:
$$B_{\rm ind}=B_{\rm own}=0<B_\Pi=4.$$
This is also a counterexample to “zero determinant at each valid layer implies zero total determinant.” It uses actual layer paths, not merely abstract off-diagonal tangents.

## 5. A non-immersive chamber with a nonzero conserved Chern integral

The following example separates an interior Gram wall from a continuation wall without invoking a coordinate singularity at the poles.

Identify the source and target spheres with $\mathbb C\cup\{\infty\}$ using
$$\mathbf n(w)=\frac1{1+|w|^2}(2\operatorname{Re}w,2\operatorname{Im}w,1-|w|^2).$$
Define
$$f(r)=r^5-\frac{10}{3}r^3+5r,\qquad f'(r)=5(r^2-1)^2\ge0,$$
and $\gamma(w)=f(|w|)w/|w|$, $\gamma(0)=0$, $\gamma(\infty)=\infty$.

### Lemma 2: smoothness and degree

This map is smooth on the whole sphere. Indeed,
$$\gamma(z)=z\bigl(5-\frac{10}{3}|z|^2+|z|^4\bigr).$$
In the chart $\zeta=1/z$ at source infinity and $\eta=1/\gamma(z)$ at target infinity,
$$\eta=\frac{\zeta|\zeta|^4}{1-\frac{10}{3}|\zeta|^2+5|\zeta|^4},$$
which is smooth at $\zeta=0$. Since $f(0)=0$, $f(r)\to\infty$, and $f'$ vanishes only at the isolated point $r=1$, $f$ is strictly increasing and $\gamma$ is a homeomorphism. It is orientation-preserving near $z=0$, where $\gamma(z)=5z+O(|z|^2z)$, so $\deg\gamma=1$. The homotopy $f_t=(1-t)r+tf(r)$ joins it to the identity through degree-one maps.

At $r=1$, $f(1)=8/3$ and $f'(1)=0$: the differential has rank one on an entire interior source circle. Infinity is another non-immersive point in this particular presentation; neither is needed for the conclusion.

### Exact QGT and global charge

Let $H=\mathbf n(\gamma)\cdot\boldsymbol\sigma$, $P_s=\frac12(I+s\mathbf n(\gamma)\cdot\boldsymbol\sigma)$. The eigenvalue gap is $2$ everywhere. In coordinates $(r,\phi)$, $w=f(r)e^{i\phi}$, direct differentiation gives
$$g_{rr}=\frac{f'^2}{(1+f^2)^2},\qquad
 g_{r\phi}=0,\qquad
 g_{\phi\phi}=\frac{f^2}{(1+f^2)^2},$$
$$\det g=\frac{f^2f'^2}{(1+f^2)^4},\qquad
\Omega^s_{r\phi}=-\frac{2sff'}{(1+f^2)^2}. \tag{R}$$
In particular $|\Omega^s_{r\phi}|=2\sqrt{\det g}$ at every point, including the trivially saturated non-immersion locus. At $r=1,\phi=0$,
$$g=\operatorname{diag}\left(0,\frac{576}{5329}\right),\qquad \Omega^s_{r\phi}=0,$$
yet the bundle, its gap, and its rank are perfectly smooth. Moreover
$$\frac1{2\pi}\int\Omega^s
=-s\int_0^\infty\frac{2ff'}{(1+f^2)^2}\,dr
=s\left[\frac1{1+f^2}\right]_0^\infty=-s. \tag{C}$$
Thus $C_s[\gamma]=-s=C_s[\mathrm{id}]$ even though $\det g=0$ on an interior circle and one tangent row is zero there.

**COUNTEREXAMPLE consequences.** Pointwise Gram rank loss, Gram saturation, or even a zero pulled-back curvature density on a locus does not imply a spectral wall, a vanished global Chern charge, or a bundle discontinuity. “Gram-empty” local coordinates can coexist with nonzero global bundle information. Conversely, this proves nothing about a genuinely singular continuation where no smooth bundle exists.

### 5.1 Complementary control: trivial topology does not mean constant embedding

Use the same $P_s$ but replace $\gamma$ by
$$\gamma_0(z)=\frac{z}{1+|z|^2},\qquad f_0(r)=\frac{r}{1+r^2}.$$
At source infinity, in $\zeta=1/z$, this becomes $\gamma_0=\bar\zeta/(1+|\zeta|^2)$, so $\gamma_0$ is smooth. Its image has $|w|\le1/2$, hence omits an open target hemisphere and has degree zero; consequently $C_s[\gamma_0]=0$. Nevertheless at $r=1/2$,
$$f_0=\frac25,\qquad f_0'=\frac{12}{25},\qquad
(g_{rr},g_{r\phi},g_{\phi\phi})=
\left(\frac{144}{841},0,\frac{100}{841}\right),$$
so the metric is nondegenerate and the embedded projector is nonconstant. Formula (R) still gives the corresponding nonzero local curvature density there. This separates three notions: trivial $c_1$, nonconstant embedding, and nondegenerate metric. At $r=1$, $f_0'=0$ also supplies another zero-determinant circle, now with zero global charge.

## 6. The contrasting true two-chamber wall

For comparison, retain the exact translated-monopole example on the **fixed outward unit sphere** $\Sigma=\{q\in\mathbb R^3:|q|=1\}$:
$$H_\mu(q)=(q-\mu e_z)\cdot\boldsymbol\sigma,
\qquad P_s(\mu,q)=\frac12\left(I+s\frac{q-\mu e_z}{|q-\mu e_z|}\cdot\boldsymbol\sigma\right).$$
Away from $\mu=\pm1$, $P_s$ is smooth and
$$C_s(\mu)=\begin{cases}0,&|\mu|>1,\\-s,&|\mu|<1.\end{cases}$$
For $|\mu|>1$, the normalized map omits an open hemisphere and has degree zero. For $|\mu|<1$, a regular-value calculation gives degree one. At $\mu=1$ the gap closes at $q=e_z$; at $\mu=-1$ it closes at $q=-e_z$. As $\mu$ increases, the jumps are $-s$ at $-1$ and $+s$ at $+1$. **No wall QGT is assigned at the singular point.**

Taking $P_++P_-=I$ gives a direct-sum/internal-wall conclusion:
$$(C_+,C_-):\ (0,0)\longrightarrow(-1,+1)\longrightarrow(0,0),$$
while $c_1(\operatorname{Ran}I)=0$ throughout. Only the individual layers leave their smooth continuation classes at their gap walls. Their sum never does.

### Conservation statement and its precise scope

If $E_t\to\Sigma$ is a smooth finite-rank projector homotopy over a closed oriented surface $\Sigma$, then $c_1(E_0)=c_1(E_1)$. A uniform spectral gap is a sufficient route to such smooth spectral continuation, not a necessary one. For smooth orthogonal layers,
$$c_1(\oplus_\alpha E_\alpha)=\sum_\alpha c_1(E_\alpha)$$
as long as **each layer remains in its own smooth class**. When a layer is singular, its chamber Chern integers can still be compared on either side, but the wall itself is outside that class. There is no universal force on transport and no theorem that every gap closing produces a nonzero jump: the diagonal family $H(t)=t\sigma_z$ has constant chamber projectors and zero QGT away from its gap closing.

## 7. Boundaries not crossed

- This report does not carry positivity to oblique/non-normal Riesz idempotents. Those require the separately specified orthogonal-range or changed-inner-product geometry.
- It does not infer dissipation, irreversible entropy, chemical dynamics, or a time law from a layer metric. V3's withdrawal and the explicit V4–V7 bath hypotheses remain untouched.
- The metric is scalar/traced. Layer splitting does not restore non-Abelian traceless frame information.
- It does not identify $g_\Pi$ with a spacetime metric, $\Omega_\Pi$ with Einstein curvature, or Chern homotopy constancy with Bianchi conservation. The only useful historical analogy is methodological: declare the intrinsic carrier and continuation class before choosing coordinates.
- No unrestricted “all walls carry jumps” statement survives. The radial example, the fixed-$\Pi$ internal motion, and the diagonal gap closing test separate failure modes.

## 8. Source and reproducibility record

Primary text read for the moving-layer comparison: Bruno Mera and Johannes Mitscherling, *Nontrivial quantum geometry of degenerate flat bands*, [arXiv:2205.07900v2](https://arxiv.org/html/2205.07900v2), full HTML fetched 2026-12-18. The fetched body (including the tool's `body:` envelope) has SHA-256 `d8328ab0b7f70ba14ac2dc98df194c236807848bd5f3e3b63a6f2ba3e702e5f5`. Exact scope: Eq. (10) is $P_n=P_1+P_2$; Eq. (11) is $g_n=g_1+g_2+\operatorname{Tr}(dP_1dP_2)$; Eq. (12) is the negative transition-element expression for the cross term; the prose immediately after Eq. (11), before Eq. (12), states Abelian curvature additivity. It is not attributed to Eq. (12) as an equation.

Run from `research/iqgt-ladder/layers/`:
```bash
PYTHONDONTWRITEBYTECODE=1 python3 check_layers.py
```
The script performs exact SymPy matrix/calculus checks of every displayed numerical example and seeded independent jet tests using random anti-Hermitian generators. It also computes the radial model's metric and signed curvature directly from $2\times2$ projector matrices and compares them with (R); the largest error is $2.78\times10^{-17}$. Numerical tests are falsification support only; the identities are proved above. Output is in `check-output.txt`. No Lean elaboration was performed and no machine-formal proof is claimed; only `lean --version` was queried for environment provenance (Lean 4.35.0).

## 9. Open questions and decisive next tests

1. **OPEN — infinite-rank moving layers:** determine the strong/norm topology and HS summability under which Theorem M extends to infinitely many varying layers. Decisive test: prove tails of both $\sum E_\alpha$ and $\sum I_\alpha$ converge before applying trace cyclicity; a fixed-point HS theorem alone is insufficient.
2. **OPEN — non-Abelian/internal connection:** lift (J) to Stiefel frames and identify the internal term as a connection on flag space. Decisive test: reproduce (M5) from frame blocks and check a rank-two example with zero total trace curvature but nonzero traceless curvature.
3. **OPEN — application-specific Gram-empty data:** test whether the measured locus is a pullback non-immersion like $\gamma$, an actual smooth bundle homotopy with a missing tangent, or loss of spectral continuation. Decisive test: independently record gap/rank continuity, full tangent rank, and a closed-surface degree/Chern certificate; determinant signs or absolute values alone cannot decide this. The continuum sphere examples here do not discharge the separate request for an explicitly gapped nonzero-Chern **lattice** model with a located $\det g=0$ point.
4. **CONDITIONAL — layer charge exchange:** if independent smooth chamber continuations and signed degree certificates are supplied, compare $\sum_\alpha C_\alpha$ with the total $C$ on each side. The predicted test is equality in every regular chamber and exchange only at the individual layer walls; no jump magnitude is predicted without the local mapping degree.
