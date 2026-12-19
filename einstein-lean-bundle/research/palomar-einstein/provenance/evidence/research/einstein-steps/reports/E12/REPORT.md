# E12 — normalization counterexamples and convention certificates

## Outcome and scope

Completed the registered counterexample direction. Exact two-dimensional examples prove
that torsion-freeness and metric compatibility are independent hypotheses. An independent
symbolic example catches the factor-of-two error in Christoffel’s first-kind formula.
The primary-text audit fixes Einstein’s 1916 `---+`, time-fourth convention and the
four-dimensional Greek summation in §4(3). It also derives, rather than merely quotes,
why the particular connection in (21)/(23) is symmetric and metric-compatible.

This is finite connection-coefficient algebra plus exact normalization checks, **not a
full GR formalization, corpus-coverage claim, or whole-artifact cross-lane review**.

## Delivered artifacts and SHA-256

Paths below are project-root-relative except for filenames local to this report.

| Artifact | SHA-256 |
|---|---|
| `.ultramath/smxs5s3ep/m12/NormalizationCore.lean` | `f6c6b85aae0890767412c8ce6479c057e213324976292fc64abaf6aee20e5d78` |
| `.ultramath/smxs5s3ep/m12/normalization_checks.py` | `1da4ffb8794c9bdc6d4c2fb26f6e2fe9670fcd67b7cbeec770b5e76bb1b06543` |
| `.ultramath/smxs5s3ep/m12/SOURCE_AUDIT.md` | `7940d76bc9c9b29c36b260aa67c9ee134dfd6111c683bbb6679b5e8711ada7e8` |
| `.ultramath/smxs5s3ep/m12/logs/normalization-core-final.log` | `953f8f44b25658393027244897cb822cbfd8f0f566310958996c4e16107857ca` |
| `.ultramath/smxs5s3ep/m12/logs/normalization-checks-final.log` | `0fb1ca8b586498ce9b3af50801d34488288b0ccc39315543e181a6d2f65696b1` |

The primary sources, editions, exact page/equation anchors, full-text status, access
holes, and source hashes are in `SOURCE_AUDIT.md`. The original 54-page German scan has
SHA-256 `a5e4c818602cfb73414abf33b1d6ce8dc77147202854f6be2c3ce587e65fe58d`.

## Strongest formally proved statements

Namespace: `EinsteinSteps.E12`. Indices are an explicit custom two-element type and
coefficients are integers; integer values embed exactly into any real-coefficient
connection. The identity metric is invertible and its coordinate derivative is zero.

1. `torsionFree_does_not_imply_metricCompatible`: there is `S` with all
   `S^λ_{μν}=S^λ_{νμ}` but a nonzero covariant-metric residual. The witness sets only
   `S^0_01=S^0_10=1`; direct computation gives `R_001=R_010=-1` and `R_100=-2`.
2. `metricCompatible_does_not_imply_torsionFree`: there is `C` with every covariant
   metric residual zero but nonzero torsion. The witness sets only `C^0_01=1` and
   `C^1_00=-1`; `C^0_01-C^0_10=1`.
3. The component lemmas behind these packaged statements are also proved:
   `torsionFreeNonmetric_torsionFree`, `torsionFreeNonmetric_not_metricCompatible`,
   `torsionedButMetric_metricCompatible`, and
   `torsionedButMetric_not_torsionFree`.
4. Exact off-diagonal arithmetic records `2[00;1]=2+2-0=4`, so the correct value is
   `2`, distinct from the unhalved value `4`.
5. Direct Kronecker sums give three in the spatial test and four in the spacetime test.
   `interval1916_spatial=-1`, `interval1916_time=1`, and the separately named opposite
   convention gives `intervalPlusMinus_time=-1`.

The two countermodels can be viewed as constant-coefficient smooth affine connections
on a chart. Lean proves the finite coefficient propositions; it does not encode the
smooth-chart interpretation.

## Independent mathematical check

For `g=[[1,2x],[2x,1]]`, `D=1-4x²`, and `|2x|<1`, the exact inverse is
`[[1/D,-2x/D],[-2x/D,1/D]]`; the metric is positive definite on this stated domain.
The derivation in `SOURCE_AUDIT.md` gives

`Γ^0_00=-4x/D`, `Γ^1_00=2/D`, all other second-kind coefficients zero.

In particular, `Γ^1_00(0)=2`; deleting Einstein’s `1/2` gives the wrong value `4`.
The Python script checks the inverse, all eight coefficients, all eight covariant-metric
residuals, both counterexamples exhaustively, and the origin values using exact SymPy
arithmetic. It printed `ALL ASSERTIONS PASSED`.

## Primary-text results

From Einstein, *Die Grundlage der allgemeinen Relativitätstheorie*, Annalen der Physik
354(7) (1916), 769–822, cross-read with CPAE vol. 6, Doc. 30 (Princeton, 1997):

- §4(1)/(4), original pp. 777–778: local line element and metric are
  `-dX₁²-dX₂²-dX₃²+dX₄²` and `diag(-1,-1,-1,+1)`, with time fourth.
- §4(3), p. 778: the metric sum explicitly has `4×4` terms. Thus the read text does
  not support imposing a blanket spatial-only Greek range here.
- §9(21), p. 791, and §9(23), p. 792: first-kind symbol with `1/2`, then contraction
  with inverse metric. The upper `g^{τα}` is inverse metric; lower `g_{μν}` is metric.
- §10(27), p. 795: two negative connection terms in the rank-two covariant derivative.
- §12, p. 799: identical vanishing of the metric extension is asserted after this
  construction, not for an arbitrary affine connection.

`SOURCE_AUDIT.md` reproduces the last assertion:

`(∇_σg)_{μν}=∂_σg_{μν}-[σμ;ν]-[σν;μ]=0`

by expanding (21) and using metric symmetry. Both kinds are symmetric in `μ,ν` by the
same formula. No relevant sign or algebra error in Einstein’s printed steps was found.
The counterexamples delimit hypotheses; they do not “refute” the 1916 construction.

### Access holes

The old Princeton `/vol6-trans/158` and `/vol6-doc/158` URLs redirect to a database
product page and were not treated as full text. A different Archive download endpoint
(`einstein_relativity`) returned HTTP 403; no bypass was attempted. The separately
indexed public `EinsteinGRelativity1916` stream and the complete Zenodo original were
accessible. Details and hashes are in `SOURCE_AUDIT.md`.

## Verification actually run

From `.ultramath/smxs5s3ep/m12/`:

```bash
lean --version
lean NormalizationCore.lean
python3 normalization_checks.py
```

- Toolchain: **Lean 4.35.0**, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- Final compile exit status: 0. Final Python exit status: 0.
- Logs: `logs/normalization-core-final.log` and
  `logs/normalization-checks-final.log`.
- The six connection-independence theorems report only `[propext]`.
  `offDiagonal_twice_first_kind`, `offDiagonal_missing_half`,
  `offDiagonal_values_distinct`, `spacetime_delta_trace`, and `interval1916_time`
  report no axioms. All reported dependencies lie in the permitted set.
- A token audit found no `sorry`, `native_decide`, `axiom`, or `admit` in the Lean file;
  see `logs/forbidden-constructs.log`. There are no custom axioms.
- An earlier broad-Mathlib prototype timed out under concurrent VM memory pressure and
  was removed, not represented as a successful build. The delivered file imports only
  `Init.Data.Int` and was freshly recompiled after that replacement.

## Exact limits / missing statements

- The general smooth theorem that every nondegenerate symmetric metric’s Christoffel
  connection (21)/(23) is torsion-free and metric-compatible is manually derived but
  **not formalized in arbitrary finite dimension**.
- The off-diagonal inverse and all-residual certificate is formalized by executable
  SymPy, not by Lean. Lean contains the exact integer normalization arithmetic and the
  independent coefficient countermodels.
- No manifold transformation law, Riemann/Ricci curvature, Bianchi identity,
  conservation law, or geodesic theorem is claimed.
- Full-text reading for this lane was targeted to the relevant §§3–12, not a complete
  Einstein bibliography. No novelty or priority conclusion is made.

## Full-text used split

- **Lean/proof strengthening:** original 1916 §§4, 9, 10, 12 and corresponding CPAE full
  text supplied the formulas behind the exact countermodels and sign/index checks.
- **Prior-art narrowing:** those same full texts restrict the meaning of Einstein’s
  metric-compatibility assertion to his constructed Christoffel connection. No further
  attribution or anticipation ranking is asserted.
