# D6 — Einstein / breadcrumb history lane

## Lane result

The historical and mathematical comparison is organized around **separate
carriers**, not a unification slogan:

- $\gamma^*Q_\Pi$ is a pullback of projective geometry to a base of controls;
- spectral gaps and oscillator moments carry additional physical data;
- time evolution is a chosen base path and Hamiltonian, not a property generated
  by the intrinsic QGT;
- frame/non-Abelian information, connection data, conservation hypotheses and
  dissipative mechanisms must each be supplied explicitly;
- Einstein's 1905 operational transformations, Minkowski's later four-dimensional
  geometry, and the 1916 tensor/gravitational carrier are distinct source stages.

A new exact witness uses $H_c(q)=c(q\sigma_x+\sigma_z)/2$ to show that the same
projector/QGT can have gap $c\sqrt{q^2+1}$ and moments scaled by $c^p$. It exits
0 under exact SymPy checks. This is elementary new synthesis, not a novelty or
Einstein-anticipation claim.

## Artifacts

- [COMPARISON.md](COMPARISON.md): main source-anchored comparison, proof,
  tensor/layer/moment synthesis, current Palomar status, and next tests.
- [TRAJECTORY.md](TRAJECTORY.md): dated ledger separating source attribution,
  revision-based learning and residual speculation.
- [SOURCES.md](SOURCES.md): primary-text access, exact local hashes and access
  holes; internal versus external evidence.
- [CLAIMS.tsv](CLAIMS.tsv): claim-level status and falsification criteria.
- [check_separation.py](check_separation.py): exact independent computation.
- [separation-check.json](separation-check.json): captured passing output.

## Reproduce

From the project root:

```sh
python3 research/iqgt-ladder/notes/history/check_separation.py \
  > research/iqgt-ladder/notes/history/separation-check.json
```

Expected final status: exit 0, `Q_VV_at_q_1 = 1/16`, moment ratios $c^p$, and
time component $\lambda^2/16$. This is symbolic falsification support, not Lean
or empirical evidence. No Lean compilation was run by D6.
