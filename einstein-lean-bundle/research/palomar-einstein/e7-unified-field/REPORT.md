# P7 / E7 — integrated unified-field finite algebra

## Outcome

The lane now has a real compiled finite-algebra development at
`research/palomar-einstein/e7-unified-field/`, with a thin public umbrella, a
separate historical/source module, and an independent control module. The final
integrated-path gate passed under Lean 4.35.0: **19 proved main declarations and
15 proved controls**, all with axiom sets contained in
`{propext, Classical.choice, Quot.sound}`, no warnings in final receipts, and no
custom axioms or prohibited proof shortcuts in executable Lean code.

This is a provisional local Palomar-style working result, not an externally
certified Palomar artifact. It is finite real index/matrix algebra with explicit
finite and coefficient hypotheses. It is not a Lorentzian frame theory, a
smooth-manifold proof, a variational derivation, a generalized Bianchi theorem,
or a completed unified field theory.

## Delivered files and hashes

The member directory mirrors the integrated lane sources, report, logs, and
manifests. The source paths below are relative to the integrated lane and to the
member mirror respectively.

| File | SHA-256 |
| --- | --- |
| `PalomarEinstein/E7.lean` | `72239a9f82717b57e01c977fb10312cc0a14485a738ec5cfacc16aaf89f6ae5b` |
| `PalomarEinstein/E7/LaterUnified.lean` | `f179b55c0c50747ddd1a5273601c1fe77b82032369acb4166dee972bb41dd89b` |
| `PalomarEinstein/E7/Controls.lean` | `92b007c6937b74f8e9779dab0f6827948e6dd84d940fc34784d0a50041cad085` |
| `scripts/check_artifacts.py` | `8aab1c1da960520ceaced711bafca36f50a46fae545f8703f6a27c51deb3d7d2` |
| `scripts/build_focused.sh` | `876de13b98d0778cf2c5f824b464d2d709d2b938d5105f2e9b644067e765d6d1` |
| `manifests/COVERAGE.tsv` | `89f6620ce631817759821e710e0377a60f5c687dfcce5957c6297fc5d282ce29` |
| `logs/LaterUnified.log` | `e8fd10877808812f0e60b97e12c146fe034990fb8b6ff57743c23b399e8efef1` |
| `logs/Controls.log` | `d79867ed584ea949824b91edabc83408bb01954c90bcfb5662f3c08164bfa14d` |
| `logs/Umbrella.log` | `16791dd3fed7d535055098c36be8bccfec578c012f093b6b3c4cf5c7ff299ed5` |
| `logs/static-gate.txt` | `bb2dc0f3a3b1a735e05eadabe2b149dd3e506a1026fbe0558eca4f43982815ec` |
| `SOURCE_MAP.md` | `9f47831763f0bae91ec8faeb9a153d64f4677c1d3ceaf36c20b0fe6b9359c6ac` |
| `logs/root-integration-e4e5-e7-lake.log` | `c0e249d49e82184a0d79e1ea2cf03234c3bc90d4aa60bd200d221bb110afe9be` |
| `logs/root-audit-build-e4e5-e7.log` | `9b0f9d6b98da8032fef824239cd4bb4043d7f080a76809b2c4eea67ae4e03988` |
| `logs/root-audit-integration-e4e5-e7.log` | `627efebf34738fe3422f0b963041806d0263ec5d91dcaa38c393bc1098510e87` |

See also [SOURCE_MAP.md](SOURCE_MAP.md),
[manifests/COVERAGE.tsv](manifests/COVERAGE.tsv),
[manifests/sources.sha256](manifests/sources.sha256), and
[manifests/receipts.sha256](manifests/receipts.sha256). The final complete file
manifest is `manifests/DELIVERABLES.sha256`.

## Dependency graph and API boundary

There are no cross-lane imports or cycles:

```text
active prebuilt Mathlib
  -> PalomarEinstein.E7.LaterUnified
       -> PalomarEinstein.E7             (thin public umbrella)
       -> PalomarEinstein.E7.Controls    (independent audit consumer)
```

`LaterUnified.lean` imports `Mathlib.Data.Matrix.Basic`,
`Mathlib.LinearAlgebra.Matrix.SemiringInverse`, `Mathlib.Basic.Real.Basic`, and
the `linarith`, `linear_combination`, and `ring` tactics. The current Mathlib
source was searched before the new finite-dimension refinement.
`Matrix.mul_eq_one_comm_of_equiv` was used instead of inventing an inverse API;
`SemiringInverse` supplies its existing stable-finiteness instance for real
matrices. `Controls.lean` adds only finite-sum, `ZMod`, `fin_cases`, and
`norm_num` support. The umbrella imports no controls.

The public mathematical names are in `PalomarEinstein.E7`, not identified solely
by historical equation numbers. Every theorem and lemma in the two proof files
has a corresponding `#print axioms` and row in the coverage ledger.

Accepted baseline input actually read:
`.ultramath/smxs5s3ep/m7/Lean/LaterUnified.lean`, SHA-256
`d76dd560d20dc5203697e1bf896001f18754842db5277ed9bc0d8d4235db61db`.
The integrated source preserves its ten headline results and four helper
lemmas under the integrated namespace, then adds five finite matrix results:

1. `frameMetric_mul_dualMetric_swap` proves the other inverse-product order
   directly from the same two dual identities.
2. `dual_identity_right_of_left_of_equiv` and
   `dual_identity_left_of_right_of_equiv` derive the omitted dual relation only
   when an explicit `mu ≃ a` is supplied.
3. `frameMetric_mul_dualMetric_of_left_of_equiv` and
   `frameMetric_mul_dualMetric_of_right_of_equiv` are the corresponding guarded
   one-sided wrappers.

These equivalence results do **not** weaken the arbitrary rectangular theorem:
`frameMetric_mul_dualMetric` still requires both `J * H.transpose = 1` and
`J.transpose * H = 1`.

Four old unused-section-variable warnings were eliminated by actual `omit`
commands, not by disabling the linter. The resulting rotation declarations no
longer demand unused coordinate `Fintype`/`DecidableEq` data. Exact remaining
finite/typeclass hypotheses are listed row by row in the ledger.

## Source and sign/index cross-reference

[SOURCE_MAP.md](SOURCE_MAP.md) records the retained text and hashes. In
particular:

- the 1925 first-order hypothesis keeps `G ν μ α` and `G μ α ν` in the order
  induced by (10b), and (14) has outer negative sign and factor `1/2`;
- the 1928 matrices use coordinate rows and frame columns, with separate
  `D.transpose * D = 1` and `D * D.transpose = 1` hypotheses;
- the Weitzenboeck term is `H * K.transpose`, and rotating `K` encodes constant
  rotation after differentiation rather than proving a nonconstant derivative
  identity;
- the 1950 symmetric/antisymmetric parts use exactly half normalization and
  transposed subtraction order.

The retained E15 `FrameCounterexample.lean` (SHA-256
`2f47ce0473ddb9ee1ed97ac058746499a4db177b8ce416f74718fc00152f62a2`)
was independently inspected. Its historical comment targets a one-sided
statement, whereas the final accepted E7 theorem had already been repaired to
require both identities. The integrated controls therefore treat it as a guard
against dropping a hypothesis, not as a falsification of the accepted two-sided
theorem. Both rectangular weakenings now have explicit countermodels:

- `J=[1,0]`, `H=[1,1]` proves the left identity but yields inverse-metric
  product entry `2`, not `1`;
- `J=H=[1,0]ᵀ` proves the right identity but yields product entry `0` at
  `(1,1)`, not `1`.

Additional controls refute nonorthogonal rotation invariance, characteristic-two
nil-torsion elimination, the positive outer sign in (14), omission of its
factor `1/2`, and incorrect non-symmetric half-parts. The characteristic-two
control uses kernel `decide`, not `native_decide`. The sign/factor fixtures first
prove that the dimensional fixture satisfies the exact (10b) hypothesis.

## Actual build and check receipts

The final command was run from the **actual integrated lane**, not only from
the member mirror:

```bash
cd research/palomar-einstein/e7-unified-field
./scripts/build_focused.sh
```

Exit status: `0`. The script ran the following three focused compiles serially,
preserving the configured `LEAN_PATH` and appending the lane-generated `.olean`
directory:

```bash
lean -j1 -R . -o .scratch/olean/PalomarEinstein/E7/LaterUnified.olean PalomarEinstein/E7/LaterUnified.lean
lean -j1 -R . -o .scratch/olean/PalomarEinstein/E7/Controls.olean PalomarEinstein/E7/Controls.lean
lean -j1 -R . -o .scratch/olean/PalomarEinstein/E7.olean PalomarEinstein/E7.lean
```

Each actual command is prefixed by
`/usr/bin/time -f 'elapsed=%e maxrss_kb=%M exit=%x'`; full commands, hashes, and
axiom output are in the receipts. All three exited `0`.

Environment in every receipt:

```text
Lean (version 4.35.0, x86_64-unknown-linux-gnu,
 commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, Release)
mathlib_HEAD=56a005855ea17e0b0958f73ec801ae140b0a1679
```

The resolved checkout is `/opt/mathlib.4.35.0-56a005855ea1`. There was no
network operation or dependency mutation. Integrated-path resource readings
were `3.91 s / 2,029,072 KiB` for the main module, `2.31 s / 2,069,960 KiB` for
controls, and `0.91 s / 1,990,132 KiB` for the umbrella. The script is serial
and refuses to start if another Lean/Lake compiler is active.

The offline checker then exited `0` with:

```text
PASS  PalomarEinstein.E7.LaterUnified  19 declarations  standard axioms only
PASS  PalomarEinstein.E7.Controls      15 declarations  standard axioms only
PASS  PalomarEinstein/E7.lean          clean compile receipt
PASS  static executable-code scan      3 Lean files
PASS  coverage/axiom gate              34 declarations
```

It checks declaration/`#print`/ledger equality, exact theorem names in the logs,
allowed axiom subsets, current source hashes, clean final statuses, absence of
warnings, and prohibited tokens after removing nested comments and strings.
The main 19 each use exactly the three allowed axioms; 14 controls use those
three and the characteristic-two control reports only `[propext, Quot.sound]`.
No `sorry`, `sorryAx`, `admit`, `native_decide`, or custom axiom occurs in final
executable Lean code.

Earlier development failures are deliberately retained only as failures under
`logs/LaterUnified-focused-01.log` and `logs/LaterUnified-focused-02.log` in the
member directory. They diagnosed the missing stable-finiteness import and an
incorrect `omit` placement. Their error-generated `sorryAx` output is not a
passing receipt and is not used in the final gate. Earlier mirror-only passing
runs are in `mirror-logs/`.

### Root integration status

P7 did not edit the root manifest, aggregate, `DESIGN.md`, or another lane. P1
added the lane as Lake library `E7UnifiedField`, with `srcDir=e7-unified-field`
and all three exact roots, and added `PalomarEinstein.E7` plus its controls to
the aggregate import list. P1 then actually ran:

```bash
cd research/palomar-einstein
python3 scripts/prepare_oleans.py &&
MATHLIB_NO_CACHE_ON_UPDATE=1 \
HTTPS_PROXY=http://127.0.0.1:9 HTTP_PROXY=http://127.0.0.1:9 \
ALL_PROXY=http://127.0.0.1:9 lake build PalomarEinstein
```

The mirrored P1 receipt [logs/root-integration-e4e5-e7-lake.log](logs/root-integration-e4e5-e7-lake.log)
records exit `0`, `12.52 s`, maximum `2,698,140 KiB`, no warnings, all three E7
source hashes above, successful builds of `E7.LaterUnified`, `E7`, and
`E7.Controls`, and the same 34 E7 axiom reports. Its aggregate also included the
seed and E4/E5 snapshot; this was not an E7-only or final all-lane build.
[logs/root-audit-build-e4e5-e7.log](logs/root-audit-build-e4e5-e7.log) passes its
status/hash/axiom checks, and
[logs/root-audit-integration-e4e5-e7.log](logs/root-audit-integration-e4e5-e7.log)
passes the explicit-root, acyclic-DAG, forbidden-construct, and manifest checks.
The latter's 27 `UNINTEGRATED` notes concern other lanes present at that time,
not any E7 module, and are retained rather than presented as final swarm
coverage. These are P1-executed receipts mirrored for cross-reference, not a
claim that P7 ran the root build. A separate root negative-control failure log
is not relabelled as positive evidence.

## Reproduction boundary

The focused script needs the active Lean 4.35.0 toolchain, the exact read-only
prebuilt Mathlib checkout above, `/usr/bin/time`, `git`, and Python 3's standard
library. It performs no installation and regenerates every project `.olean` by
explicitly compiling each source; `.scratch/` is not a proof dependency or a
clean-clone claim. `bash -n` and Python AST parsing were run on the scripts.
`python3 scripts/check_artifacts.py` was also rerun in the member mirror after
copying the integrated-path receipts and passed identically.

No whole-project clean clone or P7-executed root aggregate rebuild is claimed.
The successful root adapter/build evidence above was produced by P1 and mirrored
verbatim; any subsequent cold-copy check remains P15's independent obligation.
No earlier report, original proof, IQGT/UPG/Yamagishi file, attachment, or audit
artifact was edited.

## Exact remaining gaps

1. **1925 variational system:** the independent-variation passage, the extra
   `phi_tau = 0` restriction, and the 84/80 system are not derived by the
   nil-torsion or first-order coefficient lemmas.
2. **1928/1930 geometry:** the finite matrix layer is Euclidean. A signed
   Lorentzian development or justified imaginary-time bridge is absent. So are
   actual manifold differentiation, nonconstant-rotation derivative arguments,
   torsion/curvature constructions, distant-parallelism field equations, and
   their compatibility/physical interpretation.
3. **1950 generalized Bianchi theory:** symmetric/antisymmetric decomposition is
   not generalized curvature or a Bianchi identity. Decorated covariant
   derivatives, contractions (17a)/(17b), field equations (1a), (2), (23), (24),
   and the variational comparison remain unformalized.
4. **Source/corpus limits:** the 1925/1928 equations were audited through the
   retained unofficial translation and TeX; no original Academy offprint coverage
   is claimed. The 1950 algebra was checked against the original English article.
   The accepted 35-row inventory plus one edition note is not whole-corpus
   coverage; seven late numbering conflicts and all metadata-only rows retain
   their prior status.

The strongest supported statement is therefore: the named algebraic substeps,
finite Euclidean frame identities, explicit finite inverse-dimension repairs,
and their focused counterexamples are machine-checked with standard axioms.
No stronger analytic, covariance, Lorentzian, physical, or corpus conclusion is
licensed by these receipts.
