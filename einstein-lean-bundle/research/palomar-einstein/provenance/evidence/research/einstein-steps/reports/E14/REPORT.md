# E14 — bounded corpus coverage and access inventory

## Outcome

A 16-document provisional early-relativity core is now identified and locally inventoried, with exact CPAE identifiers/page spans and separate original-edition anchors. **This is not a complete Einstein bibliography and not a claim of complete mathematical coverage.**

The defensible access count is:

| Status | Count | Meaning |
|---|---:|---|
| `originalFacsimileComplete` | **14** | Original-language witness retrieved; printed extent checked without a known terminal gap. |
| `originalFacsimilePaginationConflict` | **1** | The 4 Nov 1915 ADS file ends at p. 785 although authoritative metadata gives 778–786. |
| `authorizedTranslationRevision` | **1** | Gutenberg #30155 supplies Lawson's revised **1924** authorized translation, not an unqualified 1920 witness. |
| **Total bounded core** | **16** | Four 1905 papers; 1907, 1913, 1914; four November 1915 documents; 1916, 1917; two 1918 papers; Lawson. |

Additional identifier counts: **15/16 CPAE-document mappings** (all 15 pre-1921 core documents), **15 distinct Schilpp numbers** across 16 rows, and **four November documents but three November Schilpp numbers**. Schilpp numbers are retained as cross-index metadata, not treated as one-to-one document IDs.

No percentage is reported for Einstein's entire scientific corpus. The later unified-field corpus and the whole Schilpp bibliography were not completely inventoried here, and the original Schilpp bibliography pages were not accessed. Consequently a “complete total” would be invented.

## Evidence grades and non-claims

1. **CPAE IDs:** checked against Princeton University Press, *List of Writings, 1891–1921*, a cumulative list compiled from the first ten CPAE volumes. The list gives original bibliographic references, documentary volume/document IDs and documentary-edition pages. Local PDF SHA-256: `573280178655ea519e61fbc0d2163414f118488afb6d76651105842aba7cd778`.
2. **Full-text access:** means that a named original facsimile or a specifically identified revised translation is present locally, not merely that an abstract or search result was found.
3. **Page checks:** inclusive printed spans, embedded text where available, and first/last-page OCR spot checks were used. OCR is navigation evidence only; it visibly misreads digits, Fraktur and formulas. No equation is certified from OCR alone.
4. **Schilpp numbers:** taken from the saved cross-index table, whose own bibliography points to P. A. Schilpp (ed.), *Albert Einstein: Philosopher–Scientist*, bibliography pp. 694–730. Those original pages were **not read**. Schilpp IDs must not be promoted to primary-facsimile-verified metadata.
5. **Coverage:** this lane does not claim that every line or even every page was mathematically audited. Proof claims belong to the topic lanes. The status counts in this report quantify document/access coverage only.
6. Gutenberg, later reprints, English translations, offprints and journal articles are distinct witnesses; none silently substitutes for another.

## Core ledger

`INVENTORY.tsv` is the full row-level ledger, including local evidence and caveats. Status abbreviations below: **F** = complete original facsimile, **P** = pagination conflict, **T** = later authorized-translation revision.

| Core key | Schilpp | CPAE document and CPAE pages | Original publication anchor | Access |
|---|---:|---|---|:---:|
| 1905 light | 7 | 2.14, 149–169 | *Annalen der Physik* (4) 17, 132–148 | F |
| 1905 Brownian motion | 8 | 2.16, 223–236 | *Annalen der Physik* (4) 17, 549–560 | F |
| 1905 electrodynamics | 9 | 2.23, 275–310 | *Annalen der Physik* (4) 17, 891–921 | F |
| 1905 mass–energy | 10 | 2.24, 311–315 | *Annalen der Physik* (4) 18, 639–641 | F |
| 1907 relativity review | 21 | 2.47, 432–488 | *Jahrbuch der Radioaktivität und Elektronik* 4, 411–462; corrections in 5, 98–99 (1908) | F |
| 1913 *Entwurf* | 53 | 4.13, 302–343 | CPAE witness: Teubner, Leipzig, 1913; journal witness: *Zeitschrift für Mathematik und Physik* 62, 225–244 / 245–261 | F* |
| 1914 formal foundations | 70 | 6.9, 72–130 | Prussian Academy, *Sitzungsberichte* 1914, 1030–1085 | F |
| 4 Nov 1915 | 83 | 6.21, 214–224 | *Sitzungsberichte* 1915, 778–786 per CPAE/INSPIRE | **P** |
| 11 Nov 1915 addendum | 83 | 6.22, 225–229 | *Sitzungsberichte* 1915, 799–801 | F |
| 18 Nov 1915 Mercury | 84 | 6.24, 233–243 | *Sitzungsberichte* 1915, 831–839 | F |
| 25 Nov 1915 field equations | 85 | 6.25, 244–249 | *Sitzungsberichte* 1915, 844–847 | F |
| 1916 Foundation journal | 89 | 6.30, 283–339 | *Annalen der Physik* (4) 49, 769–822 | F |
| 1917 cosmology | 107 | 6.43, 540–552 | *Sitzungsberichte* 1917, 142–152 | F |
| 1918 gravitational waves | 119 | 7.1, 11–28 | *Sitzungsberichte* 1918, 154–167 | F |
| 1918 foundations | 112 | 7.4, 37–44 | *Annalen der Physik* (4) 55, 241–244 | F |
| Lawson translation | 130 | — | Methuen authorized English translation, 1920; local #30155 is the revised 1924 text | **T** |

`*` The 1913 F row certifies the retrieved Teubner separate-printing witness used by CPAE, not an independently checked copy of the journal issue. The Zenodo PDF has 91 pages combining a facsimile and a text rendition. The closing postscripts must not be assigned silently to the journal pagination.

The two 1918 rows also match the files selected by E6, resolving the brief's ambiguous “1918 geometric/motion” label into the gravitational-waves paper and *Prinzipielles zur allgemeinen Relativitätstheorie*, not the later *Geometrie und Erfahrung* (1921; CPAE 7.52, 382–405).

## Corrections and edition conflicts

### 1. November 1915: four documents, not three and not five

The four-document sequence is:

- **4 Nov:** CPAE 6.21, pp. 778–786;
- **11 Nov:** CPAE 6.22, pp. 799–801;
- **18 Nov:** CPAE 6.24, pp. 831–839;
- **25 Nov:** CPAE 6.25, pp. 844–847.

Schilpp 83 covers the first **two** CPAE documents. A row count keyed naively by Schilpp therefore collapses the addendum. Conversely, adding Schilpp 82, *Grundgedanken der allgemeinen Relativitätstheorie und Anwendung dieser Theorie in der Astronomie*, p. 315, as if it were one of these four would inflate the sequence. It is retained outside the four-document core.

### 2. The 4 November terminal page is genuinely unresolved

CPAЕ's list and INSPIRE record 42608 give 778–786 and nine pages. INSPIRE metadata: `page_start=778`, `page_end=786`, `number_of_pages=9`. The ADS PDF (`1915SPAW.......778E`) has eight pages and its last page is headed **785**. Secondary scholarship also cites p. 786, so calling that page blank is not justified. The last retrieved text reaches equations (21a)/(22a) and the coordinate-adapted-system discussion. E4 independently holds the same eight-page file and likewise does not supply the missing terminal page.

**Required missing witness:** a verified image of original p. 786 (or a complete offprint establishing its contents). The row remains P until then.

### 3. *Entwurf*: journal and separate printing are different witnesses

CPAE 4.13 cites Teubner 1913 at documentary pages 302–343; the secondary cross-index separately gives the journal's two page ranges 225–244 and 245–261. The locally retrieved separate-printing composite includes closing postscripts. Quotes and equation anchors must identify whether they are from the journal issue or the separate printing and must not slide one pagination onto the other.

### 4. The 1914 last page is 1085 in the actual scan

Some metadata gives 1030–1084. CPAE gives 1030–1085, and the ADS PDF has 56 pages with final page explicitly headed 1085. The retained anchor is therefore 1030–1085, with the discrepancy recorded rather than normalized away.

### 5. The 1916 Foundation has both a journal and a Barth offprint witness

The Augsburg *Annalen* PDF is the 54-page journal item. ETH e-rara DOI `10.3931/e-rara-155030` identifies a separate Leipzig Barth 1916 offprint; its title/header explicitly says *Sonderdruck aus den “Annalen der Physik” Band 49, 1916*. The offprint record says 64 pages; the repository-generated PDF has 77 pages including added covers/blanks. This distinction is retained in `INVENTORY.tsv`.

### 6. Popular book: completion/preface versus imprint

Princeton's list enters CPAE 6.42 under Dec 1916 but cites *Über die spezielle und die allgemeine Relativitätstheorie (Gemeinverständlich)*, Vieweg, Braunschweig, **1917**, pp. 420–539. “Written/prefaced Dec 1916” and “published in the 1917 Vieweg imprint” are separate facts.

### 7. Gutenberg #30155 is not a pure first-1920 edition record

The downloaded header states:

- `Original publication: Methuen & Co Ltd,, 1924`;
- `Written: 1916 (this revised edition: 1924)`;
- Lawson's authorized translation;
- Appendix IV present, Appendix V listed but explicitly omitted for copyright reasons.

It also contains a 1924 Adams observation note. It is valid evidence for the **1924 revised Lawson text**, not unqualified evidence for the first 1920 printing. The cached, `/ebooks/` and legacy paths tried for the linked #5001 text returned 404. Thus first-1920 text/facsimile equivalence remains an access/edition hole.

## Source and access holes actually encountered

| Route | Result and exact implication |
|---|---|
| Live CPAE `/vol*-doc/` and `/vol*-trans/` links | Resolve to the new generic Einstein Database access/marketing page rather than the requested document. Three older page captures were saved before the archive route rate-limited access; no current full CPAE access is claimed. |
| `web.archive.org` | Subsequent archived CPAE page requests returned HTTP 429. Requests were stopped; no alternative timestamp was used to evade the limit. |
| CERN CDS record 632319 | Anubis anti-bot/JavaScript challenge. No bypass attempted. |
| HathiTrust Entwurf PDF endpoint | HTTP 403; no access. Zenodo DOI `10.5281/zenodo.7092832` supplied a separate facsimile/transcription instead. |
| MPIWG DLC | Connection timeouts for metadata/resolver paths. |
| MPIWG Echo | Redirected `md.mpiwg-berlin.mpg.de` document URL returned HTTP 403. |
| e-rara search | Browser-verification page. The separately known DOI record and its direct PDF/OCR downloads did succeed; search access is not claimed. |
| SciX/ADS scan manifest | Human-verification/CAPTCHA response (HTTP 405). The direct ADS article PDF endpoint already supplied the other Academy articles; no CAPTCHA workaround was attempted. |
| Commons search API | Repeated `cirrussearch-too-busy-error`; the direct known Feldgleichungen DjVu URL did succeed. |
| Princeton `bibliography.pdf` guess | HTTP 403. The independently published `writings.pdf` succeeded and is the authoritative index used here. |
| Schilpp original bibliography | No edition scan/full text read. Schilpp metadata remains secondary and incomplete as a whole-corpus index. |

## Lean artifact and actual build

`Lean/CorpusInventory.lean` uses namespace `EinsteinSteps.CorpusCoverage`. It proves the 14+1+1 access partition, uniqueness of all 15 CPAE identifiers, 16 total rows/15 distinct Schilpp IDs, and the November 4-document/3-Schilpp distinction. It explicitly does not assert whole-corpus or mathematical completion.

Executed from `.ultramath/smxs5s3ep/m14/`:

```text
lean Lean/CorpusInventory.lean
```

Toolchain in the log: **Lean 4.35.0**, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`. Exit status: **0**. Every `#print axioms` query reports `does not depend on any axioms`; there is no `sorry`, `native_decide` or custom axiom. The successful implementation uses only Lean's default environment (including a small local `uniqueNats`) and `by decide`; no cross-version pin or native computation was used.

Build artifacts:

- `logs/corpus-inventory-lean.log`
  SHA-256 `614362201d952dcbec8a4ca0e2fd46ca006b49940f00bf312d0945b780fee7d5`
- `Lean/CorpusInventory.lean`
  SHA-256 `4716319af688df02c9b70f71698d77ff8d6803fd0eca58fb818ed4c0c8a15729`

A first `import Mathlib` development attempt exceeded its five-minute command limit and was not retained as a successful build. The final dependency-light file was recompiled from scratch and its complete log is reported above.

## Reproducibility and files

- `INVENTORY.tsv`: 16 source-of-truth rows.
- `tools/build_manifest.py`: validates row counts, all Lean keys/IDs/statuses and evidence paths; writes `sources/SOURCES.tsv` and `sources/SHA256SUMS`.
- `logs/inventory-audit.log`: `validated_rows=16`, `source_files_hashed=36`, `Lean row/key/identifier/status consistency: PASS`.
- `sources/SOURCES.tsv`: source role, exact URL where applicable, and SHA-256 for all 36 downloaded/derived source files.
- `sources/SHA256SUMS`: hashes of those same files.
- `logs/facsimile-spotcheck.txt`: raw first/last-page OCR navigation evidence, with mathematical OCR explicitly not certified.
- `logs/deliverable-hashes.sha256`: hashes of the ledger, Lean file, validator and core manifests.
- `REPORT.md`: this report.

Re-run from this member directory:

```bash
python3 tools/build_manifest.py
lean Lean/CorpusInventory.lean
```

The source payloads are retained under `sources/primary/`, `sources/cpae/`, and `sources/secondary/`. Secondary indexes are separated from original text. No proof strengthening or prior-art narrowing is claimed by this lane.

## Shared mirror

The report and core artifacts are mirrored under `research/einstein-steps/reports/E14/`; the Lean source is at `research/einstein-steps/Lean/E14/CorpusInventory.lean`. The latter was independently compiled with its absolute project-root path under Lean 4.35.0, exiting 0 with no axioms. Its log is `reports/E14/logs/mirror-lean.log`, whose bytes and SHA-256 coincide with the member build log above (`614362201d952dcbec8a4ca0e2fd46ca006b49940f00bf312d0945b780fee7d5`). The initial mirror command's relative path was wrong and produced no successful build claim; the absolute-path command is the retained mirror check.
