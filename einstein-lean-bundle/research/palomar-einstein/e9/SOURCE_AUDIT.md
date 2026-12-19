# E9 source and cross-reference audit

## Evidence status

This is a provisional local Palomar-style working audit, not external Palomar
certification. The closed swarm `smxs5s3ep` is evidence, not a replacement API
specification. Its three E9 source inputs were rehashed locally:

- `Curvature.lean`: `e545acf95634b0828c26cab7004be65810f4bd26385ec0c4e4150d50133a1ac1`.
- `CurvatureExamples.lean`: `feaba612ab5f5a6c47d5a24e18ad4b5f08779b38fb8a1661d71756c180b42f74`.
- `Axioms.lean`: `af8bbdabbc26cd716ff84d5919f067be199b1898e3dd987750bb496bad068a65`.

The actual prior files remain untouched in `.ultramath/smxs5s3ep/m9/`.
The integrated sources have new module/namespace paths, explicit linter
`omit` annotations, a shared finite `delta`, and new results. They are not
claimed to be byte-identical with those input hashes.

## Controlling text

Albert Einstein, “Die Grundlage der allgemeinen Relativitätstheorie,”
*Annalen der Physik*, series 4, volume 49 (=354), issue 7 (1916), 769–822,
DOI `10.1002/andp.19163540702`. The retained 54-page facsimile came from
Zenodo record `7113388`:

`https://zenodo.org/records/7113388`

Its locally rechecked SHA-256 is

`a5e4c818602cfb73414abf33b1d6ce8dc77147202854f6be2c3ce587e65fe58d`.

Targeted source locations are §12, printed pp. 800–801, equations (42)–(44),
and the following paragraph on unimodular coordinates. The retained Bose 1920
translation/Wikisource raw transcription (SHA-256
`1f405b95442d1a21babd7413268ebd5feea232bc486c0a27a397d8b0e61205c1`)
was used as a navigational cross-check, not as an edition-unmodified witness.
It expressly records editorial notation changes. No 1920 Lawson claim is used.

In this run I rehashed the facsimile and inspected its extracted pp. 800–801
text and the full retained transcription formulas. The scan's displayed
mathematics is not reliably represented by PDF text extraction; the old lane's
facsimile audit is therefore retained as evidence and no claim of a new blind
OCR glyph proof is made here.

## Exact (43) mapping

For `Γ μ σ ρ = {μσ \choose ρ}` and `dΓ μ σ ρ τ = ∂_τ Γ μ σ ρ`,
`Historical.eq43` encodes

$$
B^\rho{}_{\mu\sigma\tau}
=-\partial_\tau\Gamma^\rho_{\mu\sigma}
+\partial_\sigma\Gamma^\rho_{\mu\tau}
-\sum_\alpha\Gamma^\alpha_{\mu\sigma}\Gamma^\rho_{\alpha\tau}
+\sum_\alpha\Gamma^\alpha_{\mu\tau}\Gamma^\rho_{\alpha\sigma}.
$$

`contract43 Γ dΓ μ ν = ∑ρ, eq43 Γ dΓ ρ μ ν ρ` contracts the first and fourth
indices. No positive-definiteness or four-dimensional restriction occurs in the
finite component theorems. General dimension is finite `ι`; physical
four-dimensional tensor/covariance assertions are not thereby proved.

`normalRiemann H` is fully covariant, with `H a b i j = ∂_a∂_b g_ij`.
`lower_dGamma_normal` and `lower_eq43_normal` explicitly assume the raising
relation and the relevant inverse-matrix identity; connection vanishing is not
silently inferred from metric symmetry. Metric symmetry and commutation of
second derivatives are explicit where needed for first Bianchi/pair symmetry.

## Complete (44), not merely its (E) part

The retained definitions encode

$$
R^{(E)}_{\mu\nu}
=-\sum_\alpha d\Gamma\,\mu\,\nu\,\alpha\,\alpha
+\sum_{\alpha,\beta}\Gamma^\beta_{\mu\alpha}\Gamma^\alpha_{\nu\beta},
$$

$$
S_{\mu\nu}=Q_{\mu\nu}-\sum_\alpha\Gamma^\alpha_{\mu\nu}L_\alpha,
\qquad B_{\mu\nu}=R^{(E)}_{\mu\nu}+S_{\mu\nu}.
$$

Here `L α = ∂_α log √(-g)` and `Q μ ν = ∂_μ∂_ν log √(-g)`.
`eq44_contraction` assumes, precisely,

1. lower-index symmetry `Γ μ σ ρ = Γ σ μ ρ`;
2. `∑ρ Γ α ρ ρ = L α`;
3. `∑ρ dΓ μ ρ ρ ν = Q ν μ`;
4. `Q μ ν = Q ν μ`.

The countermodels in `Controls.lean` demonstrate that dropping (1), (2), or (4)
changes the claimed identity. They are coefficient countermodels, not proposed
physical anomalies. Smooth determinant data supply (4) analytically.
`einsteinS_eq_zero_of_unimodular` uses `L = Q = 0`; the source's special choice
`√(-g) = 1` is not applied globally. In particular `einsteinR` is not relabeled
as the whole general-coordinate Ricci contraction.

## Layer boundaries and the analytic fixture

The general theorems in `Historical/Curvature.lean` and `Geometry.lean` are
finite real coefficient algebra. They do not construct functions, normal
coordinates, coordinate transformations, or manifold connections.

`MetricJet.lean` strengthens only the explicit two-dimensional fixture. For

$$
g(x_0,x_1)=\operatorname{diag}(1,1+x_0^2),
$$

it uses genuine iterated `fderiv` in coordinate basis directions and proves
`secondCoordDeriv toyMetric x = toyH`. It also computes all first derivatives at
the origin and hence the vanishing first-kind Christoffel brackets there.
Its nonzero value is `normalRiemann ... 0 1 0 1 = -1`, with source-convention
scalar trace `2`. The signature of this fixture is positive/Euclidean: it is a
sign/index normalization test, not a Lorentzian spacetime example.

`DeterminantJet.lean` narrowly continues the same positive-determinant fixture
with `log √det g = (1/2) log(1+x₀²)`. It computes first derivative
`x₀/(1+x₀²)` and second derivative at the origin, recovering `toyL` and `toyQ`,
including `Q 0 0 = 1`. Thus the nonzero determinant contribution in the toy
`(0,0)` (44) split is checked independently of unimodular simplification.
The source's Lorentzian `-g` domain is not confused with this positive
Riemannian toy determinant.

Still coefficient-level in the fixture: `toyDGamma` is defined by raising the
second-metric jet at the normal point. The development does not yet construct
the full differentiated Levi–Civita connection field and identify its
`fderiv` with this array. This limitation is stated rather than hidden by the
word "analytic".

## Cross-lane index/sign audit

- **E8.** Its `EinsteinSteps.E8.coordDeriv` uses exactly the same `fderiv` basis
  formula as E9's specialized toy derivative. Generic `g` is covariant and `h`
  is separate inverse data in both lanes. E9 does not need to import E8 merely
  to restate this two-line definition, so there is no fragile cross-lane build
  edge.
- **E10.** Accepted E10 writes upper-first `C a b c = Γ^a_{b c}` and has
  `dC c a d b = ∂_c Γ^a_{d b}` in `curvatureJet`. Literal E9 has
  `∂_c Γ^a_{b d}`. After lower-index symmetry these are equal, and the full
  quadratic/sign pattern and Ricci contraction agree. An unconditional adapter
  for arbitrary affine arrays would be invalid; any E10 instantiation from E9
  must expose the symmetry premise. This is a boundary correction, not a claim
  that E10's independently defined `curvatureJet` is false.
- **E12.** Its retained core uses upper-first `Γ λ μ ν`, unlike E9's
  lower-lower-upper `Γ μ σ ρ`; the same explicit reorder is required.
- **E2/E1/E6.** No E1 gamma, Brownian, cosmology, or Schilpp declarations are
  imported into E9. The corrected E1 hash and Schilpp 112/119 bibliography are
  not modified by this lane.

## Unproved remainder

No existence theorem for normal coordinates; no arbitrary-metric second-jet
extraction; no full differentiated Levi–Civita connection-field bridge; no
tensor transformation/covariance proof; no smooth-manifold formulation; no
second Bianchi or contracted conservation deduction from merely the algebraic
first Bianchi identity; no converse flat-coordinate theorem; no physical
four-dimensional Lorentzian regularity proof; no whole-corpus or IQGT claim.
