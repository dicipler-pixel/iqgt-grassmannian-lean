# Einstein/Palomar research annex on GitHub

This directory is the extracted **source/evidence bundle**, not a duplicate
copy of the original 88,619,270-byte ZIP. The original local ZIP remains
unchanged, with SHA-256
`4575bfd464b5a10d6d2ad7a161f563e7035a4d9c1167f683b5a245b82151ca6c`.

Start with [BUNDLE_README.md](BUNDLE_README.md), then the
[Palomar scope report](research/palomar-einstein/REPORT.md),
[reproduction instructions](research/palomar-einstein/README.md), and
[coordinator review](research/palomar-einstein/COORDINATOR_REVIEW.md).
The other workstream's exact primary/historical material is under
[Einstein steps](research/einstein-steps/).

## Status and scope

The checkout preserves the two project workstream layouts, **192 Lean
sources**, primary documents, local proofs and counters, exact source hashes,
Python/shell controls, retained history and import paths. The latest integrated
gate at the staging prefix exited **0**: **78 successful module results**,
**16/16 mathematical controls**, the required E1/E4–E5/E6/E7/E10/E13/E14
receipts and corpus mutation controls, and **306 verified P1 receipt hashes**.
All proof sources in the selected project workstreams are byte-identical to
their supplied archive versions. Exact axioms are constrained by the gate to
`propext`, `Classical.choice`, and `Quot.sound`.

This is **finite/local, source-bounded verification**, not a full formalization
of general relativity on smooth manifolds, a complete Einstein corpus, general
covariance, physical validation or an external Palomar certification. E10 is
coordinator recovery, not acceptance of an absent member submission; m15 did
not produce an accepted final synthesis. The precise analytic and corpus gaps
are preserved rather than concealed by the green integrated receipt.

## Transfer reconciliation

The original archive's packaging can exclude regenerable build products while
some retained receipt checkers ask for source-layout files outside the selected
workspace trees. I preserved the failures and repaired only those packaging
boundaries:

1. The retained mirror baseline demands two `.olean` products which the archive
   explicitly excludes. The integration checker reconciles **exactly those two
   named generated files** and verifies every other mirror input and all 23
   independent build-ledger entries. Original mirror hashes and the original
   checker remain preserved. If the two generated files are supplied they are
   still verified, not ignored.
2. Five Python controls and the declared E1/E6/E10/E14 raw source inputs were
   restored from the retained local project. Their locations and hashes are in
   [`RESTORED_CONTROL_INPUTS.sha256`](research/palomar-einstein/provenance/packaging/RESTORED_CONTROL_INPUTS.sha256).
   Each of the 58 files was matched against its expected hash before upload.
   This does not imply that every other raw swarm file is included.
3. Regenerated caches and compiler artifacts remain unstaged. Raw historical
   log and SVG whitespace is retained, rather than rewriting original evidence.

The detailed rationale, original check, active-check diff, original/failure
reconciliation and final replay logs are under
[`provenance/packaging/`](research/palomar-einstein/provenance/packaging/).
These are source-layout repairs, not changed Lean statements, weakened axioms,
or revised source mathematics.

## Replay

The supported original entry point is
`research/palomar-einstein/scripts/gate.sh`. It uses Lean 4.35.0 and Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679`, with the recorded exact transitive
revisions and prebuilt dependency adapter. The prefix and source layout are
important. From this directory, with the matching configured toolchain:

```sh
cd research/palomar-einstein
./scripts/gate.sh
```

The gate sets network proxies to fail closed, checks resources, writes its
local artifacts and closes the logs. `--fresh` requires a genuinely
artifact-free copy. Restoring an entire new artifact-free replay is not
identical to extracting the old standalone ZIP: use the supplied restored raw
inputs as well. Earlier failed package replays are retained in the local
project; no claim is made that importing this GitHub checkout supplies Lean,
Mathlib or the VM's external prebuilt artifacts.

The repository's existing Lean 4.34.1 library and 94-theorem CI badge are
separate. This annex does not modify the root Lake target or silently expand
that badge to GR or historical workstreams.
