# Einstein Lean workstreams — one source/evidence archive

## What is here

Two existing project workstream trees, preserved under:

- `research/einstein-steps/` — the primary-text/historical-step work;
- `research/palomar-einstein/` — the integrated Palomar-style Lean architecture, reports, controls and exact source receipts.

Every `.lean` file under those two project trees is included: **39** in the first and **153** in the second, **192 total**, including the retained historical copies and provenance material. The extra code is not automatically an additional count of independent theorems. Supporting Markdown reports, Python/shell controls, manifests, package configuration, primary-text/evidence payloads and logs are retained too. The provenance directory is intentionally preserved, not reduced to a mere final theorem list.

The important source layout is byte-preserved, including nested Lake libraries, historical modules and retained receipt copies. That matters for imports and report/receipt validation.

## What is deliberately not here

- regenerable `.lake/` directories and their machine-local symlinks;
- `.olean`, `.ilean` and `.pyc` build products;
- raw swarm scratch/`.ultramath` trees outside the selected workstream/provenance trees;
- a full Lean toolchain or upstream Mathlib checkout.

These are not omissions of Lean source files. The packaging scan includes every `*.lean` under the two selected trees, regardless of old report status or role. An archive of all source files should not pretend to be a portable binary distribution of this VM's compiler and every upstream dependency.

## Existing verification evidence

Read `research/palomar-einstein/README.md`, `research/palomar-einstein/REPORT.md`, and `research/palomar-einstein/COORDINATOR_REVIEW.md` first. The existing artifact-free integrated cold gate records **78 fresh Lean roots** and **546 registered axiom-report commands**, with only `propext`, `Classical.choice`, and `Quot.sound`, Lean 4.35.0 and the recorded exact Mathlib HEAD. The `.lean` sources and that receipt history are included.

The packaging script does **not** rerun the full Einstein gate. It verifies the supplied workstream files and archive integrity rather than falsely presenting a packaging step as a new theorem-certification pass. Historical failed attempts and retained corrections are included intentionally; their logs matter.

**Scope remains finite/local and source-bounded.** The work is not a full formalization of general relativity on smooth manifolds, a complete Einstein corpus, a full differential analytic second-Bianchi proof, or physical validation. Palomar is explicitly recorded as a provisional local working standard, not external Palomar certification. E10 is a coordinator recovery, not acceptance of an absent member submission; m15 had no accepted final-synthesis submission. Those distinctions are retained in the coordinator review rather than replaced with a blanket “all solved” claim. The separate earlier Einstein workstream has its own source and coverage gaps.

## Recorded dependencies

The original environment is preserved in `research/palomar-einstein/ENVIRONMENT.json` and `research/palomar-einstein/lean-toolchain`:

- Lean `4.35.0`, compiler `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`;
- `leanprover/lean4:v4.35.0`;
- Mathlib HEAD `56a005855ea17e0b0958f73ec801ae140b0a1679`;
- the other eight exact transitive dependency revisions listed in that JSON.

The Palomar build uses a **VM-local prebuilt-artifact adapter**, not Lake `require` or a from-source Mathlib rebuild. `scripts/prepare_oleans.py` verifies the pins and exposes the installed compiled Mathlib trees through local links. A different machine must supply matching Lean and Mathlib versions/artifacts before replaying the gate; the ZIP alone does not manufacture that environment. No upstream `/opt` tree should be modified.

## Archive integrity

`BUNDLE_MANIFEST.json` records every included payload's path, byte count and SHA-256, the total Lean-file count, exclusions and toolchain facts. `SHA256SUMS` lists those payload hashes. The two metadata files used to describe the archive are checked by ZIP CRC and by the reported outer archive hash; a self-referential manifest hash is deliberately not invented.

Inside the original project, build and validate with:

```sh
python3 results/build_einstein_bundle.py
python3 results/einstein-bundle/validate_bundle.py
```

The resulting receipt is `results/einstein-lean-bundle-receipt.json`. Its observations—Lean-file equality, payload hashes, archive CRC, no unlisted entries and a second source-tree scan—are packaging checks, not a fresh full theorem gate. Run the archive validator on an existing archive with:

```sh
python3 results/einstein-bundle/validate_bundle.py results/einstein-lean-bundle.zip
```

## Extract and replay

Extract into your chosen new directory. The archive prefix is `einstein-lean-bundle`, so the integrated workstream lands at:

```text
<destination>/einstein-lean-bundle/research/palomar-einstein
```

Then, with the exact Lean/Mathlib and prebuilt dependencies above available and the inherited `LEAN_PATH` configured, from that directory run:

```sh
./scripts/gate.sh --fresh
```

Run this on an idle Lean VM when verification time is available. The existing resource guard refuses other Lean processes; for an explicitly coordinated shared slot, its documented `PALOMAR_ALLOW_SHARED=1` option permits at most one other Lean process. The packaging task does not start this resource-intensive replay.

The nested `e1/`, `e2/`, …, checkpoint copies, retained evidence and root Lake files remain under `palomar-einstein/`. Do not extract only files matching `*.lean` into a flat directory: that would lose imports, evidence paths and the original DAG.

For the original artifact-free clean-copy protocol, use the source project's documented sequence:

```sh
python3 scripts/package_files.py
python3 scripts/clean_copy.py /absolute/path/to/new-cold-repo
cd /absolute/path/to/new-cold-repo/research/palomar-einstein
./scripts/gate.sh --fresh
```

`clean_copy.py` restores declared evidence payloads by original repository-relative path and rejects integrated build artifacts. It requires the relative project layout it was written for; simply dropping lone `.lean` files elsewhere is not equivalent.

## File history and honesty

Earlier failed Lake build attempts and retained access/source caveats are deliberately present so the archive does not turn a development history into a claim of effortless portability or universal theorem validity. Read the actual accepted reports and scope notes accompanying a proof. A Lean compilation is a check of the formal statements, not an independent proof that the historical or physical interpretation matches reality.
