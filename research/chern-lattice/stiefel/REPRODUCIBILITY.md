# Reproducibility receipt — D4 rank-two/Stiefel lane

## Environment

- Python `3.12.14`
- SymPy `1.14.0`
- No package installation, network computation, or Lean process was used for this lane.

## Exact run

Working directory: this directory, namely project path
`.ultramath/smxt45yqa/m4/research/chern-lattice/stiefel/`.

```bash
PYTHONDONTWRITEBYTECODE=1 python3 checks.py > checks-output.json
```

Observed exit status: `0`.
The resulting JSON reports `status = PASS` and `exact_assertions = 53`.
A second run redirected to the member-owned scratch file and compared with
`cmp -s` was byte-identical (exit status `0`).

The assertions are exact symbolic finite-matrix/calculus identities. They are
not a numerical or formal proof of elliptic periodicity, degree, or global
complex analysis. Those arguments are written in `REPORT.md`. No Brillouin
grid or approximate Chern number is used.

## SHA-256 at the checked revision

```text
30b74283283c1e5a7032aaa02f7280181d709cd0b1dc280623ce499b78cde469  REPORT.md
fd183395980fc9c5bb58a9d0345d74b358722e8a65fd892f97834f97d5c8e7cc  checks.py
555d8427d38836516ca7b3d56ca90cad320b687673da7ce95f40abaf452f12f7  checks-output.json
```

After also creating `SHA256SUMS`, run from this directory:

```bash
sha256sum -c SHA256SUMS
```

The manifest covers this receipt as well as the three files above. A manifest
match establishes file identity, not mathematical correctness; the report
still distinguishes ordinary proof, standard cited Weierstrass inputs, and
computation-only checks.

## Scope limits

- No Lean certificate or `#print axioms` claim is made here; D5 is separate.
- No independent adversarial referee verdict is claimed by this receipt.
- No finite-range, experimental, universal physical, novelty, or priority claim.
- Only files in the member-owned D4 workspace were created or checked.
