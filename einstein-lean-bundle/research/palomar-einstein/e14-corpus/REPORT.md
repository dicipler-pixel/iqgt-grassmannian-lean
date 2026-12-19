# E14 — bounded corpus/access ledger and reproducibility gate

## Outcome and exact scope

E14 now has an importable, dependency-free Lean module, a generated-row consistency
check, current source hashes, explicit source/edition gaps, and expected-failure
controls. This is a **provisional local Palomar-style working standard**, not an
externally certified Palomar standard.

The strongest verified statement is deliberately narrow: the specified provisional
early-core table has **16 rows, partitioned into 14 original-facsimile-complete
rows, one original-facsimile pagination conflict, and one revised authorized
translation**. It has 15 unique present CPAE volume/document identifiers and 15
distinct Schilpp numbers. Four November 1915 documents use three Schilpp numbers.
The module verifies arithmetic on these recorded data; the offline checker verifies
the local source payloads and decisive access anchors. Neither result is a theorem
about the size of Einstein's complete bibliography or a claim that every page,
formula, or later unified-field document was mathematically audited.

The 16 rows are the four 1905 papers; the 1907 review, 1913 *Entwurf*, and 1914
formal-foundations paper; the 4, 11, 18 and 25 November 1915 papers; the 1916
Foundation and 1917 cosmology papers; *Über Gravitationswellen* and
*Prinzipielles zur allgemeinen Relativitätstheorie* in 1918; and the Lawson target
row. `INVENTORY.tsv` is the complete row-level ledger, including printed anchors,
witness paths and caveats. The two 1918 papers count separately; the 11 November
addendum counts separately despite sharing Schilpp 83 with 4 November.

## Public Lean surface and dependency boundary

Production files:

* `PalomarEinstein/E14/CorpusInventory.lean`, imported as
  `PalomarEinstein.E14.CorpusInventory`;
* `PalomarEinstein/E14.lean`, the thin umbrella imported as
  `PalomarEinstein.E14`;
* declarations in namespace `PalomarEinstein.E14.CorpusCoverage`;
* **no Lean imports** in `CorpusInventory.lean` and no inter-lane dependency or cycle.

The 20 theorems and their exact source keys/layers are listed by fully qualified
name in `DECLARATIONS.tsv`. Representative results are
`access_partition`, `cpae_ids_nodup`, `waves_bibliographic_identity`,
`foundations_bibliographic_identity`, `canonical_1918_not_adjacent_swaps`,
`november4_exact_missing_terminal_page`, and
`lawson_first_1920_access_partition`. The file also contains `#print axioms` for
every one of the 20 theorems. A theorem named
`core_access_is_not_full_corpus_coverage` combines the finite access counts; its
name is a scope warning, not a logical claim of whole-corpus incompleteness.

`tools/render_lean.py` regenerates the Lean document data from `INVENTORY.tsv`.
The default check is non-mutating and requires byte equality; generation requires
an explicit `--write`. Thus a TSV edit cannot silently leave stale Lean constants.
The checker also rejects an omitted axiom report, undeclared theorem, unknown ledger
source key, `sorry`, `sorryAx`, `admit`, `native_decide`, or an `axiom` declaration.
Only ordinary kernel `by decide` proofs are used.

## Source-fidelity findings

### 1. Exact 4 November 1915 terminal-page conflict

Princeton's cumulative *List of Writings, 1891–1921* records
*Sitzungsberichte* 1915, pp. 778–786, CPAE 6.21, documentary pp. 214–224.
Retained INSPIRE record 42608 independently records `number_of_pages = 9` and
`page_start/page_end = 778/786`. In contrast, the actual retained ADS PDF has
**8 PDF pages**, and `pdftotext -f 8 -l 8 -layout` shows the last printed header
**785**, with the text reaching (21a)/(22a). The page arithmetic is
$786-778+1=9$ versus $785-778+1=8$.

The exact missing witness is therefore printed **p. 786** (or a complete offprint
that establishes its contents). It cannot be presumed blank. The row remains
`originalFacsimilePaginationConflict`, and
`november4TerminalGap = ⟨778, 786, 785, 8⟩` records only the measured data.
Relevant current SHA-256 values:

* ADS PDF: `d7322a4a2f870741c7883bb21877159a2076752eafa53290bc274a20516eaf0a`;
* CPAE writings PDF: `573280178655ea519e61fbc0d2163414f118488afb6d76651105842aba7cd778`;
* INSPIRE JSON: `b27c782c8a3304f8ecb75bde79acd903011b9596e0a997378f0066bd158d6a37`.

### 2. Canonical 1918 bibliography and CPAE separation

The retained Schilpp bibliography OCR, directly inspected around its printed
pp. 707–708, gives:

| Schilpp | Publication | E14 use |
|---|---|---|
| 112 | *Prinzipielles zur allgemeinen Relativitätstheorie*, pp. 241–244 | `1918-foundations` |
| 113 | *Lassen sich Brechungsexponenten ... Röntgenstrahlen ...?*, pp. 86–87 | different article; negative control |
| 119 | *Gravitationswellen*, pp. 154–167 | `1918-waves` |
| 120 | *Kritisches zu einer von Hrn. de Sitter ...*, pp. 270–272 | different article; negative control |

Princeton separately assigns **CPAE 7.1, pp. 11–28**, to *Gravitationswellen* and
**CPAE 7.4, pp. 37–44**, to *Prinzipielles*. `CROSS_INDEX.tsv` cannot interchange
these numbering systems, and Lean explicitly rejects the 112/119 and 7.1/7.4 swaps.
Schilpp OCR SHA-256 is
`902245b4c9e36855d0cb2ea41cb775ce41f75418830c28e03e88f1e964dbd390`.
The two original article PDFs have SHA-256
`1c2a257b5f074b11840ba3c7c9f036c024acdd85936296f54258ffb4225cdb34`
(*Prinzipielles*) and
`717bb77809585e5c63bd8f287354a230885b65479b8c93a6e82b40a65e035eeb`
(waves). OCR is used for bibliographic navigation, not as equation-glyph evidence.

### 3. Lawson: electronic access is not first-print facsimile equivalence

The core row remains `authorizedTranslationRevision`: PG #30155's header says
“Original publication ... 1924” and “this revised edition: 1924.” It transmits
Appendices I–IV and says Appendix V is omitted because of copyright restrictions.
Current hashes are text
`86ed8156239455cbb6ed33e06097707d3ab7c40d46e9aa5ff32d3c3f94ef68fd`
and HTML `18597624dcce41dd6e120492fba1c74da4b7e505764ad86d730b624bbfb25738`.

A cross-lane correction to the old lane-local access note is necessary. Earlier E5
**did retain full PG #5001 electronic HTML**, so “no first-1920 electronic text is
accessible anywhere” would now be false. The #5001 catalogue identifies original
publication Methuen 1920; SHA-256 is
`0531e14ff4d1e009fc76cab2d204a869a3faaf942814119c37d03e24c4c8fad1`.
The HTML has all 32 chapter IDs and Appendix I–IV IDs, but its own colophon says it
was modernly edited and completely reviewed against the **1921** edition; its
Appendix IV begins “Since the publication of the first edition ...”. Its SHA-256 is
`acde535167f6553af9e646f0301d83cf3e3b3978c4bae8170a34091455897c6d`.
The retained print facsimile is a **1921 Henry Holt** witness, not an untouched 1920
Methuen impression; SHA-256 is
`39e74de07afc3eb9d98605957e0fa486896d9fe0851b18a12ddbf5580910538a`.

Consequently E14 now records **one edited first-1920-catalogued electronic witness
and zero verified untouched Methuen-1920 facsimiles**. This does not change the
14+1+1 core-row partition. Exact first-print equivalence, Appendix IV print
provenance, Appendix V coverage, and collation against later printings remain open.
This supersedes only the stale global implication of old E14's #5001 404 note, not
the retained report itself or E5's more precise edition analysis.

### 4. Other retained limits

The 1913 row certifies the retrieved Teubner separate-printing composite, not a
separately collated copy of both journal ranges. The 1916 journal and Barth offprint
remain distinct witnesses. Original articles, authorized translations, revised
electronic texts and reprints are never silently substituted for one another.
`GAPS.tsv` separately records the *Entwurf* journal-collation limit, omitted Lawson
Appendix V, and the non-claim of whole-corpus mathematical coverage.

A targeted read-only scan of current E4/E5 artifacts found no new Lawson edition
promotion; a targeted current E6 scan found no 113/120 bibliography relabeling.
These targeted checks are not claimed as independent reviews of those lanes'
mathematical proofs. Earlier E1, IQGT/UPG/Yamagishi files and all prior reports were
left untouched; E14 makes no analogous QGT claim.

## Reproducible receipts

All decisive commands were run from the actual mirrored lane
`research/palomar-einstein/e14-corpus/`, using:

```bash
export REPO=/workspace/nucleus/work/projects/p-e83e9260e97547f7bd74006cb6b6328f/repo
cd "$REPO/research/palomar-einstein/e14-corpus"
python3 tools/check_inventory.py --lane-root . --repo-root "$REPO"
python3 tools/negative_controls.py --lane-root . --repo-root "$REPO"
python3 tools/lean_controls.py --lane-root .
python3 tools/clean_copy_check.py --lane-root . --repo-root "$REPO"

# P1 owns the root manifest and the already-prepared prebuilt-olean adapter.
cd "$REPO/research/palomar-einstein"
lake build +PalomarEinstein.E14.CorpusInventory
lake build +PalomarEinstein.E14
lake build E14Corpus
```

`/usr/bin/time -f 'elapsed_s=%e,maxrss_kb=%M'` wrapped the logged invocations.
No command fetched the network or installed anything. Python uses only the standard
library; the source-anchor check requires local `pdfinfo` and `pdftotext`. Lean
reports `Lean 4.35.0`, compiler commit
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`; P1's active mathlib HEAD is
`56a005855ea17e0b0958f73ec801ae140b0a1679`, although this module imports no
Mathlib and no cross-version build is claimed.

| Log | Actual result | Elapsed / peak RSS |
|---|---|---|
| `logs/inventory-audit.log` | exit 0; 16 rows; 41/41 current source hashes; all source anchors and 20 declaration rows PASS | 0.15 s / 47,900 KiB |
| `logs/manifest-negative-controls.log` | exit 0; 10 targeted corruptions all rejected | 0.55 s / 22,192 KiB |
| `logs/lean-controls.log` | module and umbrella exit 0; 20/20 `does not depend on any axioms`; five false propositions rejected by kernel `decide` | 2.07 s / 495,152 KiB |
| `logs/clean-copy-gate.log` | exit 0; all three gates rerun in a new repository made only from this lane and its 41 declared sources | 3.41 s / 495,292 KiB |
| `logs/lake-build.log` | actual root Lake inventory, umbrella and `E14Corpus` builds each exit 0; 20 no-axiom reports replayed | 1.13 s / 482,900 KiB; 1.77 s / 457,964 KiB; cached library check 0.45 s / 103,944 KiB |

The cold-copy check excluded logs, scratch data and all `.olean` files, copied the
41 source payloads to a fresh repository root, rebuilt both Lean files with `lean
-j1`, reran all clean/negative checks, and removed the temporary repository. This is
a bounded **closed-source-set cold copy**, not a claim to have cloned unrelated
project history. Main Lean source SHA-256 is
`8e1f3ba8b321b7681d6545fd91585e92767778ce7fa02d6187e8e93d09d318c3`;
umbrella SHA-256 is
`4d69ab75edd36747ac56cf88a8018ced102935a386bbd75abc8c8bc38d242694`.

The positive Lean output has no linter warnings. All `error:` lines in
`logs/lean-controls.log` are separately enumerated, expected failures, each checked
for a nonzero exit and the kernel diagnostic that `decide` proved the false
proposition false. Import/syntax failures are not accepted as semantic controls.

### Negative controls actually exercised

Manifest mutations: promoting 4 November to complete; changing waves to Schilpp
113; assigning foundations the duplicate CPAE 7.1 and the nonduplicate but wrong
7.2; promoting Lawson to complete; closing the first-1920 gap; corrupting the
4-November source hash; leaving a stale Lean row; deleting one `#print axioms`; and
deleting the whole-corpus non-coverage bound. Lean semantic controls attempt to
prove all 16 facsimiles complete, waves = Schilpp 112, foundations = CPAE 7.1,
retrieved terminal page = 786, and Lawson = original-facsimile complete. Every claim
fails for the stated semantic reason.

## Accepted inputs and non-editing provenance

The retained inputs used as evidence, not rewritten into an API specification by
fiat, include old E14 `INVENTORY.tsv` SHA-256
`8a79581ac0dc6853416f8c6de8990c4f1daff0296c2d9c57a789367a4433e261`,
`Lean/CorpusInventory.lean`
`4716319af688df02c9b70f71698d77ff8d6803fd0eca58fb818ed4c0c8a15729`,
and old validator
`2b4fa4790a8a12e338ca156af3729d56eb6fc9b508e76589d52a6b19e8945ba0`.
Previous synthesis `REPORT.md` was hashed as
`9f390399483a57b9cc7aa2ecf21baf1384dfbf17830872d3296e834576c00ef7`.
The old source payloads remain in place. `SOURCES.tsv` upgrades their paths to
repository-relative references and verifies the bytes actually present now. No
previous file is edited by the new checker.

`DELIVERABLES.sha256` lists the final report, ledgers, Lean sources, tools and
receipts. Member directory `.ultramath/smxszekzx/m14/` mirrors these files. E14 did
not edit P1's root manifest, another lane's files, attachments, audit/results,
historical trajectory mappings, or the corrected E1 artifacts. P1 subsequently
added `E14Corpus` with `srcDir = "e14-corpus"` and imported `PalomarEinstein.E14`.
This member then ran the actual root Lake targets listed above: inventory, umbrella
and combined-library statuses are all zero. The built root `lakefile.toml` SHA-256
was `3f6798b43e832d3ee2e95aa98e179e1201527ab8bbca9db14677b3bb61795b6e`.
This verifies E14 in the integrated library target; it is not a claim that this
member rebuilt every other lane or ran the final all-lane adversarial gate.

For resource coordination, the Lake components were launched singly only when at
most one other active Lean/Lake process was observed. An initial stricter wait for
zero active compilers expired after 180 seconds and returned status 75 **without
launching any build**; it is not represented as a passing test. The successful
receipt uses the subsequent bounded single-module runs. The Lake invocations used
`MATHLIB_NO_CACHE_ON_UPDATE=1` and loopback-disabled HTTP(S)/all proxies, so no
network mutation or dependency update was available to the build.
