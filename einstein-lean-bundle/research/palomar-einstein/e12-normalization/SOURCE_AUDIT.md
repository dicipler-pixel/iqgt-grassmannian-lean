# E12 source and convention audit

## Evidence actually reused

This lane does not claim a fresh whole-paper or whole-corpus reading. It reuses the
accepted E12 targeted source audit, rehashes its inputs, and checks the new formal
statements directly. The accepted baseline files are:

* `NormalizationCore.lean`, SHA-256
  `f6c6b85aae0890767412c8ce6479c057e213324976292fc64abaf6aee20e5d78`;
* `normalization_checks.py`, SHA-256
  `1da4ffb8794c9bdc6d4c2fb26f6e2fe9670fcd67b7cbeec770b5e76bb1b06543`;
* `SOURCE_AUDIT.md`, SHA-256
  `7940d76bc9c9b29c36b260aa67c9ee134dfd6111c683bbb6679b5e8711ada7e8`.

The controlling facsimile identified there is Einstein, *Die Grundlage der
allgemeinen Relativitätstheorie*, Annalen der Physik 354(7) (1916), 769–822,
54-page Zenodo scan, SHA-256
`a5e4c818602cfb73414abf33b1d6ce8dc77147202854f6be2c3ce587e65fe58d`.
The relevant accepted anchors are §4(1)/(3)/(4), pp. 777–778 (time fourth,
four-dimensional sums, `---+`), §9(21)/(23), pp. 791–792 (the `1/2` and raising
with inverse metric), §10(26)/(27), pp. 793–795 (covariant signs), and §12,
p. 799 (metricity for the constructed connection). No new facsimile-reading
claim is made here; broken OCR was not used as formula evidence.

`manifests/INPUTS.sha256` records all retained Lean inputs used in this review,
including the corrected seed `f8fb…5946`, corrected E1 `13a27…bf3`, and the
accepted E2/E7/E9/E10/E11 declarations. The three earlier E15 negative controls
are evidence for the regression requirements, not an API imposed by fiat.

## Index orders: an adapter is required

| Layer | Actual storage or declaration | Meaning |
|---|---|---|
| retained/new E12 | `Γ lam mu nu` | `Γ^lam_{mu nu}`, upper first |
| accepted E8 `christoffel g h x μ ν τ` | `Γ x μ ν τ` | `Γ^τ_{μν}`, lower-lower-upper |
| accepted E11 `upper h D μ ν τ` | returned component `(μ,ν,τ)` | same lower-lower-upper order |
| E9 `eq43 Γ dΓ ρ μ σ τ` | `Γ μ σ α` inside products | `Γ^α_{μσ}` |
| E10 curvature derivative | `D e a b c d` | `(∇_e R)_{abcd}`, all-covariant |

The new `upperFirstOfLowerLowerUpper`, its inverse, and
`metricResidualLowerLowerUpper` make the E12/E8/E11 permutation executable.
`torsionFree_reindex_iff` proves that the permutation preserves exactly the
appropriate lower-index symmetry. These are finite array permutations, not a
coordinate-transformation theorem.

Here `g` always denotes covariant data and `h` or `u` separate inverse data;
none of the countermodels assumes that reciprocal entries form an inverse.
E11's capital `einsteinConnection = -upper` is not renamed into the positive
Christoffel braces. E12's independent integer countermodels use Euclidean `I`
only as an invertible test metric, not as the GR spacetime signature.

## Newly isolated E9/E10 Ricci-sign boundary

Accepted E9 defines, literally,

```
sourceRicci h R μ ν = ∑ α, ∑ λ, h α λ * R λ μ ν α
```

while the undifferentiated form of accepted E10's `ricciDerivative` is

```
contractedRicci u R μ ν = ∑ a, ∑ c, u a c * R a μ c ν.
```

For `u` symmetric and `R` antisymmetric in its last pair,

```
sourceRicci u R μ ν = - contractedRicci u R μ ν.
```

The proof is just last-pair antisymmetry, interchange of the two finite sums,
renaming `(α,λ)` to `(λ,α)`, and inverse-metric symmetry. It uses neither first
pair antisymmetry nor pair symmetry. `ConventionControls.lean` formalizes this
general theorem and evaluates a nonzero `Fin 2` constant-curvature fixture:

```
R a b c d = δ_ac δ_bd - δ_ad δ_bc,  h = u = δ,
contractedRicci μ ν = δ_μν,          sourceRicci μ ν = -δ_μν.
```

Thus identifying both Ricci tensors while instantiating both modules with the
same all-covariant `R` is false already at `(μ,ν)=(0,0)`, where the values are
`-1` and `+1`. This is **not an allegation of an internal error in either lane**.
Each may retain its own convention. An E9→E10 integration wrapper must carry an
explicit sign (or a separately proved curvature conversion) and must not be
hidden by similar names. E10's scalar and Bianchi statements remain conditional
on their own `D` data and antisymmetry/Bianchi hypotheses.

## Signature separation retained

* 1905 E1 and the corrected seed use time-positive `(+---)`.
* The 1916 GR layers use time fourth and `(-,-,-,+)`; the integer interval
  witnesses evaluate to `-1` spatially and `+1` temporally.
* The oppositely signed expression is separately named and evaluates to `-1`
  temporally. It is not silently identified with `---+`.
* Current E5 uses real `(x,y,z,t)` form `x²+y²+z²-c²t²` and separately proves
  the complex imaginary-time identity. Its real-coordinate four-square is not
  called a definite spacetime metric.
* The off-diagonal fixture is Riemannian only on the stronger stated domain
  `|2x|<1`; nonvanishing determinant alone does not prove positive-definiteness.

## What the off-diagonal proof adds

For `x : Fin 2 → ℝ`, `metric x = [[1,2*x 0],[2*x 0,1]]`, the new file derives
all metric derivative components using `fderiv`, rather than supplying them as
an unchecked array. Under `det x = 1-4*(x 0)^2 ≠ 0`, it proves both inverse
matrix identities and the complete eight-component second-kind formula:

```
Γ^0_00 = -4*x 0/det x, Γ^1_00 = 2/det x, all other components = 0.
```

It also proves all eight covariant-metric residuals zero. At the origin the
inverse is the identity and the two `Γ^1_00` values are respectively `2` for
Einstein's halved formula and `4` for the deliberately unhalved control. This
closes the old lane's “SymPy only” gap for this concrete example; it does not
prove the arbitrary-dimensional theorem, which remains E8's separate scope.

## Exact historical and mathematical boundaries

The gamma, rectangular-frame, and unrestricted-RMS results refute earlier
**incorrect statements**, not the corrected named theories. The torsion models
show only that torsion-freeness and metric compatibility are independent for an
arbitrary coefficient array. They do not falsify the metric compatibility of
Einstein's constructed Christoffel connection. The fixture is a genuine finite
coordinate `fderiv` computation, not a smooth-manifold formalization.

No general covariance, curvature transformation, Bianchi derivation from a
smooth metric, matter conservation, full unified field theory, IQGT/UPG analogy,
whole-corpus coverage, or historical priority conclusion is made. E9's raw
`einsteinR`/`einsteinS` split is not relabelled as the whole modern Ricci tensor,
and no E9 coefficient hypothesis is claimed to be extracted from a normal
coordinate function by this lane.
