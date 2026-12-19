# E13 integrated lane

Scope: selected prior-art anchors, retained finite Minkowski/count algebra, and genuine two-dimensional parallel-transport conservation. No arbitrary-dimensional, ODE-existence, smooth-manifold, whole-corpus, or global-priority claim.

- Full report: `REPORT.md`
- Historical/source audit: `SOURCE_AUDIT.md`
- Declaration and scope ledger: `DECLARATIONS.tsv` (28 rows)
- Main aggregate: `PalomarEinstein/E13.lean`
- Analytic strengthening: `PalomarEinstein/E13/Transport.lean`
- Negative controls and exact fixture: `PalomarEinstein/E13/Controls.lean`
- Byte-preserved accepted sources: `Historical/E13/`
- Ricci scan/crop evidence: `evidence/`
- Final logs: `logs/`
- Hash manifests: `manifest/`

From the repository root:

```bash
bash research/palomar-einstein/e13/scripts/build_focused.sh
python3 research/palomar-einstein/e13/scripts/verify_receipts.py \
  research/palomar-einstein/e13/logs/build-focused.log
bash research/palomar-einstein/e13/scripts/check_evidence.sh
```

The dependency graph is acyclic:

```text
Historical.E13.PriorArt -> E13.PriorArt -> E13
Historical.E13.ParallelTransport -> E13.Transport -> E13.Controls -> E13
```

This is a provisional local Palomar-style development, not external Palomar certification.
