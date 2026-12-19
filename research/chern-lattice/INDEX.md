# Chern-lattice mathematics and Lean certificates

This is a separate research annex, not part of the existing
`IqgtGrassmannian` 94-theorem library or its Lean 4.34.1 badge. It adds a
two-band momentum-torus model, Weierstrass construction, continuous global
projectors, analytic local results and an independently checked finite-fiber
multiplicity theorem. It also retains ordinary mathematical proofs, source
provenance, rejected candidates, partial routes, compiler receipts and the
original failed Regularity drafts.

## Start with the current results

* [Focused certificate and complete summary](order-bound/proof.md)
* [Current phase catalogue](order-bound/PHASE-02-VALENCY.md)
* [Append-only ledger](order-bound/ledger.md) and [gate result](order-bound/checks/gate.txt)
* [Complete source/evidence manifest](order-bound/SHA256SUMS)
* [Remaining formal degree/Chern bridge](order-bound/OPEN-DEGREE-BRIDGE.md)

## Ordinary mathematics

[The main construction](proof.md), its [elementary model](model/TRIGONOMETRIC_QWZ.md),
[folded model](model/MODEL.md), [independent mathematical audit](audit/AUDIT.md)
and [artifact review](audit/ARTIFACT_REVIEW.md) are ordinary mathematical
arguments with exact computations. They are not presented as though the
entire global topological construction had already been checked by Lean.

The accepted ordinary results include the physical elementary gap `2|d|` in
`[2,6]`, degree one and `C_s=-s`; exact rank one at `(pi/2,pi/2)` with kernel
`∂x-∂y`; the Weierstrass degree-two normalized construction with gap two and
`C_s=-2s`; and its stronger scaled rank-one folded variant. A direct-sum
rank-two model is a simple extension, not an irreducible non-Abelian frame.

## Working Lean packages

The original [finite-matrix certificate](lean/) is separately scoped. The six
[accepted first-stage global extensions](global-lean/STATUS.md) prove the
actual elementary quotient, normalized continuity and derivative facts, and
actual Weierstrass global periodicity, pole charts, continuous normalized
projectors on the complex quotient, spectral identities, openness,
surjectivity and exact infinity fiber. Some reports in these historical
folders predate the later finite-fiber upper-count proof; do not read their
still-open lists as a statement about the completed newer phase.

The new [six-module valency package](order-bound/valency/) proves for every
`PeriodPair` and every finite target that every finite quotient-independent
collection of genuine fiber representatives has total `zeroMultiplicity` at
most two. Its `exists_exact_zeroMultiplicity_count` produces an exhaustive,
duplicate-free finite quotient-representative set whose total genuine
multiplicity is exactly two. Local constancy from a hypothetical order-three
zero, critical-order cap two, half-period classification, and punctured
pole-order comparison are formal steps rather than prose assumptions.
[Corrected Regularity](order-bound/differential/Regularity.lean) proves the
original `dot (N p) ((fderiv ℝ N p) v) = 0` unchanged.

Scope boundaries for [cell geometry](order-bound/library/), [local algebraic
regularity](order-bound/alternative/), [square-lattice guards](order-bound/computation/),
[regular-values-only topology](order-bound/topological/) and [partial contour
infrastructure](order-bound/argument-principle/) are intentionally separate.
The cell report's aggregate wording is corrected by its
[coordinator addendum](order-bound/library/AUDIT-ADDENDUM.md): 23 unconditional
order/cell reports and two explicitly conditional count reports.

## Verification environment and reproduction

The new global/order-bound sources were checked with:

```text
Lean 4.35.0, commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc
Mathlib commit 56a005855ea17e0b0958f73ec801ae140b0a1679
```

The repository's main `lean-toolchain` and Lake package remain v4.34.1.
Adding this directory does **not** change or replace the existing 94-theorem
CI target and its badge. Lake does not enumerate this annex, so the root badge
is not a claim about these new modules. Their own actual `lean -j1` receipts
are included. Rebuild them in a matching Lean 4.35.0/Mathlib environment with
the specified compiled Mathlib `lib/lean` directories on `LEAN_PATH`, including
output `.check` directories as listed in the individual reports. Never mix a
Mathlib cache built for an incompatible compiler version.

Each package has a `verify.sh`. Run each from **its own directory**, for example:

```sh
cd research/chern-lattice/order-bound/valency && bash verify.sh
cd ../differential && bash verify.sh
```

The six-module valency verifier resolves the repository's `global-lean/elliptic`
from its current project-relative location. The other packages list their
dependency versions, generated .olean files and path-local LEAN_PATH additions
in their reports. These regenerated outputs deliberately are not committed.

The retained third-party snapshots under `sources/cache/` are provenance
copies of public lecture notes and DLMF sources, not new results of this
project. Their authors, URLs, exact hashes, and source formalization scope
are listed in [`sources/LEDGER.md`](sources/LEDGER.md). Do not replace them by
future bytes without reviewing their differently labelled versions.

## What is still open

The exact finite Weierstrass count does not itself infer oriented manifold
mapping degree or the project's signed Chern integer. The formal conversion
from the actual normalized projector and finite/infinity charts to `C_s=-2s`,
and the corresponding elementary `C_s=-s` global topological degree, are
[remaining goals](order-bound/OPEN-DEGREE-BRIDGE.md). A continuous global
matrix family is not automatically a completed smooth vector-bundle
certificate. The alternative periodic averaging and critical topological
routes remain partial. The Einstein/Palomar material belongs to a different
line of work and is not included in this annex.
