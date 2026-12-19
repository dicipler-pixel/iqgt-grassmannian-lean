# E8 source and hypothesis map

Provisional local Palomar-style work, not an externally certified Palomar standard.

## Controlling sources and exact inherited anchors

The accepted controlling original is Einstein, *Die Grundlage der allgemeinen
Relativitätstheorie*, Annalen der Physik IV.49 (1916), 769–822. The complete
54-page scan retained in `.ultramath/smxs5s3ep/m8/sources/` has SHA-256
`a5e4c818602cfb73414abf33b1d6ce8dc77147202854f6be2c3ce587e65fe58d`.
The accepted scholarly CPAE vol. 6 Doc. 30 comparison has SHA-256
`4eed2062fb0bd56bbaa0e333f5d6904454e1f6138b27be10267da912b079b395`.
Those files and the accepted facsimile/transcription audit were read and left
untouched. The corrected Bose/Wikisource transcription remains an aid, not a
facsimile substituted for original glyph evidence.

| Journal anchor | Actual declaration | Encoded scope |
|---|---|---|
| p. 778, (4) | `EinsteinSteps.E8.einsteinMinkowski` / `minkowski_signature` | Constant `(-,-,-,+)` diagonal; zero-based time `3`. |
| p. 787, (16) | `christoffel_mul_metric`, `raise_lowered` | Finite inverse contraction, with explicit symmetry and inverse identities. |
| p. 791, (21) | `christoffelFirst` | Genuine `fderiv`, $1/2$, and order $D_\nu g_{\mu\sigma}+D_\mu g_{\nu\sigma}-D_\sigma g_{\mu\nu}$. |
| p. 792, (23) | `christoffel` | $\sum_\sigma h^{\tau\sigma}[\mu\nu,\sigma]$, `g` covariant and `h` inverse. |
| p. 793, (26) | `covariantCovector`, `covariant_covector_antisymm` | $\partial_\nu A_\mu-\{\mu\nu,\tau\}A_\tau$ and curl cancellation. |
| p. 795, (27) | `covariant02`, `covariant_metric_eq_zero` | Rank-two extension in order $\{\sigma\mu,\tau\}$, $\{\sigma\nu,\tau\}$. |
| p. 796, (33) | `christoffelFirst_pair` | Exact bracket-pair/metric-derivative coefficient. |
| p. 797, (36) | `covariant_covector_antisymm` | Antisymmetric extension equals ordinary curl under torsion-freeness. |
| p. 799, §12 opening | `covariant_metric_eq_zero` | Vanishing covariant derivative of the covariant fundamental tensor. |

The Koszul uniqueness proof is explicitly a **Lean strengthening**, not a claim
that Einstein prints that uniqueness argument verbatim. The local inverse-at-point
refinements, the general covariant inverse-metric theorem, and the modern polar
fixture are also Lean strengthenings, not newly attributed source equations.

## Exact hypotheses and layer boundaries

* Retained general bracket identities use arbitrary finite `Fin n` coordinates over
  `ℝ`. General identities need no signature, positive-definiteness, determinant
  formula, or differentiability premise. They compute with selected values of
  `fderiv`; this does not assert that a derivative exists.
* `covariant_metric_eq_zero_at` still assumes symmetry of `g` as a function.
  Symmetry only at the selected point would not justify derivative symmetry.
  Only the inverse and inverse symmetry are localized at that point.
* `coordDeriv_inverse_contract` assumes componentwise `DifferentiableAt` of `g`
  and `h` at `x`, together with $HG=I$ at every coordinate point, and uses the
  actual scalar product and finite-sum `fderiv` rules.
* `covariant_inverse_eq_zero` additionally assumes symmetry of $g,h$ and lower
  subscript symmetry of $\Gamma$ at `x`, and metric compatibility at that point.
  The derived opposite inverse $GH=I$ uses transposition and those symmetries.
  The Christoffel specialization uses global metric/inverse symmetry and inversion.
* The polar metric is $\operatorname{diag}(1,r^2)$ and `polarInvMetric` is
  $\operatorname{diag}(1,(r^2)^{-1})$. Inverse, raised angular coefficient, and
  polar metricity require `r ≠ 0`; `r > 0` is used only by the SymPy domain.
  This positive-signature fixture is separate from the 1916 flat signature example.

This is a finite-coordinate/genuine-local-calculus layer, not a Lean smooth
manifold proof. Current Mathlib does contain
`CovariantDerivative.IsLeviCivitaConnection` and its manifold uniqueness theorem;
no equivalence with this component API is claimed. General coordinate covariance,
curvature/Bianchi/conservation, geodesic variation, the manifold bridge, and the
Einstein field equations are outside this lane.

## Cross-reference with E11 and signature controls

E11's accepted `lower D` and `upper h D` match the E8 order after the explicit
pointwise identification $D_{\rho\mu\nu}=\partial_\rho g_{\mu\nu}$. Both use the
same $1/2$ and raise the third index with `h`. No inter-lane import or proof of
that jet-identification is silently supplied. E11's capital
`einsteinConnection = -upper` remains distinct from the Christoffel brace here.
E1's `(+---)` convention is not identified with this GR layer's `(-,-,-,+)`.

`manifests/COVERAGE.tsv` machine-links every row above and the focused negative
controls to an actual declaration in its current module. It is a bounded lane
ledger, not corpus coverage.
