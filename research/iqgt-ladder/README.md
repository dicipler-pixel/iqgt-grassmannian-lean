# IQGT renewal — entry point and reproduction guide

## Status

All eight directions have been independently accepted. See
[final independent synthesis](audit/FINAL_SYNTHESIS.md). The common working
standard is careful scope: new local proofs, established literature and exact
counterexamples are kept separate. No global novelty, universal physical law,
complete-IQGT or full-GR claim is adopted.

## Read first

1. [The renewed IQGT paper](paper/iqgt-renewed.md) — the coherent manuscript:
   orthogonal projectors and the exact residual, spectral/oscillator moments,
   induced and actual moving layers, higher-order data, mixed support and the
   Einstein comparison.
2. [Source register](paper/SOURCES.md) — source versions, access boundaries,
   normalization decisions and the formal/ordinary/computational distinction.
3. [Framework outline](notes/FRAMING.md).
4. [Historical comparison](notes/history/COMPARISON.md) and
   [dated trajectory](notes/history/TRAJECTORY.md).
5. [Independent claim ledger](audit/CLAIM_LEDGER.md) and
   [reproducibility receipts](audit/REPRODUCIBILITY.md), from the adversarial
   lane.

## What the connection is—and is not

The shared thread is carrier repair, not one grand unified hypothesis:

- an intrinsic object is defined before a coordinate or eigenframe;
- a transport/conservation claim needs its continuation class;
- scalar moments, spectral gaps and frame data are extra information, not mere
  decorations of intrinsic QGT;
- Gram/metric rank loss is not automatically gap closing or a Chern wall;
- higher derivatives and scalar traces can lose information that a full matrix
  or connection retains;
- physical dissipation needs a declared bath/lag/population model, not a
  Fisher-curvature shortcut;
- Einstein's changing carriers are a structural analogy, not anticipation of
  projective quantum geometry or evidence for replacing spacetime physics.

The user's intended separation of projective IQGT from a unified spacetime is
preserved by those design rules.

## Substantive results in the synthesis

* Exact residual deficit and all saturation/orientation/zero cases in
  [core/CORE.md](core/CORE.md); abstract formal version in
  [core/Residual.lean](core/Residual.lean).
* Effective-gap staircase and scalar-curvature blindness in
  [moments/LADDER.md](moments/LADDER.md).
* Moving-layer defect and mixed/non-immersive wall countermodels in
  [layers/REPORT.md](layers/REPORT.md).
* Higher-array covariance, connection correction and unequal Stiefel patches in
  [higher-order/HIGHER_ORDER.md](higher-order/HIGHER_ORDER.md).
* Finite arithmetic, wall-exchange and negative controls in
  [calc/REPORT.md](calc/REPORT.md).
* Bounded five-paper primary ledger in [sources/LEDGER.md](sources/LEDGER.md).

## Reproduce

Run these from the project root. The checked environment is Lean 4.35.0 with
mathlib HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`; the prebuilt local
`LEAN_PATH` is preserved. Python is 3.12 with SymPy available; no network
mutation or external publication is needed.

```bash
python3 research/iqgt-ladder/moments/checks.py
python3 research/iqgt-ladder/core/core_residual_checks.py
python3 research/iqgt-ladder/layers/check_layers.py
python3 research/iqgt-ladder/higher-order/higher_order_checks.py
python3 research/iqgt-ladder/calc/exact_models.py
python3 research/iqgt-ladder/notes/history/check_separation.py
python3 research/iqgt-ladder/audit/independent_checks.py

# Abstract residual only; preserve inherited LEAN_PATH.
lean -j1 -o .scratch/iqgt-core-Residual.olean \
  research/iqgt-ladder/core/Residual.lean
```

The final exact-model run should report **109 exact assertions passed**. The
Lean source hash is
`4332ab20b5a9993306a9945234497f2e624be570e8519531120e945bf6dacad6`; its five
axiom reports should use only `propext`, `Classical.choice`, `Quot.sound`.
Additional proof receipts are under the individual lane and audit directories;
scripts and raw outputs are kept, not just copied by report filename.

For the bounded primary-source verification, use the member cache path that was
actually checked:

```bash
python3 research/iqgt-ladder/sources/verify_sources.py \
  --source-dir .ultramath/smxt2jomq/m7/.scratch/sources
```

## Deliberate non-closures

1. The full matrix/Frobenius/$J_\Pi$ Lean bridge, not merely its abstract
   real-inner-product residual theorem.
2. Infinite-layer topology and non-Abelian/flag connections: which of
   $\mathcal Q,F,G,A$ a future lift preserves.
3. A gapped nonzero-Chern **lattice** realization of det-$g$ nullity, with
   independent spectral/gap rank and degree/Chern certificates. The smooth
   sphere map in D2 is not substituted for this separate goal.
4. Global independence of metric/curvature from the extrinsic remainder after
   the Levi–Civita third-order correction. The current qutrit establishes a
   nonzero local remainder, not a global map pair.
5. Density-rank boundary compatibility and mixed SLD convention continuity.
6. Independently tabulated experimental spectra and a kill criterion for any
   chemical/time interpretation. Reported hydrogen fractions were not
   recomputed from the radial Hamiltonian.
7. The analytic/general-covariant/manifold GR remainder and whole-corpus
   physical validation. The finite Einstein integration is not a GR completion.

No commits, pushes, pull requests or publication actions were made as part of
this renewal. Older attachments and prior reports were not edited to rewrite
their conclusions.
