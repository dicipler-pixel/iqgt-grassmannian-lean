# Reproducibility record

**Lane:** D7 primary-source verification, member m7, 2026-12-18.

## Checked environment and command

Working directory: `.ultramath/smxt45yqa/m7/` in the project repository.

```bash
PYTHONDONTWRITEBYTECODE=1 python3 \
  research/chern-lattice/sources/verify_sources.py \
  --source-dir .scratch/sources \
  --output research/chern-lattice/sources/verification.json
```

* Exit status: **0**.
* Result: **pass, 58 assertions**.
* Python: **3.12.14**; SymPy: **1.14.0**.
* No Lean process or Lean proof is claimed for this lane.
* `bash -n research/chern-lattice/sources/fetch_sources.sh` was also run, exit 0.

The JSON records the script and manifest hashes internally, all 58 assertion names, the exact results, and each source-body hash. `verification.json` is program output, not a hand-written theorem certificate. The elliptic periodicity, ramification count, degree, and covering-integral assertions are ordinary mathematical proofs in `LEDGER.md`, not finite-grid computations.

## Artifact hashes

* `LEDGER.md`: `207f90ae212bf4b7a04c3a12343d487afc8efb66eb1fc0eaac845a4c830f4f0e`
* `verify_sources.py`: `8bc151814d794354a33f86c9875d67db5f80f938f1b00aeb24b0e7d71cb431ce`
* `source_manifest.json`: `4ba5e55dbdac51ec0b1294a7fdb3e57b8a8870875a15058cbb36a8b9d11cf5d7`
* `verification.json`: `809cbed06c879291fcfafc95d855fa76dd4c93a7b6bc50108ee8a92edda45561`
* `fetch_sources.sh`: `89db22609248cd99d810b9af838570024616733c35c7f9522baba866d91c633e`

The previous local evidence used to calibrate and cross-check the sphere convention was `research/iqgt-ladder/layers/REPORT.md` §5, SHA-256 `35b424559a2a7497d40c527940fee022d0293dd98f6b9762648c7f541f842b88`. The sign was nevertheless recomputed directly from the projector; it was not merely inherited.

## Source cache and access boundaries

The exact source bodies and SHA-256 values are in `source_manifest.json`. The complete McMullen author PDF and all cited DLMF pages/formula endpoints were accessible and read. DLMF Version 1.2.9 (release 2026-12-15) was used. Raw HTML hashes pin the fetched bytes, including its wrapper; equation-specific TeX hashes pin the actual formulas. A later hash difference requires source review, not editing the expected hash to force a pass.

To rebuild a missing cache from the member root:

```bash
bash research/chern-lattice/sources/fetch_sources.sh
```

This uses `curl` and `pdftotext`, requires network access, and may retrieve a newer release. The shell syntax of this rebuild script was checked, but the script was not rerun as one command; its individual download and `pdftotext` operations were performed when the reviewed cache was created. The verification command above **was** rerun against that cache after the final script edit.

General Chern-class literature is not an unexamined dependency: the required top-form pullback statement is proved directly by integration over the oriented two-sheeted cover away from its four branch values. The tautological $\mathcal O(-1)$ statement in McMullen is a consistency check, not a substitute for the signed projector integral.

## Scope of computation

The exact SymPy checks cover source-byte integrity, norm and Hermitian/idempotence identities, the two-level gap, eigenline identification, target pole-chart substitution, the signed curvature, and its radial integral. They do not numerically establish $\wp$-periodicity, global degree, ramification completeness, or smoothness through fundamental-cell edges. These are proved in `LEDGER.md`; no finite-grid evidence is used.
