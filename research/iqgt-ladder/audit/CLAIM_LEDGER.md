# D8 claim-level reconciliation (working snapshot)

## Verdict

No mathematical blocker has been found in the checked final arithmetic. The
formal core is genuinely cold-rebuilt, and the exact scripts reproduce. The
main acceptance boundary is semantic: the new artifacts do not close the
matrix Lean bridge, arbitrary-rank non-Abelian lift, general infinite-layer
jets, full GR analysis, physical chemistry/time laws, or rank-changing mixed
geometry. The report must retain those openings rather than replace them by a
single “unified” slogan.

## Strongest defensible local deltas

1. **D1 residual proof (formal, abstract scope).** The unscaled residual
   $Z_0=rW-yV-xX$ satisfies
   $\|Z_0\|^2=r(r\|W\|^2-y^2-x^2)$ under $V\perp X$ and
   $\|V\|=\|X\|$. Five general inner-product declarations elaborate with only
   the permitted axioms. The normalized consequence
   $D-\Omega^2/4=r\|W-aV-bX\|^2$ has the correct factor $r$, not $r^2$.
   **Not formalized:** $X=J_\Pi V$, the matrix Frobenius instantiation, or
   $\Omega=2g(J_\Pi V,W)$.
2. **D2 moving-layer defect and an actual non-immersion chamber.** The
   external/internal split is orthogonal in each own-layer QGT; internal jets
   sum to zero, and opposite-block pairing makes total internal QGT real.
   Hence own-layer metric subtracts a nonnegative internal term while signed
   own-layer curvatures add. The radial degree-one sphere map has fixed gap,
   nonzero Chern integral and an entire interior circle with zero radial
   metric row. This is stronger than a coordinate-pole example.
3. **D3 precise staircase plus its information boundary.** The monotone
   effective gap is $\rho_{k+1}-\rho_k=\operatorname{Var}_{\nu_k}(\Delta)/
   \rho_k$; the positive-gap moment measure, not a time/chemical process, is
   the carrier. Exact models with identical scalar moments for every real
   direction and rung have $\Omega=-4$ versus $0$. The gap-cutoff example has
   finite $S(-2)$ but divergent $S(-3)$.
4. **D4/D7 exact hierarchy/source reconciliation.** Raw rank three is AP
   Eq.32 and MAM Eq.27; AP Eq.36 is the symmetric-$T$/symplectic statement,
   and MAM Eq.31 is two-state geometry, not the base-Hessian repair. Scalar
   trace loss includes symmetric matrix $G$ and potentially connection $A$,
   not merely traceless $F$. Ordinary second derivatives need affine scope or
   an explicit connection transformation; gauge invariance is not base
   covariance.
5. **D5 explicit countermodels.** The global $4\times2$ Stiefel frame has
   $\operatorname{tr}F=0$ but $\operatorname{tr}F^2=8$; the support,
   oblique, and SLD sign examples are exact. The translated-monopole wall
   exchange itself is **reused-known** from the anchor; the new D5 delta is
   its separately chosen $\mu^4$ tangent-pair Gram-null control, not the old
   Chern values.
6. **D6 separated-carrier/history ledger.** Energy scaling with fixed
   eigenprojectors and fixed amplitudes leaves QGT unchanged while rescaling
   moments; base-time reparametrization changes pulled-back metric components.
   This is an explicit separation witness, not a claim that Einstein
   anticipated IQGT or that QGT replaces a Lorentzian metric.

## D8 independent counterexample: aligned layer saturation need not total saturate

**PROVED-new as an explicit local counterexample, no global-priority claim.**
In $\mathbb C^4$, put $\Pi=\operatorname{diag}(1,1,0,0)$, $R=I-\Pi$, and
choose two disjoint real cross-block tangents $v_1=E_{02}+E_{20}$ and
$v_2=E_{13}+E_{31}$. Set
$$V=v_1+v_2,\qquad W=J_\Pi v_1+2J_\Pi v_2,\qquad J_\Pi V=i[\Pi,V].$$
Each layer is a single complex block with $g(v_\alpha,v_\alpha)=1$. The layers
have $(D_1,\Omega_1)=(1,2)$ and $(D_2,\Omega_2)=(4,4)$, so both saturate and
their curvatures have the **same** sign. Yet
$$g(V,V)=2,\quad g(W,W)=5,\quad g(V,W)=0,\quad
\Omega(V,W)=6,\quad \det G=10.$$
Thus
$$B_{\rm ind}=2(\sqrt{D_1}+\sqrt{D_2})=6=|\Omega|,
\qquad B_\Pi=2\sqrt{10}>6.$$
Per-layer Gram slack $S$ and signed cancellation $T$ are both zero, but the
Minkowski deficit is $M=2\sqrt{10}-6>0$. Therefore “all layers saturate and
signs align” is still insufficient for total saturation; the $J$-ratios must
also match. Exact matrices and assertions are in `independent_checks.py` and
`.json` (final observed exit 0).

This example complements rather than contradicts D5's opposite-sign example,
where $T=4,M=0$, and D2's own-versus-total bound non-ordering examples.

## D8 independent rung nonuniqueness

For $M(p)=\sum_iw_i\Delta_i^p$, $w_i\ge0$, $\Delta_i>0$, fix one exponent
$p_0$. The exact scaling
$$\Delta_i\mapsto c\Delta_i,\qquad w_i\mapsto c^{-p_0}w_i$$
preserves $M(p_0)$ but multiplies every other nonzero-support moment $M(p)$ by
$c^{p-p_0}$. At $p_0=-2,c=2$, $M(-2)$ is unchanged while $M(0)$ quadruples.
This is a trivial but decisive counterexample to reconstructing the spectral
measure, chemistry or a time law from one metric rung. It differs from D6's
fixed-amplitude energy scaling, which varies $S(-3)$ instead.

## Claim classifications that must survive integration

* **Formally proved:** only the five D1 abstract residual declarations were
  independently rebuilt here. No other new lane claims a Lean theorem.
* **Ordinary proof / exact counterexample:** D2 defect and radial map, D3
  staircase/counterexamples, D4 covariance/frame checks, D5 finite fixtures,
  D6 scaling witness, and the two D8 observations above. Exact SymPy is a
  receipt for finite algebra, not a general formal proof.
* **REUSED-known/source-established:** QGT signs/bounds, induced fixed-total
  layers, raw hierarchy and derivative identities, matrix QGT, moving-layer
  formula, Chern continuation, determinant inequalities, SLD/Bures scopes,
  moment normalization, and the historical/Palomar source map.
* **CONDITIONAL:** $g_{DD}=S(-3)/2=\beta_0$ only for the stated response
  tangent and polarization; connection-corrected rank three only with a real
  base connection transformation; layer Chern additivity only inside each
  smooth continuation class; $F_Q=4g/k$ only with the stated populations/SLD
  normalization.
* **OPEN:** matrix/J/trace Lean bridge; non-Abelian/Stiefel completion and the
  $A,G$ data to retain; infinite-layer jet topology; an explicit two-band
  lattice/torus realization of D2-style non-immersion; mixed geometry across
  rank change; independent physical spectral data; analytic GR remainder;
  worldwide priority.

## Editorial/source warnings recorded

* D5 now separates the reused wall exchange from its new Gram-null tangent
  pair. The displayed two-band `cases` formula still contains a stray `$` in
  `\\$-1,+1)` at the checked snapshot; this is editorial, not a math failure.
* D8 initially confused current LaTeXML equation numbers with the original
  Mitroy PDF. Direct PDF inspection reversed that diagnosis; D3's original PDF
  citations are correct. Do not silently mix PDF and HTML equation numbers.
* D7's Avdoshkin–Popov correction is different and valid: ordinary rank three
  is Eq.32 in that full HTML; Eq.36 is symmetric extrinsic $T$.

D3 now uses the matched convention $H_0+\lambda D\Rightarrow -a_m/\Delta_m$ and passes its exact sign control. D8 independently confirms the opposite parameter convention $H_0-\lambda D\Rightarrow +a_m/\Delta_m$; changing conventions again would be a regression, not another repair.

## Exact decisive next tests

1. Rebuild any final renamed/moved Lean source, compare its hash with the
   audited `4332ab20…dacad6`, inspect all `#print axioms`, then instantiate the
   abstract theorem on matrix Frobenius space without dropping equal-norm or
   orthogonality hypotheses.
2. Apply D2's external/internal formula to a three-layer exact example and
   independently compute both sides; for the radial map verify the degree-one
   infinity chart and the full $r,\phi$ integral, not only a point value.
3. In a proposed non-Abelian lift, report $\mathcal Q,F,G$ and the frame
   reconstruction target separately. A zero $\operatorname{tr}F$ test alone
   is not acceptance.
4. For any moment/physical claim, provide complete positive-gap weighted data
   (including continuum), test the two scalar-blind models, and verify the
   chosen single-rung scaling cannot be used as spectral identification.
5. Replay the full Palomar gate only if claiming a new verification of it;
   otherwise retain “source-reported accepted finite/local integration.” No
   declaration counts, hashes or historical analogies establish physical GR
   scope.
