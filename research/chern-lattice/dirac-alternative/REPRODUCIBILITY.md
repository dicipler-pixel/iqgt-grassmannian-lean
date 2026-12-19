# Reproduction receipt

- Checked UTC: 2026-12-18T15:16:46Z.
- Environment: Python 3.12.14, SymPy 1.14.0; no third-party numerical elliptic package used.
- Command from project root:

  `PYTHONDONTWRITEBYTECODE=1 python3 research/chern-lattice/dirac-alternative/exact_checks.py > research/chern-lattice/dirac-alternative/CHECKS.txt`

- Observed exit status: **0**. Summary: **69 exact symbolic assertions passed**.
- An independent rerun was compared byte-for-byte with `CHECKS.txt` using `cmp`; status **0**.
- No Lean process was run in this lane and no machine-formal theorem is claimed.
- The first receipt-writing attempt had a shell backtick-quoting error in its
  Markdown prose; it was discarded. This receipt was generated without shell
  interpolation of its content and the full checks/rerun were then repeated.
- No finite-grid degree, periodicity, or gap test is used. The ordinary report
  supplies those proofs from explicitly listed standard elliptic input.

## Exact source/output hashes

- `REPORT.md`: `c1ba145fd8e3e723be48e202cf848f2675096c6ef5786615f9204c1f27404583`
- `exact_checks.py`: `f3f4b63cb20d324d24f08e688fd4e5782872027b5f2a778b5260382a0093ccc4`
- `CHECKS.txt`: `24d230e04f027ab6616d467395035ae6d59479ff9de04a9af538da22758b5548`

## Scope of the computation

The script checks finite chart algebra, Hermitian projectors, normalization,
idempotence, exact two-level gap, chart overlap, QGT signs and determinants,
holomorphic pullback, the exact round-sphere area integral, the non-extending
normalized frame, the folded pole chart, and the explicit folded witness
arithmetic. It does **not** establish the Weierstrass/Jacobi analytic theorems
independently; their status is stated in `REPORT.md` §7. The output is exact
symbolic falsification support, not a numerical substitute for the degree or
regularity proofs.
