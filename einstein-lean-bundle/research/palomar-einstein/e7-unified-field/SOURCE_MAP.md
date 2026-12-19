# E7 source-fidelity map and edition limits

This is a lane-local historical audit under the provisional Palomar-style working
standard, not an external Palomar certification and not a claim of whole-corpus
coverage. It records what the integrated declarations encode and what remains
outside them.

## Retained inputs actually read

- Accepted Lean source: `.ultramath/smxs5s3ep/m7/Lean/LaterUnified.lean`, SHA-256
  `d76dd560d20dc5203697e1bf896001f18754842db5277ed9bc0d8d4235db61db`.
- Accepted lane report: `.ultramath/smxs5s3ep/m7/REPORT.md`, SHA-256
  `ec3ea912fe03930e242a33bc0b8b996ee664248f82fa1566c9ac9cec9dfa34cd`.
- Accepted bounded inventory: `.ultramath/smxs5s3ep/m7/INVENTORY.tsv`, SHA-256
  `60152b067d3bd08fba49d7962d5aed71100883bb9446a55c5ce7ed492326c1a0`.
- Unzicker--Case complete unofficial translation TeX, `UFTall.tex`, SHA-256
  `d009e715d8ca3011a8c189aa38346efbe1bacf07ca8749182374c871ed8c68e7`.
- Einstein's 1950 Canadian Journal of Mathematics article, original PDF SHA-256
  `a06e8f756f3fe68f5a4f3053bb7feda1613d324b138306d2d1ea13bbfb7c96fa`,
  text layer SHA-256
  `ed8e1beb8a922a4c9f01cf2e996fb5ac2ff42febaa01dcb11841cdb7568d1ed3`.
- The retained 1930 German facsimile SHA-256 is
  `c459f94dcd384aedc6d2658e7a8655d1aab21087dde4acf528cf3a2154331d1e`.
  It informs the historical limitations; no new 1930 field-equation proof is
  claimed here.

The 1925/1928 mathematical text checked here is the unofficial translation, not
an original Academy offprint. The 1950 decomposition was checked against the
original English article. The accepted 35-row bibliography plus one edition note
is retained as evidence; its metadata-only rows are not promoted to full-text
coverage. Seven late Schilpp-numbering conflicts remain conflicts. These are the
class-B source/edition limitations of this lane, not defects hidden by a green
Lean build.

## 1925, sections 2--3

### Nil-torsion elimination

The translation's (11a) makes the unnormalized skew part symmetric in its first
pair while it remains antisymmetric in its last pair. Over `ℝ`, the six-step
permutation argument forces each entry to equal its negative and hence zero.
`eq_zero_of_symmFirstTwo_skewLast` states those properties for an arbitrary index
type and real array. `lastSkewPart_skewLast` uses exactly
`Gamma mu nu alpha - Gamma mu alpha nu`, without a factor `1/2`, and
`connection_symm_last_of_nil_torsion` concludes equality in the last two Gamma
indices. This is only the algebraic elimination step; the extra restriction
`phi_tau = 0`, independent-variation system, and field equations are not derived.

The `ZMod 2` constant-one fixture proves why the real scalar domain is not
decorational: there symmetry and antisymmetry are compatible with a nonzero
array. This fixture is not represented as a counterexample to the real theorem.

### First-order connection formula

The retained source (10b), with `G alpha mu nu` denoting the all-lower
representative of `Gamma^alpha_{mu nu}`, is encoded as

`dg mu nu alpha + G nu mu alpha + G mu alpha nu = 0`.

`connection_of_linearized_metric_compatibility` uses its three cyclic instances
and returns

`G alpha mu nu = -(dg alpha nu mu + dg mu alpha nu - dg nu mu alpha) / 2`.

No metric symmetry, metric invertibility, differentiability, or exact nonlinear
connection theorem is added. The `dg = 2`, `G = -1` scalar fixture satisfies the
encoded hypothesis and separates the correct negative sign and `1/2` from both
false conventions.

## 1928, sections 1--2

Coordinate indices are matrix rows and frame indices are columns. The exact
conventions are `H : Matrix mu a ℝ`, `J : Matrix mu a ℝ`,
`frameMetric J = J * J.transpose`, and `weitzenboeck H K = H * K.transpose`.
These agree with the translation's sums in (3), (7a), and the contravariant
metric formula. Constant rotation is `H' = H * D.transpose` and
`J' = J * D.transpose`; constancy after differentiation is encoded by also
rotating `K`, not by an unformalized derivative claim.

The two source inverse relations are separately `J * H.transpose = 1` (4) and
`J.transpose * H = 1` (5). The inverse-metric theorem deliberately requires
both. `dual_identity_left_rotateFrame` and `dual_identity_right_rotateFrame`
use the respective orthogonality identities `D.transpose * D = 1` and
`D * D.transpose = 1`. The metric and Weitzenboeck invariance results use the
first identity. The matrices are real and the local sets are Euclidean; no
Lorentz signature or imaginary-time equivalence is inferred.

New finite-index refinements expose both product orders and, only with an
explicit `mu ≃ a`, derive one dual identity from the other using current
Mathlib's `Matrix.mul_eq_one_comm_of_equiv`. The import
`Mathlib.LinearAlgebra.Matrix.SemiringInverse` supplies the existing real
stable-finiteness instance. No one-sided wrapper is offered for arbitrary
rectangular frames.

The two controls are exact countermodels:

- one row and two columns: `J = [1,0]`, `H = [1,1]`, so `J Hᵀ = [1]` but
  `(H Hᵀ)(J Jᵀ) = [2]`;
- two rows and one column: `J = H = [1,0]ᵀ`, so `Jᵀ H = [1]` but the `(1,1)`
  entry of `(J Jᵀ)(H Hᵀ)` is `0`, not `1`.

A scaling `D = [2]` sends the one-dimensional unit frame metric to `4`, so the
orthogonal hypotheses cannot be removed.

## 1950, section 2

The original article's (4), (5), and (9) use half-normalized symmetric and
antisymmetric parts and transposition-conjugate (Hermitian) wording. The Lean
results cover exactly this real array algebra, including uniqueness. The
off-diagonal fixture `A 0 1 = 2`, `A 1 0 = 4` checks the values `3`, `-1`, and
`+1` and therefore both half-normalization and transposed subtraction order.
No generalized covariant derivative, non-symmetric curvature tensor, contracted
Bianchi identity, variational argument, or side-condition justification is
claimed.

## Exact remaining mathematical and source gaps

1. The independent-variation derivation and extra 1925 restriction remain
   unformalized; the algebraic lemmas are not the 84/80 field system.
2. A signed Lorentzian or explicitly justified imaginary-time frame development
   remains absent, as do manifold differentiation and the full 1928/1930
   torsion, curvature, field equations, and compatibility arguments.
3. The 1950 decorated derivatives, generalized curvature, contracted Bianchi
   sequence, and variational comparison remain source-reported only.
4. Original Academy offprints, the unresolved late bibliography numbering, and
   metadata-only inventory rows retain the access/edition status documented in
   the accepted lane report. No new whole-corpus, physical-validity, IQGT, or
   unified-field completion claim is made.
