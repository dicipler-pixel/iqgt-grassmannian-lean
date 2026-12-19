# E6 — 1917 cosmology and 1918 waves: integrated lane report

## Outcome and exact scope

The lane provides the importable module `PalomarEinstein.E6.Cosmology` at
`PalomarEinstein/E6/Cosmology.lean`. Its source SHA-256 is
`b4f16f327db7d166565754ac12f86d837546aed8fa0432e462d6171cb551d58e`.
It contains **24 receipt declarations** with an exact automated axiom/declaration
ledger. The code preserves the accepted finite E6 core and adds:

1. the actual zero first Fréchet derivative of the explicit rational spherical
   metric at the pole, with `R ≠ 0`;
2. metric and second-jet symmetry, and the derivation of the Christoffel jet
   from the explicit second metric jet (all 81 finite components);
3. an exact arbitrary-speed wave residual and focused wrong-speed, gauge-sign,
   longitudinal, curvature-sign/factor, positive-dust, and spatial-trace controls.

This is **not a Lean manifold proof**, a complete formalization of GR, a
quadrupole/energy proof, or a whole-corpus claim. A green root build would not
change those boundaries. This is a provisional local Palomar-style development,
not an externally certified Palomar standard.

## Reproduction and receipts

From `research/palomar-einstein/e6/`, run:

```text
scripts/verify.sh
```

The script is sequential and performs no network or Lake mutation. Its decisive
Lean command is exactly:

```text
lean -j 1 PalomarEinstein/E6/Cosmology.lean
```

`logs/cosmology-final.log` records Lean 4.35.0 (compiler commit
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`), command, source hash, exit status,
time/RSS, and all 24 `#print axioms` outputs. Every declaration uses only
`propext`, `Classical.choice`, and `Quot.sound`; the final log has no warnings or
errors. `logs/receipt-audit.log` independently checks the exact source hash,
command, zero status, expected declaration set, absence of `sorry`/`sorryAx`/
`admit`/`native_decide`/custom axioms, and every axiom list.
`logs/manifest-audit.log` separately recomputes all eight retained input hashes,
compares the 19 actual imports with `MANIFEST.json`, and requires exact TSV/source
declaration-set equality. Failed elaboration attempts remain in the member-local
`logs/` and are not final receipts.

The active Mathlib checkout used here is `/opt/mathlib`, resolved to
`/opt/mathlib.4.35.0-56a005855ea1`, full HEAD
`56a005855ea17e0b0958f73ec801ae140b0a1679`. No dependency was upgraded or
replaced. The focused lane receipt does not infer P1's separate aggregate Lake
status or a clean-clone result.

The two retained symbolic checks are copied byte-identically and rerun, with
source hashes and exit statuses:

- `scripts/verify.py`, SHA-256
  `cfadebbd6fc3aa1f7ad504e21d611120092eafea9f78e4bdd8fd22dbfc07c0df`:
  all 81 second metric-jet identities, all 81 connection-derivative identities,
  and the nine Ricci components;
- `scripts/verify_desitter.py`, SHA-256
  `cb4223a65075ca3a098376af3f35c1b0040be7c6ad038cb201255140adab7838`:
  all 16 diagonal-chart de Sitter equations and all static-cylinder components.

Their outputs and resource receipts are in `logs/symbolic-verification.log` and
`logs/de-sitter-verification.log`. Symbolic success is not represented as a Lean
manifold theorem.

## Declarations, hypotheses, and conventions

`manifests/DECLARATIONS.tsv` is the complete 24-row receipt ledger;
`manifests/SOURCES.tsv` records primary inputs and hashes. The strongest groups
are as follows.

### Spherical pole: finite coefficient data plus one genuine derivative bridge

For exactly three spatial coordinates, define

```text
sphericalMetric R x i j = δ i j + x i*x j/(R² - ∑k, x k²).
```

`sphericalMetric_zero` gives the pole value and `sphericalMetric_symm` gives
covariant-index symmetry. `sphericalMetricDerivative` sandwiches the actual
`fderiv ℝ` with `Pi.single d 1`. Thus the theorem
`sphericalMetricDerivative_zero` is a genuine local calculus result, not a
finite-difference or trusted-coefficient assertion. Its only radius hypothesis
is `R ≠ 0`, sufficient for the denominator at the pole. No global chart domain,
global inverse, or manifold regularity theorem is asserted.

The **second** jet remains the explicitly defined coefficient array

$$J_{dabc}=K(\delta_{da}\delta_{bc}+\delta_{dc}\delta_{ba}).$$

The new Lean derivation uses the Christoffel factor `1/2` and proves

$$\frac{J_{dabc}+J_{dbca}-J_{dbac}}2
  = D_d\Gamma^a{}_{bc}=K\delta_{da}\delta_{bc}.$$

The displayed first term uses metric symmetry when translating to the bracket
written with `γ_ca`; `sphericalSecondMetricJet_metric_symm` makes that step
explicit. The contraction then gives

$$R^{\rm std}_{bd}=\sum_aD_a\Gamma^a{}_{bd}
  -\sum_aD_d\Gamma^a{}_{ba}=2K\delta_{bd}.$$

With `einsteinG = -Rstd`, spatial inverse block `-δ`, and no time product
contribution, `einsteinScalar_spherical` proves the source-sign scalar `6K`.
The signature is `(-,-,-,+)` in Einstein's spatial-first convention; zero-based
Lean time index is `3`. `K` and `κ` are never identified.

**Remaining gap:** extraction of the second array `J` from two Fréchet
 derivatives of `sphericalMetric` is still proved by the separately rerun SymPy
 script, not in Lean. Nor is a general finite-dimensional inverse or curvature
 theorem claimed.

### Printed (13a), (14), and the mass formulas

Moving the printed modified equation completely to its left side gives
`G - λg + κ(T - gT/2)`. At the pole the pressureless-rest components are

$$\text{spatial residual}=-2K+\lambda+\kappa\rho/2,\qquad
\text{time residual}=-\lambda+\kappa\rho/2.$$

`fieldResiduals_zero_iff` proves for arbitrary real `κ,ρ,λ,K` that both vanish
exactly when `K = λ` and `λ = κρ/2`. This is the two-component layer, not all ten
field equations on a manifold. `zero_lambda_incompatible_with_positive_dust`
uses both `0 < κ` and `0 < ρ`; positivity is essential for the physical branch.

`totalMass ρ R = ρ*(2π²)*R³`. `mass_forms` explicitly assumes `κ,ρ,R > 0`,
`K=1/R²`, `K=λ`, and `λ=κρ/2`, and proves the conjunction

$$M=\frac{4π²R}{κ},\qquad
M=π²\sqrt{\frac{32}{κ³ρ}},\qquad
M=\frac{4π²}{κ\sqrtλ}.$$

The first two expressions implement the printed mass forms together with the
definition above; the last is the separately identified lambda consequence.
The square-root branches use positivity rather than unrestricted real algebra.

### Plane waves: scalar calculus and finite coefficients, kept separate

For the source-speed specialization `planeWave a f x t = a*f(x-t)`, both `f` and
`f₁` have actual `HasDerivAt` hypotheses, with derivatives `f₁` and `f₂`
everywhere. `planeWave_vacuum` then proves `Dxx-Dtt=0`. This explicit derivative
form is the exact regularity assumption; it is not relabelled as a more general
`ContDiff` or Sobolev theorem.

The strengthening `planeWaveSpeed_vacuum_residual`, under the same hypotheses,
proves for `u=a*f(x-c*t)` the exact identity

$$u_{xx}-u_{tt}=(1-c²)a f_2(x-ct).$$

For the four-index finite amplitude, propagation is along coordinate `0` and
imaginary time is coordinate `3`. The real parameters `A,B` occur in the
transverse `2×2` spatial block with diagonal `(A,-A)` and off-diagonal `B`.
The theorems prove zero for all four residuals `a μ0 + I*a μ3` and zero spatial
trace. This matrix is a normalized transverse reconstruction, not a literal
transcription of the source's energy-free coordinate-wave coefficient table
(17)--(20). They do **not** prove a manifold wave equation, curvature
invariance, energy transport, or that every non-gauge wave has physical energy.

## Negative regression controls

These are proved values, not decorative warnings:

- curvature diagonal: `2`, not a dropped-factor `1`; source-sign `G`: `-2`;
- positive unit dust with zero lambda: residual `1/2`, not zero;
- speed `c=2`, amplitude one, profile `z²`: wave residual `-6 ≠ 0`;
- a pure longitudinal unit amplitude: harmonic residual `1`;
- a complex witness satisfies the actual `+I` residual, while changing to `-I`
  gives residual `2`;
- equal transverse diagonal amplitudes satisfy harmonic gauge but have spatial
  trace `2A`, so harmonic gauge alone is not tracelessness.

The receipt auditor requires the declaration names for these controls, so a
silent deletion causes a nonzero gate result.

## Cross-reference checks

1. **E4/source sign.** E4 writes the November source as
   `B = -κ(T - gT/2)`. E6's moved-to-left residual uses exactly the same sign;
   κ is not silently converted to modern `G`.
2. **E8 bracket order.** E8 keeps covariant `g` and separate inverse `h`, and
   uses the symmetric metric in equivalent Christoffel displays. E6 does not
   import or identify E8's state space; it proves the needed spherical symmetry
   locally and retains its own explicit `-δ` spatial inverse block.
3. **E9 curvature sign.** E9's equation (43), contracted in its first/fourth
   indices at zero connection, is
   `∑ρ[-∂ρ Γ μνρ + ∂ν Γ μρρ]`. This is `-standardRicciZero` in E6 and therefore
   equals E6's `einsteinG`. No cross-lane import or arbitrary-dimensional
   semantic identification is made.

## Primary sources and retained corrections

The controlling facsimiles and hashes are in `manifests/SOURCES.tsv`:

- 1917 cosmology, SPAW pp.142–152, Schilpp **107**, CPAE 6 Doc.43:
  `7ecf2268ff2976004877dc49b8e104c260f7235bb7ca8312ed356cae13189938`;
- 1918 *Prinzipielles*, Annalen pp.241–244, Schilpp **112**, CPAE 7 Doc.4:
  `1c2a257b5f074b11840ba3c7c9f036c024acdd85936296f54258ffb4225cdb34`;
- 1918 *Über Gravitationswellen*, SPAW pp.154–167, Schilpp **119**, CPAE 7 Doc.1:
  `717bb77809585e5c63bd8f287354a230885b65479b8c93a6e82b40a65e035eeb`.

The retained Schilpp bibliography text (SHA-256
`902245b4c9e36855d0cb2ea41cb775ce41f75418830c28e03e88f1e964dbd390`) confirms
112/119; **113 and 120 are different articles**. The two 1918 PDFs have no text
layer; OCR is navigation only and is not promoted over facsimile glyphs. The
accepted source-fidelity report remains at `.ultramath/smxs5s3ep/m6/REPORT.md`.
This lane does not alter or reinterpret E1, the 1905 denominator, any IQGT/UPG/
Yamagishi finding, or any publication identifier.

The exact de Sitter calculation supports a regular vacuum counterexample to a
universal reading of Einstein's tentative 1918 suggestion. The machine evidence
is the diagonal-chart component calculation named above; chart coverage and the
smooth global `R×S³` statement are not Lean results here.

## Exact unproved remainder

- second-jet extraction from the rational metric in Lean and a general metric /
  inverse / Christoffel development beyond the pole;
- the remaining covariant field components and any manifold/covariance theorem;
- a Lean de Sitter manifold construction and regularity proof;
- full tensor-field linearization, retarded potentials, pseudotensor balance,
  invariant physical-wave classification, and emission/absorption equations
  (22)–(30);
- a full `C²` predicate packaged as a manifold field hypothesis, and every
  analytic bridge beyond the explicit scalar `HasDerivAt` theorem;
- any whole-corpus or new priority claim.

No IQGT/QGT mapping is claimed by analogy to these calculations.
