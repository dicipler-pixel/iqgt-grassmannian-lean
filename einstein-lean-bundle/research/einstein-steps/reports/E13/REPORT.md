# E13 — Prior-art attribution: primary-text audit and checked Lean subset

## 1. Scope and verdict

This lane audited what the named authors actually published before crediting them with steps in special or general relativity. Nine primary editions/documents were consulted (S1–S9 in `SOURCES.md`). Every retained statement was checked in its complete containing section or article segment, with exact local coverage and unreviewed sections enumerated in `SOURCES.md`; I do not claim to have read every page of every long memoir. OCR was only a reading aid. This is a **source-backed selected audit, not a corpus completion claim and not a global priority ranking**.

The strongest conclusions are:

1. **Lorentz (1904)** published the coordinate transformation later specialized to the usual boost, but not Minkowski’s four-dimensional interpretation. His own restrictions and aether/electron/mass hypotheses matter.
2. **Minkowski (1909 offprint)** explicitly published the indefinite quadratic geometry, the group $G_c$, proper time, orthogonal velocity/acceleration, and relativistic kinetic energy. His text explicitly credits Einstein with treating $t$ and $t'$ on an equal footing.
3. **Riemann, Christoffel, and Ricci–Levi-Civita** supplied metric geometry and the absolute differential calculus, but their fundamental form is **positive definite**. Applying it to Lorentzian GR requires an additional nondegenerate-indefinite step; positivity must not be smuggled into the historical attribution.
4. **Grossmann (1913)** put the Riemann rank-four tensor into the *Entwurf* and considered a rank-two candidate, but the work expressly leaves the generally covariant second-order gravitational problem unresolved. This is not the final Einstein field equation.
5. **Hilbert’s printed article** gives an axiomatic variational route with $H=K+L$, while explicitly calling the metric potentials “first introduced by Einstein.” Presentation on 20 November 1915, volume year 1915, actual issue availability, and contents of the proof sheets are separate facts. The proof sheets were not accessible here, so no submission-date priority verdict is made.
6. **Levi-Civita (1917 volume year)** supplied the published parallel-transport construction after Einstein’s 1916 review. Covariant differentiation in Ricci–Levi-Civita (1900) is therefore not to be conflated with the later geometric notion of parallel transport.

Two concrete source corrections survived independent checks:

- The Riemann references “Gesammelte Werke, p. 270” in **both** Ricci–Levi-Civita 1900, p. 142, and Grossmann’s *Entwurf*, offprint p. 35, are defective as edition-unqualified citations. In the 1876 edition p. 270 begins the electrodynamics note; the actual *Commentatio* curvature equations are on pp. 381–382. The second edition puts the *Commentatio* at pp. 391–404, so its pagination cannot be substituted silently either. Levi-Civita 1917, p. 173 n. 2 independently cites the correct 1876 pages 381–382.
- Ricci–Levi-Civita 1900, p. 142, prints “pour $n=1$” just before using $a_{12,12}$ and Gaussian surface curvature. The required case is $n=2$. At $n=1$ the paper’s own count is zero and the indices $1,2$ make no sense; at $n=2$ it is one. The digit is visibly $1$ in the scan, not merely a bad OCR token.

## 2. Conventions and source fidelity

- Chronological dates, presentation dates, volume years, and separate-offprint paginations are kept distinct.
- The Einstein–Grossmann anchors below are **1913 Teubner offprint pages**, not guessed pages in the journal version, *Zeitschrift für Mathematik und Physik* **62**, 225–261.
- Minkowski anchors are the **1909 Teubner separate offprint** pages, not the Physikalische Zeitschrift or collected-works pagination.
- Minkowski writes coordinates as $(x,y,z,t)$. Lean uses $(u,x,y,z)$, $u=ct$, and signature $(+,-,-,-)$. This is an explicitly declared reordering and rescaling, not silent index drift.
- `minkowskiMatrix` is the covariant diagonal matrix $\operatorname{diag}(1,-1,-1,-1)$. It is not called `h`, and no inverse-metric convention is hidden.
- No Greek-index formula is assigned a modern sign unless reproduced. In particular, the *Entwurf* candidate $G_{im}$ and Hilbert’s variational derivative are not silently identified with a preferred modern Riemann/Ricci sign.
- Source-reported statements are distinguished below from independently derived equations and Lean-proved statements. No IQGT/UPG mapping is made; such a mapping would be analogy only and is outside this lane.

## 3. What each source actually establishes

### 3.1 Lorentz 1904 (S1): transformation, not yet Minkowski spacetime

**Exact anchors.** Lorentz restricts the translation velocity to be below light speed in §2, p. 811. In §4, p. 812, eqs. (3)–(5), he puts

$$
k^2=\frac{c^2}{c^2-w^2},\qquad
x'=klx,\quad y'=ly,\quad z'=lz,\quad
t'=\frac{l}{k}t-kl\frac{w}{c^2}x.
$$

He introduces $t'$ as “local time” on p. 813. The scale $l$ is not simply an invisible modern $1$ from the outset: §10, p. 824, derives $dl/dw=0$, then fixes the constant to $1$ using $l(0)=1$, after imposing the mass-transformation condition

$$
\frac{d(klw)}{dw}=k^3l.
$$

Lorentz’s argument involves the aether, deformable electrons, corresponding states, molecular forces, and mass hypotheses. It is not the two-postulate kinematical derivation of Einstein 1905.

**Independent derivation (proved, but not attributed as Lorentz’s own spacetime statement).** Introduce the auxiliary fixed-axis coordinate $X=x+wt$. Direct expansion gives

$$
c^2t'^2-x'^2-y'^2-z'^2
=l^2\bigl(c^2t^2-X^2-y^2-z^2\bigr).
$$

`derivations.py` expands the residual to zero after substituting $X=x+wt$ and $k=c/\sqrt{c^2-w^2}$, with $c>0$ and $|w|<c$. This proves that Minkowski’s quadratic expression is compatible with Lorentz’s coordinate formulas; it does **not** show that Lorentz published that geometric interpretation.

### 3.2 Minkowski 1909 separate offprint (S2): indefinite spacetime geometry

**Exact anchors and statement/assumption distinction.**

- §I, pp. 1–2 defines a world point $(x,y,z,t)$ and world lines.
- §I, p. 3 introduces $c^2t^2-x^2-y^2-z^2=1$, considers homogeneous linear transformations preserving that expression, includes spacetime origin translations, and calls the resulting group $G_c$.
- §II, p. 5 states as an axiom that $c^2dt^2-dx^2-dy^2-dz^2>0$ for substantial motion, equivalently $v<c$.
- §II, pp. 6–7 derives the length-contraction ratio from his diagram and explicitly says that recognizing the time of one electron as equally valid as that of the other is Einstein’s contribution.
- §III, p. 8 introduces the light cone $c^2t^2-x^2-y^2-z^2=0$; p. 9 gives the orthogonality condition $c^2tt_1-xx_1-yy_1-zz_1=0$, proper time

  $$
  d\tau=\frac1c\sqrt{c^2dt^2-dx^2-dy^2-dz^2},
  $$

  and the normalization/orthogonality relations

  $$
  c^2\dot t^2-\dot x^2-\dot y^2-\dot z^2=c^2,\qquad
  c^2\dot t\ddot t-\dot x\ddot x-\dot y\ddot y-\dot z\ddot z=0.
  $$

  The second is an immediate derivative of the first.
- §IV, p. 11 defines kinetic energy by $mc^2\,dt/d\tau=mc^2/\sqrt{1-v^2/c^2}$ and then substitutes $s=\sqrt{-1}\,t$, $c=1$, to display the symmetric differential expression.

Thus the source contains much more than “union of space and time,” but it also contains explicit axioms and physical motivation; those are not all mathematical consequences of the quadratic form alone.

**Formal strengthening and its limit.** A standard $x$-boost is a member of the group characterized on p. 3. In normalized coordinates,

$$
u'=\gamma(u-\beta x),\quad x'=\gamma(x-\beta u),\quad y'=y,\quad z'=z,
$$

and direct algebra gives

$$
u'^2-x'^2-u^2+x^2=\bigl(\gamma^2(1-\beta^2)-1\bigr)(u^2-x^2).
$$

Lean proves the general normalized identity and constructs a positive $\gamma$ from $|\beta|<1$. The standard boost formula is a formal specialization/strengthening; it is not presented as an explicit printed equation on that page.

### 3.3 Riemann: two different publications and two levels of content

**Habilitation lecture (S3).** Delivered in 1854 and first published in 1868, Part II §1, pp. 139–140, restricts to a line element that is the square root of a **positive** homogeneous quadratic differential form. Part II §2, pp. 141–142, develops normal-coordinate and sectional-curvature ideas. Part II §4, p. 145, gives the constant-curvature form

$$
ds=\frac{\sqrt{\sum_i dx_i^2}}{1+\frac\alpha4\sum_i x_i^2}.
$$

This is not a Lorentz-signature metric and not a coordinate formula for the full Riemann tensor.

**Independent calculation (proved).** On the two-dimensional domain $\lambda=1+\alpha(x^2+y^2)/4>0$, put $g=\lambda^{-2}\delta$. The conformal curvature formula already gives

$$
K=\lambda^2\Delta\log\lambda=\alpha.
$$

As a normalization-independent check, `derivations.py` also constructs all Christoffel symbols from $g$, then uses

$$
R^\rho{}_{\sigma\mu\nu}=\partial_\mu\Gamma^\rho_{\nu\sigma}
-\partial_\nu\Gamma^\rho_{\mu\sigma}
+\Gamma^\rho_{\mu\lambda}\Gamma^\lambda_{\nu\sigma}
-\Gamma^\rho_{\nu\lambda}\Gamma^\lambda_{\mu\sigma}
$$

to obtain

$$
R_{1212}=\frac{256\alpha}{(\alpha x^2+\alpha y^2+4)^4},
\qquad \frac{R_{1212}}{\det g}=\alpha.
$$

No sign conversion is inferred from the Habilitation lecture alone.

**Commentatio (S4).** The 1861 manuscript, published posthumously, is the technical source. In the 1876 collected works, Pars secunda starts on p. 380; flatness/curvature equation (I) is on p. 381, and the invariant constructions (II)–(III) are on p. 382. It again supposes a positive quadratic form. The full second-edition text (1892, Pars secunda, equations (I)–(III)) was independently read, not inferred from a secondary account.

### 3.4 Christoffel 1869 and Ricci–Levi-Civita 1900: calculus and attribution

**Christoffel (S5).** On p. 54, equations (14)–(16a–c), Christoffel gives the four-index coefficients and their antisymmetries/pair symmetry; p. 55, equation (16d), gives the cyclic identity, and the following count uses it. This directly anticipates the algebraic Riemann symmetries. The paper’s transformation problem assumes nonzero determinants on pp. 46–47.

**Ricci–Levi-Civita (S6).**

- p. 133 calls the fundamental differential form positive; p. 134 gives reciprocal metric systems and eqs. (8)–(10) for raising, lowering, and contracted invariants.
- I.5, p. 138, eq. (19), defines covariant differentiation using Christoffel symbols and explicitly credits Christoffel. The same page states that the first covariant derivative of the metric coefficients vanishes.
- I.6, p. 142, gives the covariant Riemann system, the independent-component count $N=n^2(n^2-1)/12$, and eq. (23) on p. 143 for noncommutation of second covariant derivatives.
- The authors themselves say the algorithm rests on a remark due to Christoffel (preface, p. 127), and distinguish Riemann’s expressions from Christoffel’s earlier 1869 publication (p. 142).

**Component-count derivation and the $n=1$ correction.** Let $m=\binom n2$. Symmetric products of the area elements give $m(m+1)/2$ terms. One cyclic identity per four-element index subset gives the subtraction $\binom n4$, so

$$
\frac{\binom n2(\binom n2+1)}2-\binom n4
=\frac{n^2(n^2-1)}{12}.
$$

This reproduces $0,1,6,20$ for $n=1,2,3,4$. It also proves why Ricci’s printed surface case must be $n=2$, not $n=1$. Lean checks the arithmetic identity, not the full tensor-symmetry theorem.

### 3.5 Levi-Civita 1917 (S7): parallel transport and its exact geometric content

The introductory pp. 173–174 explicitly says that the new parallel-direction and geodesic-parallelogram specifications are absent from Riemann and Weber. Section 3, pp. 178–179, derives intrinsic parallel-transport equations from an auxiliary Euclidean embedding, obtaining the Christoffel-symbol system $(\mathrm I_a)$. Section 6, pp. 182–183, proves the quadratic integral and conservation of angles. Section 7, pp. 183–184, characterizes geodesics by parallel transport of their tangent direction. Sections 16–18 derive a geometric curvature interpretation from an infinitesimal geodesic parallelogram.

**Independent derivation and Lean check.** Write $u^k=dx^k/ds$, and define parallel transport by

$$
\frac{d\xi^i}{ds}=-\Gamma^i_{jl}u^j\xi^l,
$$

with the analogous equation for $\eta$. Metric compatibility along the curve is

$$
\frac{dg_{ij}}{ds}=(g_{mj}\Gamma^m_{ki}+g_{im}\Gamma^m_{kj})u^k.
$$

Substitution into the product rule yields

$$
\frac d{ds}(g_{ij}\xi^i\eta^j)=
\sum_{i,j}\left(
\frac{dg_{ij}}{ds}\xi^i\eta^j
+g_{ij}\frac{d\xi^i}{ds}\eta^j
+g_{ij}\xi^i\frac{d\eta^j}{ds}\right)=0.
$$

The index order shown here is essential. My first Lean attempt accidentally used $\Gamma^m_{ik}$ and $\Gamma^m_{jk}$, putting the curve-derivative index second; that failed to prove cancellation. It was corrected before acceptance, and the failed log is retained.

The compiled theorem expands the calculation in two coordinate dimensions. It does not assume positive definiteness, connection symmetry, or a particular signature. It is coefficient-level differential algebra, **not** a proof of existence/uniqueness for the transport ODE and not arbitrary-dimensional Lean coverage.

Levi-Civita’s critical note, pp. 202–204, including the factor-of-three comparison around eqs. (49) and $(46')$, is source-reported here. Its full expansion has not been independently reproduced in this lane and is not promoted to a derived or formal theorem.

### 3.6 Einstein–Grossmann 1913 offprint (S8): apparatus without the final equations

The title page assigns the physical part to Einstein and the mathematical part to Grossmann. Part II begins on offprint p. 23 and explicitly traces the method to Christoffel and to Ricci–Levi-Civita. It uses invariant line elements and covariant/contravariant tensors, not a complete modern pseudo-Riemannian formalization.

Part II §4.2, offprint p. 35, eq. (43), presents the Riemann rank-four differential tensor and credits Riemann and independently Christoffel. On p. 36, eq. (46), Grossmann introduces a covariant rank-two second-order candidate $G_{im}$, but immediately says it does not reduce to the required Laplacian-type expression in the weak static limit and leaves its relation to the gravitational equations open. No modern normalization for $G_{im}$ is inferred here.

The physical Part I §5, offprint pp. 11–12, says that the required second-order expression with unrestricted tensor behavior was not found, that the gravitational equations are therefore not established as generally covariant, and restricts the demanded covariance to linear transformations. Part I §6, p. 18, repeats that the adopted field equations were proved covariant only for linear transformations.

Therefore Grossmann anticipates the use of Riemann geometry in Einstein’s program, but the *Entwurf* is not evidence that the final generally covariant Einstein tensor equation was already present in 1913. The weak-static-field calculation for eq. (46) has not been independently reproduced here; the historical statement that the text rejects the candidate is verified directly from the scan.

### 3.7 Hilbert 1915 volume year (S9): what the printed article, and only it, proves

- p. 395 calls the ten symmetric metric potentials the “zuerst von Einstein eingeführten Gravitationspotentiale” and states the goal of a new axiomatic system based on two axioms.
- p. 396, Axiom I, varies $\int H\sqrt g\,d\tau$ with respect to all 14 potentials; Axiom II requires $H$ to be invariant under arbitrary world-parameter transformations.
- p. 397, Theorem I, asserts four identities among the $n$ Lagrangian equations of an invariant variational problem. Hilbert defers the proof to another place, so this is a stated theorem in this article, not a proof reproduced there.
- p. 402 requires $H=K+L$ for second-order gravitational equations, calls $K$ the curvature invariant from the Riemann tensor, and assumes $L$ independent of metric derivatives.
- p. 404, eq. (21), writes the gravitational equations using the variational derivative of the gravitational part plus the matter variation.
- pp. 405–406 compare the resulting equations with Einstein’s theory in Einstein’s later papers, with the 1915 Berlin Academy reference.

The publication contains a variational precursor of the Einstein–Hilbert route. It does not justify erasing the distinct roles of Einstein’s metric/gravitational program, Mie’s world function, Hilbert’s invariant variational method, or the later printed comparison with Einstein.

**Dating limitation.** The article itself establishes presentation on 20 November 1915 and the 1915 volume year. The MPIWG proof-sheet URL returned HTTP 403, so proof-sheet contents were not inspected. Secondary Renn–Stachel material identifies why issue availability and proof-sheet revisions matter, but is not substituted for primary evidence. No conclusion such as “Hilbert published the final equations five days before Einstein” is retained.

## 4. Lean artifacts and exact strength

Mirrored files:

- `research/einstein-steps/Lean/E13/PriorArt.lean`
- `research/einstein-steps/Lean/E13/ParallelTransport.lean`
- `research/einstein-steps/Lean/E13/priorart-final.log`
- `research/einstein-steps/Lean/E13/priorart-root-verify.log`
- `research/einstein-steps/Lean/E13/paralleltransport.log`
- `research/einstein-steps/Lean/E13/paralleltransport-root-verify.log`
- `research/einstein-steps/Lean/E13/paralleltransport-index-error.log`
- `research/einstein-steps/Lean/E13/derivations.py`
- `research/einstein-steps/Lean/E13/derivations.log`
- `research/einstein-steps/Lean/E13/lean-version.log`

Commands actually run from `.ultramath/smxs5s3ep/m13/`:

```text
lean --version
lean -j 1 lean/PriorArt.lean
lean -j 1 lean/ParallelTransport.lean
python3 derivations.py
```

The version is **Lean 4.35.0**, x86_64, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`. The root-mirrored `.lean` files were also recompiled independently; the two `*-root-verify.log` files record that final check.

### Compiled declarations

| Declaration | Exact content | Deliberate limit |
|---|---|---|
| `EinsteinSteps.E13.interval_boost` | Normalized $x$-boost preserves $q_0^2-q_1^2-q_2^2-q_3^2$, assuming $\gamma^2(1-\beta^2)=1$ | Does not prove Maxwell covariance, velocity addition, or simultaneity |
| `boost_normalization_exists` | From $|\beta|<1$, constructs $\gamma>0$ satisfying the normalization using a reciprocal real square root | Algebraic real normalization only |
| `curvatureComponents_formula` | Proves $m(m+1)/2-\binom n4=n^2(n^2-1)/12$ over $\mathbb Q$, with m let-bound as $\binom n2$ | Arithmetic, not a full derivation of the Riemann tensor’s symmetries |
| `minkowskiMatrix_mul_self` | $\operatorname{diag}(1,-1,-1,-1)^2=I_4$ | Explicit indefinite inverse only, not general metric inversion or GR |
| `minkowskiMatrix_det` | Determinant is $-1$ | Confirms nondegeneracy despite indefinite signature |
| `innerDerivative2_eq_zero` | For every real two-dimensional metric/connection coefficient assignment satisfying the displayed compatibility and parallel equations, the derivative of $g_{ij}\xi^i\eta^j$ expands to zero | Finite dimension two; no ODE existence theorem, no smooth-manifold wrapper |

Every `#print axioms` in the final logs reports only `propext`, `Classical.choice`, and `Quot.sound`. A source scan found no `sorry`, `native_decide`, or custom `axiom` declaration. Earlier long builds and the transport index-error build were not counted as successful; the final successful logs above are the only compilation evidence claimed.

### Hashes of formal artifacts

```text
d2cc18f748a4126157c01d15d6e35698d7630c218abc3c0bf92f7cf649ee7dad  lean/PriorArt.lean
b934bff3108088b3520a00544e09670f326d3becf65b11e3d6e0ae8daae488c1  lean/ParallelTransport.lean
d2e286ca0707ca49c9ce8328c2f7f81857820ff546010e0e4dcd46cd2d25760a  logs/priorart-final.log
35b9b8693d05828feba13d5cc955cebb7f836f5dac0adc5af9acc03c54260666  logs/paralleltransport.log
eb22144228dd41cd51a0c84af4f976cd0cef473102dcf99b60be756b11f2b95a  logs/lean-version.log
15049590af667225aa1d6ea04e6cad2aff06ccfd2063797722142158f9a8dcef  derivations.py
3f8b9988a9840d7f7b8f038fe7480dabccd973c62b9daa263120ba92275f968e  logs/derivations.log
```

The root mirrors are byte-identical to the hashed member files.

## 5. Lean strengthening versus prior-art narrowing

### Lean/proof strengthening actually achieved

- A fully checked normalized Minkowski-boost invariant with the explicit $|\beta|<1$ normalization theorem.
- An explicit indefinite inverse example showing that metric nondegeneracy, not positivity, suffices for that inverse calculation.
- A checked curvature-component arithmetic formula and independently reproduced constant-curvature example.
- A checked two-dimensional parallel-transport conservation calculation with the derivative/vector indices kept explicit.

### Prior-art narrowing actually achieved

- Lorentz’s 1904 formulas are not retroactively called Minkowski’s published spacetime interpretation.
- Riemann’s Habilitation and *Commentatio* are separated; the technical curvature anchors are pp. 381–382 in the 1876 collected works, not the shared “p. 270” citation.
- Riemann/Ricci positivity is distinguished from GR nondegenerate indefinite signature.
- Ricci–Levi-Civita’s 1900 covariant derivative is distinguished from Levi-Civita’s 1917 geometric parallelism.
- Grossmann’s Riemann-tensor apparatus is distinguished from the unresolved *Entwurf* field equations.
- Hilbert’s variational formulation is retained without a proof-sheet priority claim.
- The printed Ricci $n=1$ surface case is corrected to $n=2$ by the paper’s own indices and count.

## 6. Exact remaining gaps

1. The arbitrary finite-dimensional parallel-transport conservation identity is not yet proved in Lean; only the completely expanded two-dimensional coefficient calculation is checked.
2. No Lean proof here constructs Christoffel symbols from an arbitrary nondegenerate metric or proves Riemann flatness from equations (I)–(II). The analytic Riemann example is checked symbolically, not presented as full GR.
3. The weak static-limit computation for Grossmann’s eq. (46) remains unreproduced. The report therefore uses it only to document his stated rejection of the candidate, not as an independently derived field-equation result.
4. Hilbert’s eq. (21) is not converted here into a normalization-specific modern Einstein-tensor identity, and no proof-sheet claim is made without primary access.
5. Levi-Civita’s final critical-note expansion and factor-of-three comparison are source-reported but not independently proved in this lane.
6. No comprehensive Lorentz/Poincaré/FitzGerald/Larmor/Voigt or Gauss/Bianchi/Ricci bibliography was audited, so “first” always means “present in the specified checked source,” never a universal priority assertion.
7. This lane does not formalize velocity addition, relativistic simultaneity, the contracted Bianchi identity, or conservation of the Einstein tensor. Those are not silently included under the successful boost/transport declarations.

The associated URLs, edition flags, access holes, and source SHA-256 values are in `SOURCES.md` and `source-hashes.txt`.
