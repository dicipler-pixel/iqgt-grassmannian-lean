# Reproducibility receipt — D6

## Environment and scope

Observed environment: Python 3.12.14, SymPy 1.14.0, mpmath 1.3.0. No Lean
process or formal proof is used in this lane; the ordinary proof and standard
special-function facts are explicitly distinguished in `REPORT.md`.

The script writes its receipt beside itself, so it also works unchanged after
integration under `research/chern-lattice/computation/`.

## Final command and result

From `.ultramath/smxt45yqa/m6/` in this member workspace:

```bash
PYTHONDONTWRITEBYTECODE=1 python3 computation/checks.py > computation/run.log
sha256sum -c computation/SHA256SUMS
```

Observed script exit status: 0. The output was

```text
PASS: 85 exact assertions
PASS: 19 high-precision point/period/pole residuals
 numerical unfolded grid integral: 6.28318530717958647692528676656
 numerical folded grid integral:   6.28318534197018148177687121854
```

`check-output.json` has `"status": "PASS"` and records the exact assertion
names, all numerical residuals, grid size, working precision, tolerances, and
signed results. Finite-grid results remain computation-only evidence.

## Independent fresh-copy replay

Before the final run, the script was copied to a clean member-owned scratch
subdirectory and run without bytecode writing. Its JSON was compared to the
lane receipt using `cmp`, then the final lane run was compared again. Both
comparisons exited 0: the JSON files were byte-identical. The replay command
was:

```bash
mkdir -p .scratch/replay
cp computation/checks.py .scratch/replay/checks.py
(cd .scratch/replay && PYTHONDONTWRITEBYTECODE=1 python3 checks.py > run.log)
cmp .scratch/replay/check-output.json computation/check-output.json
```

No external network source, install, or mutation is needed.

## SHA-256 at the observed passing run

```text
9eb64dc920f0ab8dac3ae683e231d430f197efb7141232f9252f240cfca0d8f9  computation/checks.py
5cc7aa1c36ae6680f6fdc7ef382f6d6c82a5ddcf2754786d35ad4addfb4d17db  computation/check-output.json
45bda3d65a5bbbb32c5732d0d21bf0266ec35d55769afdea8dd0eaf49687fcce  computation/REPORT.md
5b505e43132ba61c6c9fcca5e0ced5e7d6f7c5e3cdccb5a540aa5de86c9762aa  computation/FAILURES.md
41b9d88b8f0a583392bf378a7022245a3ab0a24bc45686b2c42213d0a7dcbcbe  computation/run.log
```

`SHA256SUMS` additionally contains this reproducibility file and is checked
from the member root. Earlier failing runs and their diagnoses are preserved in
`FAILURES.md`; none is represented as a passing exact certificate.
