# E9 — Curvature core: source-faithful (43), (44), algebraic identities, and checks

## Outcome and scope

This lane formalizes Einstein's 1916 mixed Riemann–Christoffel tensor, its
first/last-index algebraic identities, its fully covariant normal-point form,
its source-convention Ricci contraction and scalar trace, and the complete
`R + S` split in equation (44).  It includes an independently evaluated
nonzero two-dimensional example.

This is **finite-component, pointwise differential geometry**, not a full
formalization of GR on smooth manifolds.  The second Bianchi identity,
contracted second Bianchi identity, conservation, field equations, and
coordinate-covariance proofs are outside this lane's completed results.  No
full-corpus or Einstein-complete coverage is claimed.

Artifacts:

- `Curvature.lean`: definitions and general theorems.
- `CurvatureExamples.lean`: the nonzero example and numerical checks.
- `Axioms.lean`: `#print axioms` audit of every retained theorem/example.
- `build/FINAL.log`: successful Lean 4.35.0 build and axiom log.
- `build/SHA256SUMS`: hashes of sources, fetched evidence, olean files, and log.
- `sources/`: fetched original article and auxiliary transcription.

The same report and Lean artifact set are mirrored under the project paths
`research/einstein-steps/reports/e9/` and
`research/einstein-steps/Lean/e9-curvature/` respectively.

## Primary text actually used

**Controlling source.** Albert Einstein, “Die Grundlage der allgemeinen
Relativitätstheorie,” *Annalen der Physik*, series 4, volume 49 (= volume
354), issue 7 (1916), pp. 769–822. DOI `10.1002/andp.19163540702`.

- Full 54-page journal facsimile, not an abstract:
  https://zenodo.org/records/7113388
- Exact file endpoint used:
  https://zenodo.org/api/records/7113388/files/J%201916%20-%20Einstein%20-%20Die%20Grundlage%20der%20allgemeinen%20Relativitaetstheorie.pdf/content
- Local file: `sources/einstein-1916-original.pdf`
- SHA-256: `a5e4c818602cfb73414abf33b1d6ce8dc77147202854f6be2c3ce587e65fe58d`
- The repository MD5 agrees with Zenodo's record:
  `14a35e3c4ccf4637c871a4f72e067043`.
- Targeted full-text proof audit: §§8–10 and §12, especially (18a) p. 789,
  (21)–(23) p. 792, and (42)–(44) pp. 800–801.  This is not a claim that all
  54 pages have received this lane's line-by-line proof audit.

**Auxiliary cross-check only.** The locally saved Wikisource raw text is S. N.
Bose's English translation in *The Principle of Relativity: Original Papers*,
University of Calcutta, 1920, pp. 89–163.  It is **not** Lawson's 1920 popular
exposition (Gutenberg #30155).

- URL: https://en.wikisource.org/wiki/The_Foundation_of_the_Generalised_Theory_of_Relativity
- Local raw file SHA-256:
  `1f405b95442d1a21babd7413268ebd5feea232bc486c0a27a397d8b0e61205c1`.
- Its header marks text quality 75% and expressly says notation was replaced,
  inaccuracies corrected, and references supplied.  Therefore it is an
  editorially modified transcription, used to navigate/check formulas against
  the original facsimile, **not** an independent edition-faithful witness for
  attribution.  The cited 1920 Calcutta page images were not independently
  compared in this lane.  No CAPTCHA, 403, 429, or paywall was encountered.

## Exact conventions and source audit

Einstein's Greek indices range over four spacetime coordinates.  The Lean
results instead use any finite index type `ι`; the numerical example uses
`Fin 2`.  No positive-definite hypothesis is made.  The original article's
physical assumption around (18a) is finite negative `g`, hence real
`√(-g)`; the algebra retained here is signature-neutral.

The component order is essential:

- `Γ μ σ ρ` means `{μσ \choose ρ} = Γ^ρ_{μσ}`.
- `dΓ μ σ ρ τ` means `∂_τ Γ^ρ_{μσ}`.
- `g` is covariant metric data; `h` is contravariant inverse-metric data,
  never the covariant metric.
- `H a b i j` means `∂_a ∂_b g_{ij}`.
- `L α = ∂_α log √(-g)`, and `Q μ ν = ∂_μ ∂_ν log √(-g)`.

Equation (21), with `dg τ μ ν = ∂_τ g_{μν}`, is encoded as

```text
christoffelFirst dg μ ν σ = (dg ν μ σ + dg μ ν σ - dg σ μ ν) / 2.
```

Equation (43), printed on p. 800, is encoded without a sign change:

$$
B^\rho{}_{\mu\sigma\tau}
=-\partial_\tau\Gamma^\rho_{\mu\sigma}
+\partial_\sigma\Gamma^\rho_{\mu\tau}
-\sum_\alpha\Gamma^\alpha_{\mu\sigma}\Gamma^\rho_{\alpha\tau}
+\sum_\alpha\Gamma^\alpha_{\mu\tau}\Gamma^\rho_{\alpha\sigma}.
$$

The source then contracts `τ = ρ`.  Expansion gives the four sums

$$
\begin{aligned}
B_{\mu\nu}=B^\alpha{}_{\mu\nu\alpha}
={}&-\sum_\rho dΓ\,\mu\,\nu\,\rho\,\rho
+\sum_\rho dΓ\,\mu\,\rho\,\rho\,\nu\\
&-\sum_{\rho,\alpha}\Gamma^\alpha_{\mu\nu}\Gamma^\rho_{\alpha\rho}
+\sum_{\rho,\alpha}\Gamma^\alpha_{\mu\rho}\Gamma^\rho_{\alpha\nu}.
\end{aligned}
$$

Under `Γ μ σ ρ = Γ σ μ ρ` and the two trace/log identities stated below, this is

$$
B_{\mu\nu}=R^{(E)}_{\mu\nu}+S_{\mu\nu},
$$

where the Lean definitions reproduce p. 801, equation (44):

$$
R^{(E)}_{\mu\nu}
=-\sum_\alpha dΓ\,\mu\,\nu\,\alpha\,\alpha
+\sum_{\alpha,\beta}\Gamma^\beta_{\mu\alpha}\Gamma^\alpha_{\nu\beta},
$$

$$
S_{\mu\nu}=Q_{\mu\nu}-\sum_\alpha\Gamma^\alpha_{\mu\nu}L_\alpha.
$$

The formally explicit hypotheses are

$$
\forall\alpha,\quad \sum_\rho\Gamma^\rho_{\alpha\rho}=L_\alpha,
\qquad
\forall\mu\nu,\quad \sum_\rho dΓ\,\mu\,\rho\,\rho\,\nu=Q_{\nu\mu},
\qquad Q_{\mu\nu}=Q_{\nu\mu}.
$$

**Convention correction worth retaining.** Einstein's `R^{(E)}` in (44) is
only the first piece of his contracted tensor `B`; it is not, in arbitrary
coordinates, the whole covariant Ricci contraction.  The immediately
following p. 801 paragraph says that the coordinate choice `√(-g)=1` makes
`S` vanish and reduces `B` to `R`.  `einsteinS_eq_zero_of_unimodular` proves
the corresponding algebraic special case from `L = Q = 0`.  The Lean names
`contract43` and `B` are used for the full contraction to prevent the common
unimodular/general-coordinate conflation.  Because the contraction is in the
first and **fourth** indices, comparisons with a modern Ricci convention must
also check its contraction/sign convention rather than identify symbols by
name alone.

## Proved Lean results

All results below actually elaborated under namespace
`EinsteinSteps.Curvature`.

1. `eq43_antisymm_last`: swapping `σ` and `τ` negates (43), without a metric
   or torsion assumption.
2. `eq43_first_bianchi`: for lower-symmetric `Γ` and its differentiated
   symmetry,
   `B ρ μ σ τ + B ρ σ τ μ + B ρ τ μ σ = 0`.
3. `normalRiemann_eq_secondChristoffel`: at a normal point, expanding (21)
   gives
   `R λ μ σ τ = -secondChristoffel H τ μ σ λ
                 + secondChristoffel H σ μ τ λ`.
4. `lower_dGamma_normal` and `lower_eq43_normal`: if `Γ = 0`, the raising
   product-rule relation is `dΓ = h * secondChristoffel`, and `g h = δ`, then
   lowering (43) yields
   $$
   R_{\lambda\mu\sigma\tau}=\frac12\left(
   H_{\mu\sigma\lambda\tau}+H_{\lambda\tau\mu\sigma}
   -H_{\lambda\sigma\mu\tau}-H_{\mu\tau\lambda\sigma}\right).
   $$
5. `normalRiemann_antisymm_first`, `normalRiemann_antisymm_last`:
   antisymmetry in both index pairs.
6. `normalRiemann_first_bianchi`:
   `R λ μ σ τ + R λ σ τ μ + R λ τ μ σ = 0`, using commutation of second
   derivatives and metric symmetry.
7. `normalRiemann_pair_symm`:
   `R λ μ σ τ = R σ τ λ μ` under those same hypotheses.
8. `eq44_contraction`: proves the full `(44)` split above, including `S`.
9. `ricci_lower` and `ricci_lower_eq43`: using the other inverse identity
   `h g = δ`, raising and tracing a lowered tensor returns exactly
   `∑ρ B ρ μ ν ρ`; no parallel or merely analogous Ricci definition is used.
10. `ricci_symm` and `ricci_normalRiemann_symm`: source-convention
    `ricci h R μ ν = ∑α,λ h α λ * R λ μ ν α` is symmetric, from inverse-metric
    symmetry and the curvature pair/antisymmetry identities.
11. `scalar` is `∑μ,ν h μ ν * ricci h R μ ν`.  This is an explicitly modern
    scalar-trace construction here, not an assertion that §12 already prints
    a named scalar-curvature theorem.

## Independent nonzero check

At the origin of the two-dimensional local model
`ds² = dx₀² + (1+x₀²)dx₁²`, use `g = h = δ`, vanishing connection, and only
`∂₀²g₁₁ = 2` among second metric derivatives.  This is a sign/index test,
not a four-dimensional Lorentzian physical example.

Kernel-checked equalities include

- `toy_eq43_B0101`: `eq43 toyGamma toyDGamma 0 1 0 1 = -1`;
- `toy_contract43_00`, `_11`, `_01`: direct contractions equal `1`, `1`, `0`;
- `toy_normalRiemann_0101`: fully covariant `R 0 1 0 1 = -1`;
- `toy_ricci_00`, `_11`: both equal `1`;
- `toy_scalar`: scalar trace equals `2`;
- `toy_ricci_lower_eq43_00`: abstract raising/tracing agrees with the direct
  (43)-to-(44) contraction;
- `toy_eq44_00`, `toy_eq44_11`: the full `R + S` decomposition holds;
- `toy_lower_eq43`: the general normal-point lowering theorem returns `-1`.

The example's `toy_trace`, `toy_second`, `toy_Qcomm`, `toy_Gamma_symm`, and
`delta_inverse` are also proved, so the (44) split is tested with nonzero
`Q`, not hidden behind a unimodular assumption.

## Verification commands and hashes

The successful build used Lean:

```text
Lean (version 4.35.0, x86_64-unknown-linux-gnu,
commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, Release)
```

Executed commands (from the member artifact directory):

```bash
lean -o build/Curvature.olean Curvature.lean
LEAN_PATH="$PWD/build:$LEAN_PATH" lean -o build/CurvatureExamples.olean CurvatureExamples.lean
LEAN_PATH="$PWD/build:$LEAN_PATH" lean Axioms.lean
```

`build/FINAL.log` ends with `ALL_LEAN_AND_AUDIT_COMMANDS_PASSED`.  The build
has only unused-section-variable linter warnings, no errors.  Every printed
axiom list is exactly `[propext, Classical.choice, Quot.sound]`.  A name-level
cross-check counts 35 theorem declarations and 35 unique audit statements,
with no missing or extra theorem names.  The source scan found no `sorry`,
`native_decide`, custom `axiom`, `admit`, or `unsafe`.

Source/build hashes from the final run:

```text
e545acf95634b0828c26cab7004be65810f4bd26385ec0c4e4150d50133a1ac1  Curvature.lean
feaba612ab5f5a6c47d5a24e18ad4b5f08779b38fb8a1661d71756c180b42f74  CurvatureExamples.lean
af8bbdabbc26cd716ff84d5919f067be199b1898e3dd987750bb496bad068a65  Axioms.lean
39a8483caa7f5d95d2aede559916a895090bcafb24863ca10514a564e1cf7100  build/Curvature.olean
6c4249fdd5efa5163b5b25052cf54935db1109ae9d37b1b940a9b59a5173b3b6  build/CurvatureExamples.olean
763cfc6085d9c7cfec3fece53a0c6b01bdef749cb726ae61873c75404c2ea1be  build/FINAL.log
```

The `build/FINAL.log` hash above covers the log file, while `build/SHA256SUMS`
is the exact emitted manifest.  Mirrored files are byte-compared after copy.

## Exact missing statements / non-claims

- No actual functions `f : (ι → ℝ) → ℝ` with mathlib partial derivatives are
  constructed here.  `dΓ`, `H`, `L`, and `Q` are coefficient data with their
  necessary differentiation identities stated explicitly.  Extracting those
  hypotheses from actual smooth metric fields is the next analytic task.
- Existence of normal coordinates is not proved.  General-coordinate,
  full-manifold Riemann pair symmetry is therefore not claimed from the
  normal-point theorem alone.
- No proof of tensor transformation under arbitrary coordinate changes, no
  atlas/manifold formulation, and no Christoffel-to-Levi-Civita uniqueness
  theorem is claimed.
- No second/differential Bianchi identity, contracted Bianchi identity,
  Einstein-tensor conservation law, Einstein field equation, or physical
  Lorentz-signature theorem is claimed.  The first/algebraic Bianchi results
  listed above must not be relabeled as the second identity.
- No proof is given for the source's footnoted converse that vanishing
  Riemann curvature suffices for a coordinate system with constant `g`; that
  remains source-reported, not Lean-strengthened.
- No prior-art novelty or IQGT/QGT identification is asserted.  Bose/Wikisource
  is not used as unaltered primary-text evidence, and no 1920 Lawson statement
  is imported into this lane.
