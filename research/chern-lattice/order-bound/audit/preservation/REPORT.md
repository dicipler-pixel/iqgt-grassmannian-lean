# Accepted-artifact preservation audit

This is a hash-preservation check, not a new compilation claim and not an
integration of `order-bound` candidates.

From the repository root I ran, serially and without invoking Lean:

```text
sha256sum -c research/chern-lattice/global-lean/accepted-first-stage.sha256
sha256sum -c research/chern-lattice/global-lean/differential-final.sha256
sha256sum -c research/chern-lattice/global-lean/elliptic-alternative-final.sha256
```

The output is preserved verbatim in this directory. Current status:

* `differential-final.sha256`: **all entries OK, exit 0**.
* `elliptic-alternative-final.sha256`: **all entries OK, exit 0**. This covers
  the seven integrated global Weierstrass modules, the elliptic library probes,
  their reports/verifier/receipts, and the accepted alternative files.
* `accepted-first-stage.sha256`: **every mathematical source, report, output,
  and verifier entry is OK except one entry, the differential `verify.sh`**.
  That one expected mismatch is the already documented project-facing replay
  path correction. The current file matches the later
  `differential-final.sha256` identity (`d0fe37a…8f4cadd0`), while the original
  first-stage manifest still records `6ea21d51…1f14bc2`. All theorem sources,
  `GlobalDifferential.lean`, `ProjectorBridge.lean`, the differential report,
  all 70-lemma periodic-model files, the elliptic probes/report, and the exact
  adversarial-computation files retain their first-stage hashes.

Accordingly the raw `accepted-first-stage=1` status must not be reported as an
undifferentiated preservation pass, nor as damage to a theorem source. The
precise statement is one intentional, separately certified verifier-only
revision; the later phase manifests pass completely. `STATUS.md` explicitly
records this public replay-path correction and unchanged theorem-source/report
hashes.

The original unaccepted Regularity draft remains SHA-256
`5919f20ad194f6aa77b5c98251ade0297111e43eac198397f2c14318013ed66d` and is
byte-identical to `order-bound/differential/provenance/Regularity.original.txt`.
The independent corrected candidate is elsewhere and has not overwritten this
history.
