# P2 / E1 report: finite Minkowski blocks and 1905 boost kinematics

## Outcome

Built and checked a new integrated E1 lane under
`research/palomar-einstein/e1/`. This is a **provisional local Palomar-style
working development**, not an externally certified Palomar project. P1 owns the
root configuration; I did not edit the root manifest, aggregate, dependency
scripts, or any other lane.

The lane preserves all 36 declaration names in the corrected accepted E1 source
under the new prefix `PalomarEinstein.E1`, separates the finite algebraic
foundation from historical wrappers, and adds genuinely new Lean proofs of:

- arbitrary finite transverse-block Minkowski form invariance and inversion;
- the parallel-boost composition law, including the gamma compatibility identity;
- signed velocity associativity and inverse addition;
- the unsigned square-root speed formula with explicit `D > 0`, `N ≥ 0` input,
  plus its derivation on the signed sublight domain `|v|<1`, `|w|<1`;
- strict general-angle sublight closure from `D²-N=(1-v²)(1-w²)`;
- the scale-sign disjunction `φ=±1`, leaving positive orientation as a separate choice;
- focused counterexamples to dropped domain, normalization, denominator and
  facsimile/transcription conventions.

The successful focused build uses Lean 4.35.0 and exact Mathlib HEAD
`56a005855ea17e0b0958f73ec801ae140b0a1679`, exits 0 with no warnings, and prints
only `{propext, Classical.choice, Quot.sound}` for all 28 audited declarations.
There is no `sorry`, `sorryAx`, `native_decide`, `admit`, or custom axiom.

## Ownership and files

Lane-owned source modules:

- `PalomarEinstein/E1/Minkowski.lean`: finite `(1+1+n)` real block;
- `PalomarEinstein/E1/Kinematics.lean`: corrected `Vec4`, gamma, boost, interval,
  null cone, simultaneity, inverse and moving-clock API;
- `PalomarEinstein/E1/Velocity.lean`: signed collinear addition and boost composition;
- `PalomarEinstein/E1/Historical.lean`: two-dimensional speed, source-scale sign,
  facsimile/transcription semantics;
- `PalomarEinstein/E1/Controls.lean`: negative regression controls;
- `PalomarEinstein/E1.lean`: thin umbrella;
- `PalomarEinstein/E1/Audit.lean`: 28 `#print axioms` checks, not imported by the
  mathematical umbrella.

The local DAG is linear after the foundation:

```
Minkowski -> Kinematics -> Velocity -> Historical -> Controls -> E1
                                                                      \
                                                               Audit (audit consumer)
```

More precisely, `Audit` imports `E1`; it is not part of the umbrella. There are no
cross-lane mathematical imports and no circular imports. P1 registered source
root `e1` as `E1Boosts` and added the E1 imports to the root aggregate.

Scripts and machine-readable evidence are in `scripts/`, `logs/`, and `manifests/`.
`INPUTS.sha256` covers the actual retained inputs; `BASELINE_COVERAGE.json` maps
all 36 old local names to new fully qualified names; `PUBLIC_RESULTS.tsv` records
new declaration hypotheses and honest scope. Coverage compares declaration names,
not source fidelity automatically; the statement/source audit below is separate.

## Exact input provenance

The corrected accepted E1 source now present at
`research/einstein-steps/Lean/e1-m1/E1.lean` has SHA-256

```
13a27b6aafedc3752aa6a6a58594f9ce498ece44f127ea6d2630fdc0f36bbbf3
```

and the current repaired seed `research/einstein-steps/Lean/Electrodynamics.lean`
has SHA-256

```
f8fb352df63a884e6072e5e011dfda9b3f6602b0283aee858054bc8bb1dd5946
```

The retained independent symbolic verifier has SHA-256
`ce9146d6b03a9b3675489a84de13189a52ca7467adbb54200af080322d33901b`;
the lane copy is byte-identical. The complete current input hashes, including the
previous reports and final independent E1 build log, are in `manifests/INPUTS.sha256`
and are rechecked by `scripts/check_receipts.py`.

Primary evidence actually preserved and rehashed:

- original 1905 PDF SHA-256
  `5b368b416cd283e0995e6385fba3dbc45494585143ffd4a361f05b3e3a06d4ad`;
- accepted facsimile p.906 render SHA-256
  `880f766d23ae239dbb85d5cc8472631bd055759b50c83d92e9fdd0aef71f6ea8`;
- proofread Wikisource HTML SHA-256
  `1c0a1683cfc3dd8ca991fbfdf6ecb997cd321f22a73a330f18556ec5a89d0098`;
- raw p.906 transcription SHA-256
  `cb919ae0c774e1f055dfc1a2968ff40869efb25f59277682bb7d18877deaa657`.

I directly rechecked the retained raw transcription text: its outer denominator
contains `sin alpha`. Its numerator still contains the `cos alpha` and `sin alpha`
terms encoded by `speedNumerator`. The accepted facsimile-audit certificate and
render are retained as evidence; I do not claim a fresh OCR or visual certification
beyond that retained render evidence.

## Mathematical statements and hypotheses

### Reusable finite layer

`Minkowski.Event n` consists of a real time coordinate, one longitudinal real
coordinate, and `Fin n → ℝ` transverse coordinates. Its form is

```
time(a)time(b) - longitudinal(a)longitudinal(b)
  - sum_i transverse(a,i)transverse(b,i).
```

`Minkowski.boostWith_form` assumes exactly `g²(1-v²)=1` and proves full bilinear
invariance, with every transverse sum cancelling. `boostWith_inverse` uses the same
normalization and proves equal-scale opposite boosts cancel. The interval and null
cone wrappers are diagonal consequences. `form_timeUnit`, `form_longitudinalUnit`
and `form_transverseUnit` compute the explicit `+1,-1,-1` coordinate signs. These
are finite coordinate-sign checks, not a Sylvester law or manifold-signature proof.
No differentiability, invertibility or regularity hypothesis is hidden in this pure
finite algebra layer.

The E1 `boostWith_minkowski` proof actually invokes this foundation through the
`toEvent` embedding and `Fin.sum_univ_two`; the shared theorem is not unused
scaffolding. E1 remains `(+---)`, explicitly distinct from the GR lanes' `(-,-,-,+)`.
No h/g or tensor-index identification is made.

### Corrected gamma and boost domain

`Admissible v := |v| < 1` is signed, not silently one-sided. `gamma_sq_mul` proves
`γ(v)²(1-v²)=1` only there. `seed_gamma_identity_refuted` additionally requires
`v≠0`, preserving the correction of the false seed identity. A superluminal
control at `v=2` proves unrestricted normalization false under Lean's explicitly
totalized real square root/division. No physical interpretation is assigned to that
totalization outside the domain.

`boostX_minkowski`, interval and null-cone theorems require `Admissible v`.
Simultaneity additionally requires `v≠0` and `a.x≠b.x`; the moving-origin clock
identity uses `x=v*t`. The new composition theorem `boostX_comp` requires both
input boosts admissible. Its proof first obtains positive denominator and square-root
identities, then

```
γ(addVelocity v w) = γ(v)γ(w)(1+v*w).
```

`addVelocity_assoc` assumes all three velocities admissible. These results close
the previously explicit missing parallel-boost composition gap; they do not prove
the full Lorentz group with rotations or arbitrary transformations.

### Two-dimensional velocity and the `N`, `D` hypotheses

`transformed_speed_sq` keeps the accepted nonzero denominator assumption and gives
the facsimile-correct `Ux²+Uy²=N/D²` statement through named
`speedNumerator`/`speedDenominator` definitions. The definitions unfold to the
accepted expression, so the statement meaning is unchanged.

The new `transformed_speed_sqrt` deliberately assumes more:

```
|v| < 1,   0 < D,   0 ≤ N
```

for the unsigned conclusion `√(Ux²+Uy²)=√N/D`. The stronger physical wrapper
`transformed_speed_sqrt_sublight` derives both additional premises from
`|v|<1` and `|w|<1`. Denominator positivity follows from
`|v*w*cos α|<1`; numerator nonnegativity follows from the squared-speed equation.
`transformed_speed_sqrt_lt_one` then uses the exact complementary square
`D²-N=(1-v²)(1-w²)` to prove strict sublight speed for arbitrary angle.

`speed_sqrt_requires_positive_denominator` proves the positive-denominator input
is essential: at `v=1/2`, `w=-4`, `α=0`, `D=-1`, `N=49/4`, the proposed `√N/D`
is negative while the unsigned left side is nonnegative. Nonzero denominator
alone would therefore be insufficient for the square-root formula.

Here `N` is only the speed numerator. It is not the electromagnetic field component
`N` in the later sections of the 1905 article. No electrodynamic theorem, field-sign
argument, or electromagnetic `N≠0` inference is promoted into this kinematics lane.

## Source-fidelity and cross-reference audit

- Normalization is `V=1`, with the time coordinate representing `V*time`; velocities
  are ordinary velocities divided by `V`. General-`V` wrappers are not proved.
- The full bilinear Minkowski invariant is explicitly labelled a modern finite
  strengthening. The article's local spherical-light-wave calculation is not
  misquoted as Minkowski's later geometric language.
- Original-facsimile semantics use `cos alpha` in the **outer denominator**. The
  `transcriptionGeneralSpeedSq` sine denominator is isolated as a Wikisource
  transcription variant only. `transcription_p906_counterexample` proves direct/
  facsimile-consistent square `7/16` versus transcription-only square `7/25` at
  `v=w=1/2`, `α=π/2`. It makes no Einstein-publication-error claim.
- `scale_sign_disjunction` proves that `p*m=1` and `p=m` imply only `p=±1`.
  `scale_equations_negative_witness` gives the negative alternative explicitly.
  Selecting positive length/orientation, or continuity with `φ(0)=1`, remains an
  additional unformalized convention rather than a hidden algebraic inference.
- I read P12's gamma-control statement and confirmed it consumes the repaired
  retained `EinsteinSteps.lorentzGamma`. E1's independent controls are complementary.
  P12's E12/1916 signature is `(-,-,-,+)`; it is not conflated with E1 `(+---)`.
  E1 does not import E8/E11 connection modules or make any Christoffel-index claim.
- Current Mathlib was searched locally for `Minkowski` and `Lorentz` declarations
  before introducing this small concrete block. No such named declaration was found
  in the active source or name reference; this is a scoped search result, not a
  universal metamath claim. Existing bilinear/quadratic-form modules were inspected,
  but the explicit transverse block is what the E1 wrappers need.

## Adversarial corrections retained in the process record

A draft attempted to preserve nullness for arbitrary `g` while holding transverse
coordinates fixed. Elaboration exposed that this is false, and the declaration was
removed rather than patched into an overclaim. The integrated control uses the
valid fixture `(t,x,y,z)=(2,0,2,0)`: its initial interval is zero, while scaling
the `(t,x)` block by two gives interval `12`. A first candidate `(1,1,0,0)` was not
a counterexample because both time and longitude scale together; it was discarded.

There are also two retained non-green integration/check receipts:

1. `focused-build-initial-failed.log`: the first `-o` build was launched outside
   the source root, so Lean rejected the absolute input paths before elaboration.
   The corrected script first changes to the lane root. This was not a proof failure.
2. `extended-symbolic-initial-failed.log`: the first independent speed check reused
   the collinear denominator `1+v*w` instead of `1+v*w*cos α`. The check itself was
   corrected; no passing claim is based on this failed script.

During draft elaboration, a deprecated real-arithmetic import was replaced by the
current module, a finite-sum symmetry proof was corrected, and two redundant inputs
to the pure complementary-square lemma were removed after the linter identified
them. The final focused and Lake receipts have no linter warnings.

## Actual run receipts

### Focused integrated-source build

Exact entry point, executed from the member directory:

```
research/palomar-einstein/e1/scripts/build_focused.sh \
  > research/palomar-einstein/e1/logs/focused-build.log 2>&1
```

The script changes to the lane root and sequentially runs `/usr/bin/time ... lean
-j1 -o ...` for Minkowski, Kinematics, Velocity, Historical, Controls and the
umbrella, then `lean -j1` on `E1/Audit.lean`. It never clears the configured
`LEAN_PATH`; it prepends only the lane-generated artifact directory. The log contains
Lean 4.35.0, compiler commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, exact
Mathlib HEAD, every current source SHA-256, elapsed time and maximum RSS.

Result: `ALL_E1_FOCUSED_STEPS_PASSED`, exit status **0**, no warnings. The largest
recorded module maximum RSS was 2,528,124 KiB; the whole lane used one Lean compiler
at a time. The initial working-directory failure remains separately logged.

The log prints 28 named axiom reports. Every report is exactly the permitted set
`{propext, Classical.choice, Quot.sound}`. `scripts/check_receipts.py` parses the
set rather than relying on visual inspection.

### Symbolic and receipt gates

Executed:

```
python3 research/palomar-einstein/e1/scripts/verify_legacy_algebra.py
python3 research/palomar-einstein/e1/scripts/verify_extended_algebra.py
python3 research/palomar-einstein/e1/scripts/check_receipts.py --write-coverage
python3 research/palomar-einstein/e1/scripts/check_receipts.py
```

The unchanged legacy verifier exits 0 and checks the boost residual, false gamma
value, clock identity, p.905/906 speed formula, `7/16`, `7/25`, and collinear closure.
The new exact SymPy verifier independently clears both boost-composition component
residuals, velocity associativity, finite-block residuals for transverse dimensions
0 through 5, numerator/complementary-square identities, and numerical controls.
Its corrected final receipt exits 0. The receipt checker verifies current input
and source hashes, all 36 baseline declaration names, DAG, absence of placeholders,
zero-warning successful build status, exact allowed axiom sets, and both symbolic
receipts; its logged result is exit 0.

### Integrated Lake receipt

From `research/palomar-einstein/`, after P1 registered the lane, I executed the
focused OLean Lake target with all HTTP(S)/all proxies sent to a blocked local
endpoint and with **no** `lake update`, cache download, or dependency mutation:

```
/usr/bin/time -f 'elapsed=%E max_rss_kb=%M' \
  env HTTP_PROXY=http://127.0.0.1:9 HTTPS_PROXY=http://127.0.0.1:9 \
      ALL_PROXY=http://127.0.0.1:9 NO_PROXY= \
  lake build PalomarEinstein.E1.Audit:olean
```

`logs/lake-build.log` records all seven current source hashes and successful builds
of Minkowski, Kinematics, Velocity, Historical, Controls, the umbrella and Audit.
Result: `Build completed successfully (8 jobs)`, exit status **0**, elapsed 13.60 s,
maximum RSS 2,441,320 KiB, no warnings, and all 28 permitted axiom reports. This is
a Lake OLean elaboration gate, not a claim to have produced a native executable or
linked application.

A separate clean-copy test copied only the seven Lean sources and
`build_focused.sh` to `.ultramath/smxszekzx/m2/.scratch/e1-cold`, initially without
`.lake` or any generated OLean files. With the same blocked-proxy environment, the
copy rebuilt every module and reran the axiom wrapper. `logs/cold-copy-build.log`
records identical source hashes, `ALL_E1_FOCUSED_STEPS_PASSED`, exit status **0**,
no warnings, and maximum RSS below 2.45 GiB. This independently demonstrates a
clean-copy focused rebuild against the read-only prebuilt dependency environment;
it is not presented as an independent cold rebuild of every swarm lane or as a
native-linked full-corpus artifact.

## Remaining unproved scope

- General-`V` wrappers and dimensional/unit conversion are not formalized.
- The clock's `O((v/V)^4)` approximation, geometric rod-length theorem, and the
  full Lorentz group with rotations are not claimed.
- Only the 1905 kinematical source subset represented here is formalized;
  electrodynamics §§6–10, the other 1905 papers, and corpus coverage are outside
  this lane. The later electromagnetic field component `N` and its nonzero field
  hypotheses are not replaced by the speed numerator.
- Full bilinear invariance is finite real algebra, not a derivation from the two
  physical relativity postulates, not empirical validation, and not a manifold or
  variational theorem. There is no arbitrary-dimensional analytic geometry claim,
  coordinate-invariance claim, or global priority attribution.
- General-`V` and physical operational bridges remain gaps despite the stronger
  normalized composition and speed results. No IQGT/UPG/Yamagishi result is used
  or inferred by analogy.

The accepted previous E1 report, source files and independent build receipts remain
untouched. This lane adds an integrated API and new checked results; it does not
rewrite their evidence history.
