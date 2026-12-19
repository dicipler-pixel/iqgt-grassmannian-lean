# Phase 02 — finite-target Weierstrass valency

## Status

**Accepted and independently replayed.** For every period pair and every
finite target, `sum_zeroMultiplicity_le_two` proves the requested finite
quotient-independent upper bound, and
`exists_exact_zeroMultiplicity_count` gives an exhaustive exact-two finite
representative system.

The main statements and all proof details are in `valency/`; the coordinator's
fresh receipt is `valency/coordinator-verify.log`. All 15 public theorem axiom
reports are exactly the three standard axioms. No contour hypothesis, target
cardinality premise, or square-lattice restriction appears.

This phase includes `dot_N_fderiv`'s earlier independent acceptance, not a new
change to that artifact. `PHASE-01-TANGENCY.md`'s historical "not integrated"
wording is retained because it was written before acceptance; its frozen
source and `verified-phase1/` are the actual accepted source and receipt.

The exact finite-fiber result, the separately accepted single infinity pole of
order two, and the older direct projector identities together do **not** get
renamed into a completed manifold-degree or Chern-class theorem. That bridge
is listed separately in `OPEN-DEGREE-BRIDGE.md`.

## Catalogue

| Artifact | Current result | Evidence |
|---|---|---|
| `differential/`, `verified-phase1/` | Corrected normalized tangency helper | Existing 21-report verifier; current source hashes checked |
| `valency/` | Finite-target multiplicity ≤ 2 and exhaustive exact sum 2 | `coordinator-verify.log`; six rebuilt modules, 15 reports |
| `alternative/` | Local cubic regularity and critical-value constraints | `coordinator-verification/m2-algebraic/coordinator-verify.log`, 10 reports |
| `computation/` | Local order guards, exact square-lattice identities, diagnostics | `coordinator-verify.log`, 14 reports, 41 exact/non-theorem checks |
| `library/` | Cell geometry and conditional divisor arithmetic | `coordinator-verification/m6-library/coordinator-verify.log` |
| `topological/` | Regular-value exact `Fin 2` fibers only | `coordinator-verify.log`, five modules, 33 reports |
| `argument-principle/` | Verified disk/local lemmas only; averaging unfinished | `coordinator-verify.log`, three modules, four reports |

The original m1, m2 and m7 packages remain in `.ultramath/smxtgmnim/`, as do
m3's development and m5's abandoned full-route files. Coordinator snapshots do
not overwrite their member receipts.
