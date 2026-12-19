# Exact computational checks of the elliptic model

Run from the project root, with no network access or writes to /opt:

```bash
PYTHONDONTWRITEBYTECODE=1 python3 research/chern-lattice/model/checks.py \
  > research/chern-lattice/checks/model-rerun-output.json
cmp research/chern-lattice/checks/model-rerun-output.json \
  research/chern-lattice/model/checks-output.json
PYTHONDONTWRITEBYTECODE=1 python3 research/chern-lattice/checks/elliptic_crosscheck.py \
  > research/chern-lattice/checks/elliptic_crosscheck_output.json
```

Observed for both scripts: **exit 0** using SymPy 1.14.0. The main script emits `ALL EXACT SYMBOLIC ASSERTIONS PASSED`; its rerun is byte-identical to `checks-output.json` (SHA-256 b1fc71dcb0b48d4944d6417b0abbac78aea8974fabd90a1a42b33bddf0feff63). The independent D8-derived replay emits `ALL EXACT SYMBOLIC ASSERTIONS PASSED` and **79 named assertions** at the checked revision. File hashes are in `checked-revision.sha256`.

## What they cover

- finite and inverse-pole chart transitions, unit normalization and oriented stereographic area 4pi;
- H²=I, Hermitian complementary rank-one projectors, eigenband relations and exact gap 2;
- direct matrix QGT signs and the holomorphic metric determinant at exact rational samples;
- regular zero pole tangent, q=z²+O(z⁶), smooth gamma infinity chart;
- general folded metric and determinant, fold rank-one Gram and positive trace, radial kernel and retained tangent, and critical-value scale separation;
- exact negative control: naive spherical-coordinate torus suspension has two preimages with opposite orientations and degree zero;
- an auxiliary QWZ trigonometric construction, including nonzero north-count and a rank-one singular point, not needed as evidence for the main elliptic report.

These are independently implemented exact finite-chart checks, not a proof of Weierstrass periodicity or global degree. The analytic argument supplies those facts and is recorded separately in `2-read.md`. No finite-grid integral or point count was treated as topology. The independent numerical elliptic lane is not available in this frozen computation receipt; it is not necessary for these exact identities.
