# Source-only transfer reconciliation

`check_baseline.original.py` is the byte-preserved copied checker from the
verified archive. The original mirror `DELIVERABLES.sha256` and all retained
Lean/log/source payloads are unchanged.

In the source-only transfer the generated
`retained/E9/build/{Curvature,CurvatureExamples}.olean` files are absent,
because the archive deliberately excludes `.olean` and `.ilean` products. The
copy of `check_baseline.py` used by the integration verifier accounts for
exactly these two named files and verifies every other mirror hash plus every
independent build-ledger receipt. It verifies a generated binary if present;
it does not skip failed `.lean` hashes, source reports or controls. No
mathematical statement or built module is added, removed or broadened.

The active checker's before/after diff is retained in this directory. Its
fresh replay result is recorded separately, without relabelling this transfer
as an earlier acceptance or an external Palomar certification.
