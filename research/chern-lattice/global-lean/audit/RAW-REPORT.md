# D8 independent global-extension statement/build audit

## Outcome at this audit checkpoint

The new work substantively extends the accepted finite Lean certificate in two
different models, but **does not yet establish either requested degree theorem
in the sources audited here**.

* **Elementary trigonometric model:** the globally normalized map and spectral
  projectors are genuine continuous objects on the actual quotient
  `(ℝ/2πℤ)²`, with separate universal-cover period-invariance theorems,
  physical gap `2*r ∈ [2,6]`, normalized gap `2`, and unique north fiber.
  Global real-analytic universal-cover formulas and the oriented north
  differential/rank are also proved. **Its degree one and Chern sign `C_s=-s`
  are not yet formal consequences.** The north-fiber and differential theorems
  must not be silently called a closed-degree proof.
* **Weierstrass elliptic model:** the actual Mathlib lattice-series `wp` is
  used. Correct reciprocal pole charts and global continuity, periodicity,
  matrix normalization, idempotence, Hermitianness, trace one, and normalized
  gap two are proved, including continuous descent of the selected projector
  to `ℂ ⧸ L.lattice`. **Valency/degree two, exact exclusion of all other
  critical points, and `C_s=-2s` are not established.** The global matrix
  results here are continuity certificates, not yet a complete manifold-smooth
  CP¹-line-bundle certificate.

Thus the full elliptic global periodicity/pole-projector portion is **proved**;
the full elliptic periodicity-plus-degree package is **not established in this
build**. The elementary global periodic projector is a genuine Lean theorem;
its degree is not one at this checkpoint.

## Main independently verified final artifacts

All paths below are under `.ultramath/smxt8mkwo/m8/`. Sources were frozen by
hash and compiled independently with Lean 4.35.0 and one `lean -j1` process at a
time. No accepted artifact was edited.

### Elementary final periodic model

`candidates/periodic-final/PeriodicModel.lean`

* SHA-256 `eb5f34581dcfb1ef719f697a5c0c3b65d96ce613be6263983ea49d704270b3df`.
* The copied verifier hash is
  `1bb0b6779b9a3278f5ae02e2486006ab42933f68fb17aa3f0dd43a5c05098522`.
* Actual copied `bash verify.sh` exit status: **0**. It verifies expected
  Mathlib HEAD, rebuilds the output module, and reports **70 public axiom
  reports**, all exactly `[propext, Classical.choice, Quot.sound]`.
* Raw evidence: `candidates/periodic-final-verify.log`,
  `candidates/periodic-final-status.txt`, and
  `candidates/periodic-final-input.sha256`.

Formal source fidelity includes definitional equalities to the accepted
mass-minus-one `d=(sin x,sin y,-1+cos x+cos y)` and to Mathlib's unary periodic
sine/cosine lifts. The map `sphereMap : Torus → UnitSphere` targets an exact
unit-norm subtype. Physical and normalized Hamiltonians are not conflated.
No degree or Chern premise occurs in any public declaration inspected.

### Analytic normalization and north differential

`candidates/GlobalDifferential.lean`, SHA-256
`e9306930e8782212e9931c17aa47c3b02af96a224793ba2053db6f1e2783f25b`,
was independently rebuilt. `GlobalDifferentialAudit.lean` prints key full
types and all 30 public axiom reports; all are allowed-only. Positive controls
prove the first north differential basis vector is `(1,0,0)` and
`radiusSq (π,π)=9`.

`candidates/ProjectorBridge.lean`, SHA-256
`a589a78bbff4123b63df876dca686c8ddf2c3270d27b57bd342300c32fc6fd32`,
was independently rebuilt against those frozen differential/core outputs. All
14 public results are allowed-only. It proves global real-analytic normalized
Pauli matrices/projectors on the universal cover and the accepted north
affine/homogeneous bridge. These are not quotient degree theorems.

### Elliptic global map and normalized projector

`candidates/EllipticGlobal.lean`, SHA-256
`3ab293494dcd156ebfacd4a2df7291a557e259bf5a21d91b01c175192caf9f33`,
was independently rebuilt. Its audit prints all 16 public axiom reports and
checks that the zero class maps to `∞`, not to a fictitious finite pole value.

`candidates/ProjectorGlobal.lean`, SHA-256
`211ee4ebed8e66b80e9e13edbdc93311b4a6bfa6cdd7411b4c93db2a2e061116`,
was independently rebuilt against that snapshot and the unchanged accepted
ChernProjector core
`98623b38a6dc45af6fde00e437876f6079ffc710af0cf4f8ac80f5387f3f3546`.
All 24 public theorem reports are allowed-only. The full-neighborhood pole
transition uses nonzero `wp` plus homogeneous scaling off the center and the
zero reciprocal at the center. The quotient-pole matrix control is exactly
`diag(0,1)`.

`candidates/EllipticTopology.lean`, SHA-256
`c9b8557646b8696ba7cbbe5441a1bbc4b72875200a8bc052559a6d425477da4f`,
adds compactness of the actual complex torus, connectedness of the lattice
complement, non-local-constancy, and analytic local left/right inverses when
`wp' z ≠ 0`. All five public reports are allowed-only. These are inputs to a
branched-cover proof, not a global zero/degree count.

Late additions were also independently rebuilt with exit status 0:
`RiemannSphere.lean` (`f0667cf820b1bdbd93f9f59f3e6bf445ed9958fc582fea236ab6e7dab8b6af49`)
proves an explicit inversion homeomorphism; `EllipticOpen.lean`
(`883d4f7c3074bec815f69900935ede34eb34892b4d60d37844f6314e1fdb001f`)
proves openness and surjectivity on the actual torus; and `EllipticFibers.lean`
(`6a14fcc2c0e6ba3fdf02744eb655c21fcd7000ff659199f053c05d7752a122b8`)
proves global evenness and a two-distinct-preimage **lower** bound away from
half-period values. Their principal axiom reports are allowed-only, and
`EllipticOpen-deps.sha256` records the frozen chain. This still gives no upper
valency bound or degree two.

### Signed-fiber degree framework

`candidates/SignedFiber.lean`, SHA-256
`a96947a05e230ddb9af181ed91ab821a44cb46850cefe865120fb4dd9ca4270c`,
proves locally constant signed fiber sums for an actual covering on a region,
with a locally constant supplied sign and compact Hausdorff source. Its
preconnected-subset constancy theorem is genuine and allowed-axiom clean.
The auxiliary identity-cover instantiation and exact one-sheet fiber sum pass.

**It is not yet a QWZ degree-one theorem.** The model-specific local
homeomorphism/covering, regular-set connectedness, and orientation-sign inputs
still must be produced formally. The source does not identify the integer with
Brouwer degree; that interpretation must also be justified, not renamed.

### Alternative integration route

`candidates/GlobalAlternative.lean`, SHA-256
`5d481e40dad342c29cc6aadc7bbd0fc09dc45aecb433cba55f58ba441488ea7e`,
proves a true improper plane integral of the stereographic target density is
`4π`. `candidates/QWZSolidAngleFinal.lean`, SHA-256
`90d474103092980e124da3b6ceefe9fb3e05246ae9a2fff9cf33627bcb2eb263`,
proves the exact QWZ oriented density from actual coordinate derivatives.
All printed reports in these final snapshots are allowed-only.

Neither evaluates the torus pullback double integral nor derives degree from
an oriented integral. The missing bridge remains explicit. An older failed
intermediate QWZ build is retained separately and is not counted as a pass.

## Statement-level warning specific to Mathlib `wp`

Mathlib's scalar `weierstrassP` is totalized and satisfies both `wp 0 = 0` and
meromorphic order `-2` at lattice points. Its finite value at a pole is a junk
convention. The formal counterexample `PoleStatementAudit.lean` proves
`proj (wp 0) 1 ≠ proj 1 0`, with allowed axioms only. Therefore a globally
periodic affine-only expression is not the accepted smooth pole-chart model.
The accepted ProjectorGlobal snapshot avoids exactly this trap.

## Completion matrix

| Requested item | Independently checked status |
|---|---|
| Elementary exact quotient-torus model and `2π` invariance everywhere | **Lean proved** in final 70-lemma candidate |
| Elementary global normalized projectors/physical and normalized gaps | **Lean proved** |
| Elementary unit-sphere map and unique north fiber | **Lean proved** |
| Elementary real-analytic universal-cover normalization and north oriented differential/rank | **Lean proved** |
| Elementary genuine closed degree one and Chern sign | **Not established in the audited sources** |
| Elliptic actual lattice-series `wp`, global periodicity and double pole | **Lean proved** |
| Elliptic reciprocal analytic pole chart and continuous normalized quotient projector | **Lean proved** |
| Elliptic three finite half-period derivative zeros and local inverses off critical set | **Lean proved** |
| Elliptic openness, surjectivity and two-preimage lower bound away from half-period values | **Lean proved; no upper count** |
| Elliptic exactly four critical points, global zero count and valency/degree two | **Not established** |
| Elliptic signed Chern number | **Not established** |
| Abstract covering signed-fiber constancy | **Lean proved, model instantiation still missing** |
| Target solid-angle `4π` and QWZ oriented density | **Lean proved, torus/degree bridge missing** |

## Environment and complete evidence

The full ledger, including earlier superseded snapshots and preserved failed
builds, is `AUDIT.md`. Candidate build logs carry actual commands, statuses,
`#print axioms`, and post-build source checks. Toolchain output in
`toolchain-revision.log` records Lean 4.35.0 and exact clean tracked Mathlib
revision `56a005855ea17e0b0958f73ec801ae140b0a1679`.
No new custom axioms, `sorry`, `admit`, `native_decide`, unsupported global
periodicity/degree hypotheses, or accepted-artifact edits are accepted by this
audit.
