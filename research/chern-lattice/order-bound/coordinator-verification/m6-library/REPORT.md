# D7 — installed-Mathlib audit and conditional order-count reduction

## Outcome and limits

This directory contains a clean, independently replayable Lean package for the
actual `PeriodPair.weierstrassP`. It proves local order facts, explicit
translated fundamental-cell geometry, and the exact arithmetic reduction from
a zero-minus-pole divisor sum to positive zero multiplicity two.

**It does not prove the missing global zero-minus-pole sum. Consequently it
does not, by itself, prove global valency at most two, exact valency two,
topological degree two, or a Chern number.** The final order-count theorem is
explicitly conditional. No contour integral or numerical calculation is
promoted to an analytic proof.

No earlier accepted source or report was edited. The six accepted first-stage
reports and the `degree/experiments/Regularity.member-draft.txt` history remain
untouched. This D7 package makes no Part II/Regularity repair claim.

## Compiled modules

| Module | Actual checked content |
|---|---|
| `LibraryProbe.lean` | Exact active signatures for Weierstrass, meromorphic orders/divisors, factorization, Jensen, rectangle/circle Cauchy formulas, fundamental domains, local inverses, and real Jacobian change of variables. It states no new order-count theorem. |
| `WeierstrassOrderFacts.lean` | Eight unconditional theorems for every `L : PeriodPair` and `a : ℂ`: global meromorphicity of `℘-a`, pole order `-2`, global order `≠⊤`, zero/nonzero order criteria off the lattice, positivity at zeros, divisor values, and finite support on compact sets. |
| `PeriodCell.lean` | The real basis induced by `L.latticeBasis`, half-open `periodCell`, arbitrary complex translates, compact closed parallelepipeds, additive fundamental-domain proofs, unique lattice representatives, uniqueness of every lattice coset representative in a translated cell, and periodic integral/integrability transport. |
| `OrderCountReduction.lean` | Positive/negative divisor-part arithmetic. Finite support is assumed directly, so half-open cells are not incorrectly required to be compact. The global sum-zero hypothesis is explicit. |
| `OrderCountOnCell.lean` | Finite divisor support on every translated cell via the compact translated parallelepiped, exactly one lattice point in every translated cell, and the conditional exact positive-multiplicity theorem. |
| `verify.sh` | Sequential `lean -j1 -o` rebuilds, environment/revision checks, prohibited-construct scans, axiom-log scan, and source/dependency hashes. |

The order type remains `WithTop ℤ`. Global `≠⊤` for `℘-a` is proved using
meromorphicity on the connected plane and the finite `-2` order at a lattice
point; it is not silently assumed. At non-lattice points,
`meromorphicOrderAt (℘-a) z = 0 ↔ ℘ z - a ≠ 0`, and every zero has positive
order. The lattice-point divisor proof also covers `a=0`, where the subtracted
constant itself has infinite order; the order comparison therefore still has
`-2 < ⊤`.

## Exact final conditional theorem

`OrderCountOnCell.lean` proves, for every `L`, `a`, and `c`:

```lean
theorem positive_divisor_sum_eq_two_on_translatedPeriodCell_of_divisor_sum_eq_zero
    (L : PeriodPair) (a : ℂ) (c : ℂ)
    (hsum : ∑ᶠ z, MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a)
      (translatedPeriodCell L c) z = 0) :
    ∑ᶠ z, (MeromorphicOn.divisor (fun w ↦ L.weierstrassP w - a)
      (translatedPeriodCell L c) z)⁺ = 2
```

All geometry in the reduction is unconditional. Every translated cell has
 exactly one lattice representative, not merely at most one. Its divisor has
finite support because it lies in a compact translated closed parallelepiped.
The unique negative divisor contribution is `-2`; off-lattice orders are
nonnegative. `posPart_sub_negPart`, finite-support `finsum` rewrites, and the
single negative term give the conclusion. Independently,
`eq_of_mem_translatedPeriodCell_of_sub_mem` proves that any two points of the
same translated cell whose difference is a period are equal; this is the
coset-injectivity input needed when applying a finite quotient-fiber theorem
to a literal cell.

The exactly remaining analytic obligation for this route is therefore:

> Prove the hypothesis `hsum`: the total meromorphic order of `℘-a`, including
> the single `-2` pole, is zero on the translated half-open fundamental cells
> required by the application. If it is proved only for boundary-regular
> translates, separately prove transfer to the other cells; arbitrary
> translation invariance of this sum is not proved here.

The package does not claim that a translated-cell argument principle, a good
translation avoiding finitely many bad boundary points, or interior-versus-
half-open-cell reconciliation has already been supplied.

## What the installed library does and does not supply

The active declarations were checked by Lean, not inferred from old API names.
The complete signatures are in `.check/LibraryProbe-build.log`.

* `meromorphicOrderAt_logDeriv_eq_neg_one` is a local result and requires the
  original order to be nonzero and not `⊤`;
  `meromorphicOrderAt_logDeriv_nonneg` handles order zero. Neither is a global
  contour-count formula.
* `MeromorphicOn.divisor_apply` uses `(meromorphicOrderAt f z).untop₀`.
  `MeromorphicOn.divisor_support_finite_of_subset` gives finite support from a
  compact superset. `MeromorphicOn.extract_zeros_poles` factors a meromorphic
  function after finite-order and finite-support proofs; it does not sum the
  divisor over a fundamental cell.
* `MeromorphicOn.circleAverage_log_norm` is Jensen's formula on a closed disk,
  with logarithmically weighted divisor terms and a trailing-coefficient term.
  `AnalyticOnNhd.sum_divisor_le` is a Jensen disk estimate. Neither is an
  unweighted translated-parallelogram argument principle.
* The `Complex.integral_boundary_rect_*` declarations are Cauchy–Goursat for
  functions continuous on a closed rectangle and complex differentiable under
  the stated interior hypotheses. They do not allow zeros/poles of `logDeriv`
  in the rectangle and do not evaluate its residues.
* `circleIntegral.integral_sub_inv_of_mem_ball` and
  `DiffContOnCl.two_pi_i_inv_smul_circleIntegral_sub_inv_smul` supply circle
  Cauchy inputs. They still require a separate meromorphic residue/count
  construction.
* `ZLattice.isAddFundamentalDomain`, `Module.Basis.parallelepiped`, and
  `IsAddFundamentalDomain.setIntegral_eq` are genuine global-domain APIs.
  This package instantiates them for `PeriodPair`. The volume-invariance and
  measurable-action instances are supplied explicitly through
  `L.lattice.toAddSubgroup`; they are not hidden assumptions.
* `AnalyticAt.analyticAt_localInverse` and the strict-inverse left/right laws
  are local. `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`
  requires `InjOn f s` and computes an absolute Jacobian change of variables;
  it is not a global mapping-degree or signed-fiber theorem.
* `PeriodPair.derivWeierstrassP_sq` is already proved for the genuine series.
  It can support an ODE approach, but the differential equation alone is not a
  global order-sum theorem. No analytic Weierstrass addition/difference or
  sigma-factorization theorem was found in the installed Weierstrass source.

Searches of the active `Mathlib/Analysis`, `Topology`, and `MeasureTheory`
sources found no ready-made torus/rectangle argument principle or global
cell-divisor sum. This is an inspected-source report, not a logical assertion
that no proof can be built. A center-averaged Jensen route also needs genuine
2D measurability/integrability, sum–integral interchange, and tiling arguments;
only interval/circle log-norm integrability declarations were found directly.
Those obligations are not discharged here.

## Independent source-fidelity review

The accepted `global-lean` sources were read before this package was written:
`STATUS.md`, all `elliptic/*.lean` and `elliptic/REPORT.md`,
`differential/GlobalDifferential.lean`, `periodic-model/PeriodicModel.lean`,
`degree/{README,GlobalDegree,SignedFiber,SphereGraph}.lean`, the original
Regularity draft, and `original-build-failure.log`. The new proofs use the same
library definition

```lean
PeriodPair.weierstrassP L z =
  ∑' l : L.lattice, (1 / (z - l)^2 - 1 / l^2)
```

and do not substitute an alternate elliptic function, use the scalar pole junk
value as a pole limit, assume surjectivity as a degree premise, or infer an
upper count from two preimages. No accepted artifact is a build dependency of
this standalone package.

## Reproduction and receipts

Environment: Lean `4.35.0`, Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679`, inherited `LEAN_PATH` with this
directory's `.check` prepended. No Mathlib rebuild is performed. All five Lean
commands run sequentially with `lean -j1 -o`.

From this directory:

```bash
mkdir -p .check
bash verify.sh 2>&1 | tee .check/verify-output.log
```

Last run: exit `0`, `library_audit_status=PASS`,
`prohibited_hole_or_custom_axiom_scan=PASS`, and `build_axiom_scan=PASS`.
Exact per-module commands, raw logs, statuses, and hashes are under `.check/`.
Every exported theorem's `#print axioms` report is exactly
`[propext, Classical.choice, Quot.sound]`; the probed library theorems have the
same report. There are non-fatal style linter warnings in `PeriodCell.lean`.
No `sorry`, `sorryAx`, `admit`, `native_decide`, custom axiom, or unsafe
semantic shortcut is used.

Current source hashes:

```text
438d07937e79c8b495d60637b7ed830ed74b4076b67a2aa67b905228af4ede60  WeierstrassOrderFacts.lean
6593cc717696188b3a0c908b23dd825ede3143cf203b58a17d96bf2170411760  PeriodCell.lean
eb498b50da1a05eacfae6fb9ab79ede03610c67a35e200147aafea7171fa571f  OrderCountReduction.lean
af28b4fa3438b09b9e552cc273c0b69eee1ea76321bc12f8fd4b6dc675108b35  OrderCountOnCell.lean
ddb15fc85df6023779f627eba6589b254f51698b695f0c145248e41599eeacaa  LibraryProbe.lean
a5892271518168c1f1f3e1a1cd65650fea5860e20ddf101dba520ad4de958669  verify.sh
```

Relevant dependency hashes, including Weierstrass
`9c4d9e0afc86a5d8f750aa8fd9b7b578897a1f7126b1f4de34faa504aad95dff`, are in
`.check/dependency-hashes.txt`. The report describes only the theorem scope
above; a successful compile is not treated as a substitute for the missing
global analytic argument.
