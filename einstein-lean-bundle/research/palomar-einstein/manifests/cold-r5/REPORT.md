# P1 architecture / toolchain / dependency-DAG report

## Verified result

**The artifact-free integrated cold gate completed with exit status 0.** The
current root has 78 explicit Lean roots covering the corrected seed and all
fourteen mathematical directions. The aggregate imports 23 independent public,
historical, control and audit modules. Every one of the 78 topological results
has `preexistingOlean=false`. Every one of 546 registered `#print axioms`
commands is covered by a compiled report. Only
`{propext, Classical.choice, Quot.sound}` occurs.

This is a substantial finite-algebra, finite-coefficient, local-calculus and
bounded-corpus development. It is **not** a full formalization of GR, complete
Einstein corpus coverage, a smooth-manifold general-covariance proof, or an
externally certified Palomar result. The working standard remains provisional
and local.

Decisive receipts are preserved under

- `logs/cold-r5/` (123 driver/module/control receipt files), plus
  `logs/cold-r5-aggregate.log` and `logs/cold-r5-axiom-audit.log`;
- `manifests/cold-r5/` (source, DAG, declarations, builds, controls and the
  copy's `DELIVERABLES.sha256`, `PACKAGE_FILES.txt`, `RECEIPTS.sha256`).

The root `RECEIPTS.sha256` covers the final root-side closed receipts as well as
this cold evidence. The cold copy used 854 files and 243 restored evidence
payloads; its final package manifest and receipt hashes were regenerated after
copying this final report. Hashes are in the receipt files, not asserted from
memory in this prose.

## Exact environment and ownership

- Lean 4.35.0, compiler commit
  `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- Toolchain file exactly `leanprover/lean4:v4.35.0`.
- `/opt/mathlib` → `/opt/mathlib.4.35.0-56a005855ea1`, exact full HEAD
  `56a005855ea17e0b0958f73ec801ae140b0a1679`.
- All nine dependency checkout revisions are in `ENVIRONMENT.json`, which also
  says `externalPalomarCertification=false` and `networkMutationRequired=false`.

P1 owns the Lake configuration, shared historical-seed wrapper, DAG and
reproducibility scripts, root provenance and root logs. Each mathematical lane
retains its owner. P1 installed E12's final member artifacts byte-for-byte from
`.ultramath/smxszekzx/m12`; it did not rewrite their statements. The original
closed `smxs5s3ep` work, IQGT/UPG/Yamagishi material, attachments, audit and
results remain unedited. No commits, pushes, PRs, external messages or installs
were made.

The mirrored prior synthesis is intact: all 23 independent-build entries and all
50 files in its DELIVERABLES manifest verify read-only. The corrected E1 is
`13a27b6aafedc3752aa6a6a58594f9ce498ece44f127ea6d2630fdc0f36bbbf3`; the current
seed is `f8fb352df63a884e6072e5e011dfda9b3f6602b0283aee858054bc8bb1dd5946`.
The original 1905 p.906 facsimile retains cosine in the outer denominator; sine
is treated only as the Wikisource transcription variant. E6/bibliographic indexes
remain Schilpp 112 (Prinzipielles) and 119 (Gravitationswellen), with 113/120
different articles and CPAE 7.4/7.1 respectively.

## DAG and actual APIs

The source/DAG manifests (`manifests/sources.json`, `DAG.tsv`, and the cold
copies) record 78 unique roots with no unresolved imports or cycles. Nested
lanes have separate `srcDir` libraries; every imported project module is a root.
The short E2 module name `E2` is distinct from its `PalomarEinstein.E2`
namespace. The seed's `EinsteinSteps.Vec4` is not silently identified with E1's
new event types. GR wrappers use `g` for covariant and `h` for separately supplied
inverse data, with explicit inverse hypotheses. E1 remains `(+---)`, E5's real
and imaginary-time presentations stay separate, and the GR examples retain
`(-,-,-,+)` with zero-based time index 3 where stated.

Current meaningful production/audit layers include:

- E1 finite transverse-block Minkowski forms, normalized boosts/inverses/null
  cones, signed velocity addition/composition and cosine-denominator speeds;
- E2 finite threshold/mass-energy identities and real pre-Brownian moments with
  nondegenerate mobility/gradient/time guards;
- E3 first-order clock/exponential controls, real derivative/energy wrappers and
  explicit static diagonal metric/inverse/sign results;
- E4/E5 trace reversal dimension checks, exact perihelion remainders,
  symmetric/alternating rank controls and edition-aware Lawson/Fizeau algebra;
- E6 first extracted spherical metric jet, source-sign residual/mass relations,
  `C2` scalar-wave profiles and transverse/sign/factor controls;
- E7 nil-torsion elimination, two-sided rectangular inverses, Euclidean frame
  invariance and non-symmetric decomposition;
- E8 genuine `fderiv` Christoffel/covariant layers, local/global metricity,
  componentwise uniqueness and flat/polar fixtures;
- E9 literal (43)/(44), full determinant-dependent contraction, geometric
  symmetries and an actual polynomial/logarithmic `fderiv` fixture with
  adversarial countermodels;
- E10 the coordinator-recovered conditional conservation wrappers and nine
  controls, including full-Leibniz missing-inverse and zero-coupling fixtures;
- E11 literal residual/inverse conversions, genuine `HasDerivAt` and global
  coordinate-speed conservation, constant-metric integrated stationarity and
  truncated (67) sign/factor controls;
- E12 exact integer independence models, a genuine off-diagonal `fderiv`
  fixture, and an executable E9/E10 Ricci-sign interface obligation;
- E13 selected prior-art finite results plus a genuine two-dimensional
  parallel-transport conservation theorem and wrong-index/nonconstant fixtures;
- E14 bounded 16-row access arithmetic and bibliographic cross-index controls.

These declarations are not promoted into one analytic manifold API by mere
namespace integration.

## Build/replay mechanism and resource receipts

### Rejected Lake dependency approaches

The following remain failed logs, not accepted build instructions:

1. `initial-lake-build.log`: a bare local mathlib `require` materialized
   dependencies and a cache hook, then failed on read-only `/opt` (exit 1).
2. `initial-lake-build-local.log`: local path overrides still replayed upstream
   artifacts into read-only mathlib/ProofWidgets (exit 1).
3. `initial-lake-build-local-old.log`: `--old` did not prevent that replay
   (exit 1).

The supported adapter verifies all checkout revisions, reads the configured
`LEAN_PATH`, and exposes the actual installed `.olean` trees through 101 checked
top-level symlinks inside the project's own `.lake/build/lib/lean`. Two absent
optional roots (Cli and nested mathlib) are reported rather than replaced. Lake
compiles only integrated roots—there is no upstream `require`, fetch, update
hook, dependency version substitution, or write into `/opt`. This is explicitly
a VM-local prebuilt-dependency adapter, not a portable mathlib-source rebuild.
`allowNonModules=true` keeps frozen pre-module-system sources byte-identical.

### Actual cold gate

The decisive run used the exact copy commands in README and, from the new copy,
`./scripts/gate.sh --fresh`. The resource guard allowed no concurrent Lean at
start. The topological driver elaborated every root separately, using one Lake
child at a time with a 240 s per-module cap. Results:

- 78/78 successful module receipts, all explicitly fresh;
- 408.263 s sum of per-module driver wall times, while the outer R5 driver took
  453.637 s; largest recorded compiler maximum RSS 3,409,560 KiB (Audit.Axioms);
- required `lake build PalomarEinstein`: 77 Lake jobs, exit 0, 0.13 s replay,
  106,208 KiB max RSS;
- final axiom audit: 1,858 bracketed axiom reports and 128 axiom-free reports.
  Counts are `propext=1858`, `Classical.choice=1815`, and `Quot.sound=1818`.
  These are report occurrences, not a count of distinct mathematical theorems;
  all 546 registered declaration commands are covered;
- 128 closed P1 receipts verified in the cold copy, then mirrored with the
  source/DAG/build controls. The cold source package had 854 entries and the
  restored evidence set had 243 payloads.

Replaying the final aggregate is not represented as fresh elaboration: the fresh
work is independently evidenced by the 78 module receipts and their `false`
preexisting-artifact flags. No timeout was converted to a pass.

### Focused receipts and controls

The gate also independently rebuilt E1's seven modules and checked 28 permitted
axiom reports, rebuilt E10's five recovery modules and checked 17 unique audited
declarations, and ran E14's positive compile plus five decidably false cases.
All 16 mathematical Python controls passed, including exact gamma/composition,
perihelion coefficients, 81+81 metric/connection components, de Sitter/static
components, E10's 1,024 Bianchi equations, polar speed/inverse geometry, and
2D transport fixtures. E14's ten manifest mutations were rejected for the
intended semantic reasons. The frozen false-gamma, one-sided rectangular-frame
and unrestricted-RMS counterexamples also elaborated with permitted axioms.

Warnings were triaged, not globally disabled: ten exact historical E11 warnings
are pinned by source hash and full warning-block fingerprint. Their two unused
section instances, four unused simp arguments and four tactic-combinator reports
match the accepted lane receipt. Sixty warning occurrences in the consolidated
Lake replay log are only repeat occurrences of those ten blocks through
consumers. The frozen E15 controls have one exact deprecated-import warning and
two matching style warnings each, documented in `checks/LINTER_TRIAGE.md`; new
production wrappers are warning-free. Changed/additional/missing warnings fail.

## Build/check/cross-reference repairs actually made

A green cache did not hide source or integration defects. The process detected
and repaired, with failed logs retained:

- an after-build Fizeau source edit that invalidated an earlier hash;
- conflicting seed/event-type assumptions and the late generic `checks.Axioms`
  aggregate edge;
- imports appended after the root module docstring, rejected by Lean 4.35;
- stale lane/source hashes during E6 and E13 revisions;
- five cold-control scripts initially absent from the evidence mirror, identified
  by P15, and 25 further declared lane input payloads including E1's primary PDF;
- the early failed E10 Controls with `sorryAx`, quarantined until a real five-
  module coordinator recovery passed; no failed draft was promoted;
- executable metadata lost by `copyfile` (R1, status 126), corrected with
  `copy2`; an occupied resource slot (R2, status 75) left untouched;
- path-only E1 receipt failures (R3/R4), corrected by regenerating the actual
  focused build log and recording its true status instead of weakening it;
- a self-open hash-receipt log, fixed by excluding exactly the two hash-driver
  logs and regenerating the other closed receipts.

R5 is the first complete unified cold-gate zero exit. Earlier partial builds and
in-place stages are not misrepresented as that cold success.

## Historical/source-fidelity boundaries

The mirrored closed report and current ledgers preserve the source distinctions:
restored 3/4 versus literal 5/4 perihelion prefactor, full `R+S` in (44), literal
(53) versus modern four-dimensional trace reversal, symmetric versus alternating
rank-five arrays, literal geodesic capital-Gamma sign, E5 facsimile/transcription
and Lawson edition differences, and Schilpp/CPAE separation. E4/E5 raw SVG glyph
and edition-anchor checks passed. No source glyph is replaced by an OCR claim.

E14 remains exactly 14 complete + one pagination conflict + one revised
translation among 16 early-core rows, not whole-corpus coverage. Printed 4 Nov
p.786 is still missing; the retained PDF has eight pages ending at printed 785,
while metadata indicates 778–786/nine pages. PG #5001's Methuen-1920 catalogue
and edited/1921-reviewed HTML do not prove untouched first-1920 facsimile
equivalence. PG #30155's revised 1924 text still omits Appendix V.

## Exact unproved remainder and ownership limits

- General smooth-metric `C^2/C^3` atlas/regularity, covariant differentiation,
  full Riemann/curvature field extraction, normal-coordinate existence and the
  analytic second Bianchi theorem remain unestablished. E8/E9 finite or explicit
  fixture APIs are not silently instantiated to obtain them.
- E9's analytic bridge is restricted to its explicit two-dimensional polynomial/
  logarithmic fixture, including positive-determinant log data; it is not a 4D
  Lorentzian negative-determinant or arbitrary normal-coordinate proof.
  E9→E10 requires lower-index symmetry arguments, and E12 proves the separate
  Ricci sign obligation instead of hiding it.
- E6 has a real first `fderiv` extraction, but its general second metric jet and
  global de Sitter/static manifold conclusions remain symbolic coefficient checks,
  not a Lean manifold proof or quadrupole-energy result.
- E10 consumes explicit differential-Bianchi and inverse/Leibniz data; it does
  not derive them from a smooth metric or establish source (55). Member m10
  ended without a REPORT or accepted submission. The separate coordinator
  recovery is the integrated E10 now, not a fabricated acceptance of that member.
- E11 preserves squared coordinate speed under its explicit derivative,
  inverse, symmetry and affine-residual hypotheses. It does not prove general
  variable-metric `∫ds` stationarity, parameterization/non-null branches, weak-
  field asymptotics, coordinate covariance, or the physical free-particle
  postulate. Truncated (67) stays truncated.
- E7 remains finite Euclidean/rectangular algebra, not Lorentzian teleparallel or
  full unified-field field equations. E2 remains modern finite/pre-Brownian
  moments, not the jump-kernel PDE or electrodynamic bridge. E3 retains local,
  restricted-covariance and sign-difference caveats.
- E13 is only the selected prior-art/2D transport subset, not global priority
  attribution or arbitrary-dimensional conservation. No IQGT/UPG inference is
  made by analogy to these GR metrics.
- P15's assigned member ended without an accepted final synthesis. This P1
  cold gate is an actual reproducible integration receipt, not a claim that the
  abandoned P15 submission was accepted. P15's concrete package findings were
  nevertheless checked and repaired.

The strongest defensible statement is therefore exactly the compiled and
source-bounded finite/local development described above, with these analytic,
physical and corpus gaps visible rather than hidden by the cold build.
