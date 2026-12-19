# Integration scope and preservation

The research sources and receipts were copied from the Open Math project into
this new directory without editing their mathematical claims. The integration
adds only `README.md`, this document, `chern-lattice/INDEX.md` and a link in the
repository's main README. Original generated compiled `.olean` and `.ilean`
artifacts are omitted because they can be regenerated and are compiler/cache
specific. Source, diary, report, log and exact-hash receipts are retained,
including historical unfinished scripts and failed proofs.

The earlier root package is unchanged except for the README link. These added
Lean modules have separate toolchain requirements, documented in
`chern-lattice/INDEX.md`. No root CI badge or main `lakefile.toml` declaration
has been silently expanded to cover them. Their included verification reports
are source-bounded, with raw status and axiom checks for the stated modules.
No formal manifold-degree or Chern-class bridge is claimed beyond the reports'
actual statements.

The original `results/einstein-lean-bundle.zip` is intentionally not added to
this IQGT/Grassmannian repository. The complete IQGT-ladder folder is included to keep the visual atlas's
original local manuscript, proof and verification links working. Other
unrelated research folders are not folded in.


## Larger Einstein/Palomar integration

The requested larger workstream was added under the independently tested
`einstein-lean-bundle/` prefix. Its source/evidence payloads, gate scripts and
restored raw inputs are included, without duplicating the original ZIP. That
prefix has its own integration report, input manifest and scoped gate status.
Neither workstream is an addition to the 94-theorem root library.
