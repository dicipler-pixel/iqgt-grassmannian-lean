# Palomar-style Einstein integration

This is a **provisional local working standard**, not an externally certified
Palomar repository/pin. The integrated scope is finite algebra, finite
coefficient identities, explicit local calculus and bounded corpus/access
bookkeeping—not general relativity on smooth manifolds, full electrodynamics,
variational geodesics, general covariance, unified-field dynamics, or complete
Einstein corpus coverage.

## Exact active dependencies

- `leanprover/lean4:v4.35.0`, compiler commit
  `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- `/opt/mathlib` resolves to `/opt/mathlib.4.35.0-56a005855ea1`, HEAD
  `56a005855ea17e0b0958f73ec801ae140b0a1679`.
- Full transitive revisions and `externalPalomarCertification=false` are in
  `ENVIRONMENT.json`. No 4.33/4.34 cross-pin or dependency substitution is used.

## Why the Lake adapter exists

Lake 5's ordinary `require mathlib from "/opt/mathlib"` attempted dependency
materialization and upstream trace replay into read-only `/opt`; the failed logs
are preserved in `logs/initial-lake-build*.log`. The supported adapter instead

1. verifies the compiler and every dependency HEAD;
2. reads the configured `LEAN_PATH` without replacing it;
3. exposes the installed `.olean` trees as project-local symlinks under
   `.lake/build/lib/lean`;
4. builds only the integrated Lake roots. There is no Lake `require`, post-update
   hook, network fetch, or upstream replay into `/opt`.

This is a VM-local prebuilt-dependency adapter, not a portable claim to rebuild
mathlib. `manifests/olean-adapter.json` records every external artifact link.

## Reproduce

From `research/palomar-einstein`, with the supplied VM's configured `LEAN_PATH`:

```bash
./scripts/gate.sh
```

The resource guard refuses to start if another Lean process is active. For a
coordinated shared slot, `PALOMAR_ALLOW_SHARED=1` permits at most one other Lean
process. The decisive fresh check should instead use an otherwise idle VM.

The gate checks dependencies and baseline evidence, writes the source/DAG and
declaration ledgers, builds each module sequentially with a 240 s per-module
limit, runs `lake build PalomarEinstein` with a 600 s limit, audits every axiom
print, compiles the three frozen negative controls, runs all mathematical and
corpus controls, and hashes closed receipts. Warnings, missing source hashes,
missing declarations, `sorry`/`admit`/`native_decide`/custom axioms, unexpected
axioms and stale manifests fail the gate. No network is needed; proxy settings
are deliberately invalid to expose accidental access attempts.

## Clean, artifact-free copy

Choose a new destination outside the source project. For example, a swarm owner
may use its own `.scratch/cold-repo`; do not clone over existing work.

```bash
python3 scripts/package_files.py
python3 scripts/clean_copy.py /absolute/path/to/new-cold-repo
cd /absolute/path/to/new-cold-repo/research/palomar-einstein
./scripts/gate.sh --fresh
```

`clean_copy.py` copies only `DELIVERABLES.sha256` files, restores the declared
primary/evidence payloads to their original repository-relative paths, verifies
every hash, and rejects any integrated `.olean`, `.ilean`, Lake cache or lane
build artifact. `--fresh` rejects pre-existing integrated `.olean` files again.
Mutable P1 logs and `RECEIPTS.sha256` are deliberately outside the source
package; they are generated and hashed after execution.

## Layout and ownership

`lakefile.toml` lists every imported local module and each lane's `srcDir`.
`PalomarEinstein.lean` is the thin aggregate; historical sources remain below
integrated wrappers. P1 owns root configuration, adapter/gate scripts,
`Historical/`, `Audit/`, `provenance/`, and root logs. Lane owners own their
lane-specific outputs. `DESIGN.md` records API conventions, exact DAGs and
known forbidden adapters (including E9/E10 curvature-order/sign conflation).

Generated ledgers:

- `manifests/sources.json`, `DAG.tsv`: actual roots, imports and SHA-256 values;
- `manifests/AXIOM_DECLARATIONS.tsv`: exact declaration names audited;
- `manifests/TOPOLOGICAL_BUILDS.json`: command/exit/artifact receipts per module;
- `manifests/CONTROL_RESULTS.json`: timed mathematical checks;
- `DELIVERABLES.sha256`: explicit source/evidence package;
- `RECEIPTS.sha256`: closed P1 logs and final manifests.

The previous synthesis mirror is under `provenance/smxs5s3ep/m15`; the original
closed swarm files are not edited. In particular the corrected E1 is
`13a27b6a…bf3`, the current seed `f8fb352d…5946`, p. 906 keeps facsimile cosine
versus transcription-only sine, and Schilpp 112/119 is not 113/120.
