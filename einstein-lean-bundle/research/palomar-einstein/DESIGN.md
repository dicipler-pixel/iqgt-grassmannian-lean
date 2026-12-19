# Integrated architecture and ownership

This is a **provisional local Palomar-style working standard**, not an externally
certified Palomar manifest. No upstream Palomar repository or pin is asserted.

## Pins

- Lean toolchain: `leanprover/lean4:v4.35.0`; active compiler commit
  `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- Mathlib: local path `/opt/mathlib`, resolved checkout
  `/opt/mathlib.4.35.0-56a005855ea1`, full HEAD
  `56a005855ea17e0b0958f73ec801ae140b0a1679`.
- The dependency is read-only and prebuilt. No `lake update`, network fetch, cache
  download, or dependency version substitution is part of the build.

## DAG and ownership

`Mathlib` is upstream of every mathematical module. The initial chain is

```
Mathlib.Analysis.Real.Sqrt + tactics
  -> Historical.Seed.Electrodynamics (byte-identical retained source)
  -> PalomarEinstein.HistoricalSeed (hypothesis-preserving public wrappers)
  -> PalomarEinstein (thin aggregate)
  -> Audit.Axioms (audit consumer; not imported by the library root)
```

Each mathematical lane owns only its lane-specific directory below this project.
P1 owns this root configuration, `PalomarEinstein.lean`, `Historical/`,
`PalomarEinstein/HistoricalSeed.lean`, `Audit/`, `scripts/`, `manifests/`,
`provenance/`, `DESIGN.md`, and root logs. Lane modules must use valid Lean module
paths, the declaration namespace `PalomarEinstein.E<n>...`, and report their exact
path and imports. P1 will add each module as an explicit root before importing it
from the aggregate. A lane may consume another lane only after recording the edge
here; no import cycles or mutual aggregate dependencies are allowed.

The seed and E1 use different event declarations (`EinsteinSteps.Vec4` versus
`EinsteinSteps.E1.Vec4` in the retained baseline). Integration must not silently
identify them. Generic `g` = covariant and `h` = separate contravariant inverse data,
with Einstein's 1916 time index `3` and signature `(-,-,-,+)`, is the GR-layer
convention; E1 remains `(+---)`. E5's real form and imaginary-time convention remain
separate. These are documentation conventions, not proofs of equivalence.

## Source and build distinction

Frozen historical sources can remain byte-identical while public wrappers expose
meaningful declaration names. A build receipt establishes elaboration and axiom use,
not source fidelity or physical completeness. Lane wrappers must label their layer:
finite algebra, finite coefficient identities, genuine local calculus, or a proved
geometric consequence. Unproved smooth-manifold, covariance, asymptotic, and corpus
bridges remain explicit in the final report.


## Integrated lane libraries (current)

- `E4E5Historical`, `srcDir=e4-e5-historical`: Mathlib → E4.Contraction →
  E4.TraceReversal → E4.DimensionControls; independent E4.Perihelion and
  E4.FoundationCorrections; E5.Lorentz → Measurements → Fizeau → Conventions →
  AppendixControls. The E4/E5 umbrellas are consumers of those independent chains.
- `E7UnifiedField`, `srcDir=e7-unified-field`: Mathlib → E7.LaterUnified → E7;
  E7.LaterUnified → E7.Controls (a negative-control/audit consumer).
- `PalomarEinstein`: imports HistoricalSeed, E4, E5, E7, and E7.Controls. Controls
  are compiled, not silently omitted from the integrated target.

All three source libraries have `allowNonModules=true` for the same deliberate
legacy-source reason. No E4/E5/E7 declaration consumes another lane's metric or event
type. The final generated `manifests/DAG.tsv`, not this prose list alone, is checked
against actual imports.


## Second integration batch

- `E1Boosts` (`srcDir=e1`): E1.Minkowski is the finite transverse/block foundation;
  Kinematics and Velocity consume it; Historical preserves the corrected retained API;
  Controls and Audit are consumers of the umbrella. The aggregate imports Audit too.
- `E11Geodesics` (`srcDir=.`, central lane-owned E11 tree): Historical.Geodesics →
  ConservedSpeed → E11; Historical.Geodesics → Controls, with both public and control
  modules imported by the aggregate.
- `E13PriorArt` (`srcDir=e13`): separate Historical.E13 sources feed E13.PriorArt;
  Historical.E13.ParallelTransport feeds E13.Transport; Transport feeds Controls; all
  three feed the E13 umbrella.
- `E14Corpus` (`srcDir=e14-corpus`): no-import bounded CorpusInventory → E14 umbrella.
  Its 16-row access arithmetic is not whole-corpus coverage.

The second batch is compiled in bounded module groups before the final umbrella pass;
Lake roots describe source ownership, not permission for arbitrary parallel cold builds.


## Third integration batch

- `E2EarlyPapers` (`srcDir=e2`) uses the actual module names `E2`, `E2.Foundations`,
  the three `E2.Historical` modules, `E2.Integrated`, and `E2.Controls`; their
  declarations, unlike the module names, are under `PalomarEinstein.E2`.
- `E6Cosmology` (`srcDir=e6`) is the single finite/local module
  PalomarEinstein.E6.Cosmology, including its sign/factor controls. It is not a
  manifold or de Sitter Lean proof.
- `E8TensorCore` (`srcDir=.`): Historical.TensorCore feeds TensorCore and InverseMetric;
  TensorCore feeds Polar; TensorCore/InverseMetric/Polar feed the public E8 wrapper.
  Controls and Audit are test-only consumers explicitly imported by the aggregate.

E9 ↔ E10 boundary (from independent E9 review): E10 curvatureJet and E9 eq43
cannot be identified for arbitrary affine arrays. The required lower Christoffel
symmetry C a b d = C a d b (and the analogous reordered slot) must be a premise;
E6's standardRicciZero has the opposite sign to E9's source contraction. No adapter
silently changing these orders/signs is admitted.

P10 status: its current-swarm owner abandoned before producing a complete accepted
lane. This does not erase the prior accepted E10 source, whose symbolic Bianchi check
passes, but no strengthened current-swarm E10 lane is claimed by this root manifest.


## E3 and frozen E10

`E3EquivalenceEntwurf` (`srcDir=e3`) keeps independent Clock, Metric, and Dynamics
historical modules below Integrated and E3. Controls and the generated `checks.Axioms` are test consumers. The aggregate
imports public E3 and Controls directly; the separate `checks.Axioms` is built as
an independent topological audit root rather than imported through a generic
`checks` module path. The 1907 first-order and 1913
restricted-covariance limits remain source-fidelity constraints.

`E10Conservation` (`srcDir=e10`) initially used the frozen baseline while the
early coordinator Controls failed and were quarantined. The completed coordinator
recovery now supersedes that temporary boundary: Historical.Conservation is still
byte-identical to accepted `a0da85…c53`; the public export, umbrella, nine controls
and audit compile with current hashes and no warnings. The retired P1 aliases are
archived in m1, not presented as the current API. The original m10 member has no
REPORT and remains unaccepted; this separate recovery claims only conditional
finite component results, never analytic Bianchi/source-(55) completion.


## E9

`E9Curvature` (`srcDir=e9`) contains all eight checked modules:
Historical.Curvature → Historical.CurvatureExamples → MetricJet → DeterminantJet;
Historical.Curvature → Geometry; Geometry + Historical.Examples → Controls;
Geometry + MetricJet + DeterminantJet → E9; Controls + DeterminantJet → Axioms.
The aggregate imports the production E9 umbrella and its separate Axioms consumer.
The analytic improvement is restricted to the explicit polynomial/logarithmic fixture.
No general normal-coordinate existence, full field extraction, manifold Bianchi,
covariance, or source (55) consequence is inferred.


## E12

`E12Normalization` (`srcDir=e12-normalization`) mirrors the five final member
sources byte-for-byte from `.ultramath/smxszekzx/m12`, whose member-local focused
receipts and DELIVERABLES passed. P1 performed the installation, not a statement
rewrite: current source hashes remain 11f236c…64, 7330ab3…52, 055df8…30,
9d8a53…92, and umbrella 5dce17…49. RegressionControls has a one-way dependency on
P1's existing HistoricalSeed; there is no E8 import or cycle. The new E9/E10
Ricci sign theorem remains an interface obligation, not a full adapter.
