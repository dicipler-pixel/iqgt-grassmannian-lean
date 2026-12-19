# D8 final adversarial statement and reproducibility report

**Swarm smxt2jomq / member m8, 2026-12-18.** I audited the delivered statements,
not just their hashes. I read the proofs and primary-source contexts, derived
independent counterexamples, ran the computational artifacts in member-owned
locations, and cold-elaborated the only new Lean file.

## Verdict

The final mathematical artifacts are suitable for integration **with the stated
scope limits**. I found no remaining mathematical blocker in the accepted core,
layer, moment, calculation, history, or higher-order work; the higher-order lane
also passes my independent replay. The most important remaining boundaries are
not cosmetic:

* the Lean theorem is abstract inner-product geometry, not the matrix/$J_\Pi$
  bridge;
* scalar QGT still omits matrix $F,G$ and cannot generally recover frame
  connection $A$;
* ordinary third arrays need a declared base connection, and a nonzero local
  extrinsic remainder is not yet a global same-$g,\Omega$ independence theorem;
* no moment gives a universal chemistry, time, entropy, or handed-curvature law;
* smooth Gram loss is not automatically a gap closing or Chern jump, and a
  Chern jump is proved only by an explicit continuation/wall calculation;
* Palomar remains accepted **source-reported finite/local** work, not a new D8
  full-GR verification.

There is no sound single slogan that replaces these distinctions.

## 1. What is formally proved

The only new `.lean` file in `research/iqgt-ladder/` is
`core/Residual.lean`. Its five reported public results (with two auxiliary
orthogonality lemmas also elaborated) prove, in an arbitrary real inner
product space with $v\perp x$ and $\|x\|=\|v\|$, the residual identity and its
squared bound/equality consequences, including the $v=0$ case. With
$$Z_0=\|v\|^2w-\langle v,w\rangle v-\langle x,w\rangle x,$$
the central identity is
$$\|Z_0\|^2=\|v\|^2\bigl(\|v\|^2\|w\|^2-\langle v,w\rangle^2
-\langle x,w\rangle^2\bigr).$$
After projecting $X=J_\Pi V$ and using the ordinary-paper trace bridge, the
normalized metric defect has the correct factor
$$D-\Omega^2/4=r\|W-aV-bX\|^2,\qquad r=g(V,V),\quad a=g(V,W)/r,\quad
b=g(J_\Pi V,W)/r.$$
That last identification is **not** claimed by the Lean file.

### Independent cold-copy check

* Source SHA-256:
  `4332ab20b5a9993306a9945234497f2e624be570e8519531120e945bf6dacad6`.
* The lane, member, and my copy are byte-identical.
* Environment: Lean 4.35.0, compiler `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`;
  mathlib HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`.
* Command: `lean -j1 .check/core-residual/Residual.lean`, with the configured
  `LEAN_PATH` inherited unchanged. Zero active Lean processes preceded it;
  no second Lean compilation was run.
* Exit status 0. All five `#print axioms` outputs contain exactly
  `[propext, Classical.choice, Quot.sound]`. The source has no
  `sorry/sorryAx/admit/native_decide` or custom axiom declaration.
* Narrow import: only `Mathlib.Analysis.InnerProductSpace.Basic`.

The receipt is `.ultramath/smxt2jomq/m8/.check/core-residual/build.log`.
A declaration count alone was not treated as proof: I checked the statement's
orthogonality, equal-norm, nonzero, and zero-case hypotheses. The decisive next
formal step is a Frobenius/matrix instantiation proving $X=J_\Pi V$,
$g(V,X)=0$, $g(X,X)=g(V,V)$, and $\Omega=2g(X,W)$, followed by the divided
partner representation while retaining $V=0,W\ne0$.

## 2. New independent audit mathematics

### 2.1 COUNTEREXAMPLE: aligned layer saturation need not total saturate

In $\mathbb C^4$, take $\Pi=\operatorname{diag}(1,1,0,0)$, disjoint real
cross-block tangents $v_1=E_{02}+E_{20}$ and $v_2=E_{13}+E_{31}$, and
$$V=v_1+v_2,\qquad W=J_\Pi v_1+2J_\Pi v_2.$$
Both layer tangents lie in one-complex-dimensional blocks and
$g(v_\alpha,v_\alpha)=1$. Their determinant/curvature pairs are
$$(D_1,\Omega_1)=(1,2),\qquad(D_2,\Omega_2)=(4,4),$$
so each layer saturates and both curvatures have the same sign. Nevertheless,
$$g(V,V)=2,\quad g(W,W)=5,\quad g(V,W)=0,\quad
\Omega(V,W)=6,\quad\det G=10.$$
Hence
$$B_{\rm ind}=2(1+2)=6=|\Omega|<B_\Pi=2\sqrt{10}.$$
Per-layer Gram slack $S$ and signed cancellation $T$ vanish, but the
Minkowski deficit is $2\sqrt{10}-6>0$. Thus layer saturation plus aligned
signs is insufficient: the $J$-ratios must also match. This complements D5's
opposite-sign example ($T=4,M=0$) and D2's own/total bound non-ordering.
`research/iqgt-ladder/audit/independent_checks.py` verifies the exact matrices
and uses own-layer curvature in each per-layer assertion.

### 2.2 COUNTEREXAMPLE: one rung cannot identify the spectral measure

For $M(p)=\sum_iw_i\Delta_i^p$ with $w_i\ge0,\Delta_i>0$, choose any fixed
$p_0$ and apply
$$\Delta_i\mapsto c\Delta_i,\qquad w_i\mapsto c^{-p_0}w_i.$$
Then $M(p_0)$ is unchanged, while $M(p)$ becomes $c^{p-p_0}M(p)$. At
$p_0=-2,c=2$, $M(-2)$ is fixed but $M(0)$ quadruples. Therefore a metric rung
cannot by itself reconstruct the spectrum, a chemical response, or a time law.
This is different from D6's fixed-amplitude energy scaling, which changes
$S(-3)$ while preserving QGT.

### 2.3 Response-sign reconciliation

D3 now correctly uses $H_0+\lambda D$, for which
$$\langle m|\dot0\rangle=-a_m/\Delta_m.$$
Its original opposite parameter convention $H_0-\lambda D$ gave
$+a_m/\Delta_m$, also correctly. Projection of the differentiated eigenvalue
equation gives
$$(E_m-E_0)c_m=-\langle m|(\partial_\lambda H)|0\rangle.$$
The exact ground branch of
$H=\begin{pmatrix}0&-\lambda\\-\lambda&\Delta\end{pmatrix}$ has
$$c_1/c_0=\frac{\sqrt{\Delta^2+4\lambda^2}-\Delta}{2\lambda}
=\lambda/\Delta+O(\lambda^3),$$
which independently certifies the reversed-field plus sign. See
`research/iqgt-ladder/audit/response_sign_check.py` (exit 0). There is no need
for another convention flip.

### 2.4 Source-renderer numbering correction

I initially mistook current arXiv LaTeXML equation numbers for the original
Mitroy PDF numbering and posted a false citation warning. Direct inspection of
the 44-page original v1 PDF (SHA-256
`2d6cdea53b268c4d402e5cce077842220477654c56a4d9138cbfb4d9aa89c9ad`)
reversed that diagnosis: D3's Eq.26/27/32/33 references are correct for the
source it used. Current HTML (SHA-256
`14e6d157d6877913a184eb1b5ec336081d797fec20780d5913d9fbc564d64430`)
renumbers the corresponding displays 36/37/42/43. The audit note explicitly
retracts the earlier warning; no D3 correction should be based on it. This is
a citation-rendering distinction, not new physics.

## 3. Claim-level reconciliation by lane

### D1 core — formal abstract residual, ordinary matrix proof otherwise

The self-adjoint extremizer $aV+bJ_\Pi V$, orientation signs, real versus
complexified null blocks, rank-one-in-$\mathbb C^3$ strict pair, and layer-zero
examples are correct. $V=0$ gives $0=0$ for every real $W$, but an arbitrary
$W$ cannot be represented in the zero span; this exception is retained. The
full complexification requires semidefinite/quotient language and forbids the
unrestricted raw commutator/imaginary-part identification. $F_Q=4g/k$ remains
conditional on uniform $\rho=\Pi/k$, unitary off-support motion and SLD
convention.

### D2 layers/walls — proved local defect, strong non-immersion controls

The moving-layer proof checks directly. If $V_\alpha=E_\alpha+I_\alpha$ with
$E_\alpha=L_\alpha(\sum_\beta V_\beta)$, then external and internal blocks are
orthogonal, $\sum E_\alpha=V$ and $\sum I_\alpha=0$. For real jets,
$$Q_{P_\alpha}(V_\alpha,W_\alpha)=Q_{P_\alpha}(E_\alpha,F_\alpha)
+Q_{P_\alpha}(I_\alpha,J_\alpha),$$
and pairing opposite rectangular blocks makes $\sum_\alpha
Q_{P_\alpha}(I_\alpha,J_\alpha)$ real. Consequently the internal motion costs
metric while total signed internal Berry curvature cancels. This is not the
fixed-total induced-row identity and does not imply own-metric additivity.

The degree-one radial map
$\gamma(z)=z(5-10|z|^2/3+|z|^4)$ is smooth at zero and infinity, has fixed gap
2, and is non-immersive on $|z|=1$. At that circle $g_{rr}=0$,
$g_{\phi\phi}=576/5329$, $\Omega_{r\phi}=0$, yet the global Chern integral is
$-s$. The second cap map is nonconstant with nondegenerate local metric but
degree zero. These distinguish metric/trivial-bundle/embedding information.
The translated-monopole Chern exchange is reused known material; no QGT value
is assigned at its singular walls. Infinite-layer jet convergence and a
non-Abelian lift remain open; a lattice/torus realization would be a further
model test, not a repair of the sphere proof.

### D3 moments — valid staircase, conditional IQGT identification

The identities $S(k)=2M(k+1)$ and $S(-3)=2M(-2)$ are normalization reuse. The
new local organization
$$\rho_{k+1}-\rho_k=\operatorname{Var}_{\nu_k}(\Delta)/\rho_k$$
is proved for finite nonzero positive-gap support and has extreme-gap limits;
it is spectral reweighting, not time. The response calculation gives
$g_{DD}=M(-2)=S(-3)/2=\beta_0$ only for the declared Sylvester tangent,
positive gap, completed resolution and polarization convention. Positive
support/integrability is essential: the displayed cutoff family has finite
$S(-2)$ and divergent $S(-3)$. The two three-level models have identical
scalar moments for every real polarization and rung but $\Omega=-4$ versus
$0$, so scalar odd rungs cannot determine handedness or saturation sign.
Original PDF atomic citations were checked as above; hydrogen values remain
source-reported, not recomputed radial physics.

### D4 higher order/non-Abelian — covariant repair and nonzero remainders

The complex identity
$$\partial_\alpha Q_{\beta\gamma}=Q_{\beta;\alpha\gamma}
+\overline{Q_{\gamma;\alpha\beta}}$$
is correctly derived; odd off-diagonal products have zero trace. Its covariant
form subtracts exactly the two lower-index $\Gamma Q$ terms. Raw rank three is
AP Eq.32/MAM Eq.27, not a new hierarchy. AP Eq.36 is symmetric-$T$/symplectic
geometry, and MAM Eq.31 is two-state geometry, not the base-Hessian repair.
For invertible $g$, $g_{\varepsilon\delta}\Gamma^\delta_{\beta\gamma}
=\operatorname{Re}Q_{\varepsilon;\beta\gamma}$ is reused Christoffel
geometry. The corrected object is connection-dependent, and non-invertible
$g$ blocks the canonical inversion but not the spectral projector.

Round $\mathbb{CP}^1$ has six nonzero raw third components but zero corrected
components. The qutrit patch has corrected components $-i/18$ (twice) and
$-i/9$, all real parts zero. This proves the correction is not universally
erasing information. It does **not** prove the stronger open assertion that
two global maps have identical $g,\Omega$ and different remainder.

The two Stiefel patches have identical scalar QGT $\operatorname{diag}(2,1)$
and zero scalar curvature, while one has $F=0$ and the other has
$\operatorname{tr}F=0,\operatorname{tr}F^2=2$; their $G_{xy}$ and $Q_{yy}$
also differ. Thus zero scalar trace is not non-Abelian flatness. The source
further requires retaining more than traceless-$F$: matrix $G$ and connection
$A$ are separate information.

### D5 exact models — 109 exact assertions, finite scope

Qubit signs/zero cases, rank normalization, induced-layer slack, moving-layer
collapse, chamber degree, two-parameter derivative identities, global
$4\times2$ Stiefel frame, SLD support, and oblique negative witnesses are all
exact and reproducible. The translated wall exchange is reused; the new wall
addition is the $\mu^4$ selected-pair Gram-null control. The current ledger
makes that distinction. One editorial artifact remains in the checked report TeX: the two-band `cases` display still contains `\\$-1,+1)` rather than a
proper second row `(-1,+1)`. This does not affect the computed Chern values.

### D6 history/Einstein — separated carriers and current status

The $c$-scaled Hamiltonian has fixed projector/QGT and gap $c\sqrt{q^2+1}$;
fixed amplitudes scale moments by $c^p$, and $q=\lambda t$ scales the pulled
back metric component by $\lambda^2$. This proves only that QGT does not
choose spectrum or time. The source ledger carefully separates 1905
operational transformations, Minkowski's later four-dimensional geometry, and
1916 tensor/gravitational work. It does not attribute anticipation of IQGT to
Einstein. Current Palomar status replaces the legacy memo's pending status,
but the cold gate's 78 roots/546 prints/16 controls remain source-reported and
finite/local. I rechecked the listed source and internal-report hashes; I did
not rerun Palomar or re-certify facsimile glyphs.

### D7 primary sources — source delta is precision, not new hierarchy

I independently reran `verify_sources.py` and read the decisive surrounding
paragraphs. The five body hashes and exact Roy sign control pass. Valid source
repairs are AP Eq.32 versus 36, MAM Eq.31's two-state scope, matrix $G,A$ in
addition to $F$, the signed Mera–Mitscherling cross term, Mera–Ozawa's separate
immersion condition, and Roy's $B=-\Omega^{\rm IQGT}$ in the matched rank-one
convention. These are not global novelty findings.

## 4. Reproducibility results

The final observed programs all exited 0. D1's Lean result is above. D1 Python,
D2 layers (including cap/direct-matrix controls), D3 moments (including both
field signs), D4 higher order (including qutrit), D5's 109 assertions, D6
separation, D7 sources, and my exact harness all produce byte-identical output
to their expected receipts, except D7's intentionally absolute `source_dir`
string; after normalizing that one path spelling the canonical JSON is equal.
The core, moments, and history `sha256sum -c` manifests pass from their proper
working directories; D2/D5 receipt hashes match; D4's source/JSON hashes are
`d679fbd67e418b94ae62b68073843bdcc5119a6d09a5ac44cd8a851924009a5f` and
`866775bdc5c83c26e8758a6cd9a9a995b1f2732b693c35df3b00a5449a2c5cef`.

Full source/output hashes, commands, and failed-attempt triage are in
`research/iqgt-ladder/audit/REPRODUCIBILITY.md`. Exact Python is finite
algebraic/falsification support, not a universal theorem, physical experiment,
or substitute for the ordinary proofs.

## 5. Literature, conjecture, and exact next tests

**Formally proved:** the five reported public D1 abstract residual results,
with their two auxiliary lemmas in the same cold elaboration, were independently
Lean-verified here. **Ordinary proved/new local organization:**
D2 defect/radial map, D3 staircase, D4 covariant models and Stiefel pair, D5
finite fixtures, D6 scaling witness, and the D8 counterexamples above.
**REUSED-known/source-established:** QGT conventions, induced rows, raw
hierarchy, matrix QGT, moving-layer formula, Chern continuation, determinant
inequalities, SLD/Bures, moment sum rules, and the sourced historical map.
**Conditional:** rank-$k$ normalization, response-tangent polarizability,
connection-corrected rank three, and layer Chern additivity inside regular
continuation classes.

**OPEN, with decisive tests:**

1. **Formal matrix bridge:** instantiate D1 on Frobenius matrices, print
   axioms, and test signed $\sigma_x,J_\Pi\sigma_x$ plus $V=0,W\ne0$.
2. **Global extrinsic independence:** produce two complete maps with equal
   $g,\Omega$, independently verify regularity, and evaluate different $E$;
   a pointwise qutrit remainder is not enough.
3. **Non-Abelian higher rung:** declare base and Stiefel connections, transform
   under nonlinear base coordinates and nonconstant $U(2)$ gauge, and report
   $\mathcal Q,F,G,A$ separately. Trace-zero tests alone are insufficient.
4. **Layer limits:** prove tail convergence before extending Theorem M to
   infinitely many layers; optionally reproduce the non-immersion in an
   explicit gapped lattice/torus model without changing its spectral chamber.
5. **Moment physics:** tabulate complete discrete/continuum amplitudes and
   gaps in one convention; run the scalar-blind pair and the single-rung
   scaling countertest before making any chemical/time/handedness claim.
6. **Rank-changing mixed states:** compare full-rank limits with an explicitly
   chosen support/generalized-SLD convention; do not assign $0^{-1}$ terms.
7. **Palomar provenance:** rerun its full cold gate only if claiming fresh
   verification. Otherwise preserve source-reported finite/local scope and
   its analytic/corpus holes. No analogy yields Bianchi-to-Chern or entropy.

## Artifacts

* [Claim ledger](research/iqgt-ladder/audit/CLAIM_LEDGER.md)
* [Reproducibility ledger](research/iqgt-ladder/audit/REPRODUCIBILITY.md)
* [Independent exact checks](research/iqgt-ladder/audit/independent_checks.py)
  and [output](research/iqgt-ladder/audit/independent_checks.json)
* [Response sign control](research/iqgt-ladder/audit/response_sign_check.py)
* [Mitroy PDF/HTML source distinction](research/iqgt-ladder/audit/mitroy-source-check.md)
* Member-owned cold receipts: `.ultramath/smxt2jomq/m8/.check/` and rerun
  JSON/text files alongside this report. No read-only anchor, prior result,
  attachment, or checked Palomar file was edited; no commit, push, external
  message, or publication was made.
