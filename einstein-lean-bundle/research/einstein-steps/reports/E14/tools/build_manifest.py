#!/usr/bin/env python3
"""Validate the bounded inventory against Lean and hash local source payloads."""
from pathlib import Path
import csv, hashlib, json

ROOT = Path.cwd()
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
with (ROOT / "INVENTORY.tsv").open(encoding="utf-8", newline="") as f:
    rows = list(csv.DictReader(f, delimiter="\t"))
assert len(rows) == len({r["key"] for r in rows}) == 16
counts = {s: sum(r["access"] == s for r in rows) for s in {r["access"] for r in rows}}
assert counts == {"originalFacsimileComplete": 14,
                  "originalFacsimilePaginationConflict": 1,
                  "authorizedTranslationRevision": 1}
assert sum(bool(r["cpae"]) for r in rows) == 15
november = [r for r in rows if r["year"] == "1915"]
assert len(november) == 4 and len({r["schilpp"] for r in november}) == 3
assert len({r["schilpp"] for r in rows}) == 15
lean = (ROOT / "Lean/CorpusInventory.lean").read_text(encoding="utf-8").splitlines()
for row in rows:
    matches = [line for line in lean if f'⟨"{row["key"]}",' in line]
    assert len(matches) == 1, (row["key"], len(matches))
    line = matches[0]
    assert f', {row["year"]}, {row["schilpp"]},' in line, row["key"]
    cpae = f'some ({row["cpae"].replace(".", ", ")})' if row["cpae"] else "none"
    assert cpae in line, (row["key"], cpae)
    assert f'.{row["access"]}⟩' in line, row["key"]
    for evidence in row["evidence_files"].split(";"):
        assert (ROOT / evidence).is_file(), evidence

urls = {
"sources/primary/1905_17_132-148.pdf":"https://www.physik.uni-augsburg.de/annalen/history/einstein-papers/1905_17_132-148.pdf",
"sources/primary/1905_17_549-560.pdf":"https://www.physik.uni-augsburg.de/annalen/history/einstein-papers/1905_17_549-560.pdf",
"sources/primary/1905_17_891-921.pdf":"https://www.physik.uni-augsburg.de/annalen/history/einstein-papers/1905_17_891-921.pdf",
"sources/primary/1905_18_639-641.pdf":"https://www.physik.uni-augsburg.de/annalen/history/einstein-papers/1905_18_639-641.pdf",
"sources/primary/1916_49_769-822.pdf":"https://www.physik.uni-augsburg.de/annalen/history/einstein-papers/1916_49_769-822.pdf",
"sources/primary/1918_55_241-244.pdf":"https://www.physik.uni-augsburg.de/annalen/history/einstein-papers/1918_55_241-244.pdf",
"sources/primary/E-1907.pdf":"https://www.soso.ch/wissen/hist/SRT/E-1907.pdf",
"sources/primary/1914SPAW-1030-1085-formale-grundlage.pdf":"https://articles.adsabs.harvard.edu/pdf/1914SPAW......1030E",
"sources/primary/1915SPAW-778-786-zur-allgemeinen.pdf":"https://articles.adsabs.harvard.edu/pdf/1915SPAW.......778E",
"sources/primary/1915SPAW-799-801-nachtrag.pdf":"https://articles.adsabs.harvard.edu/pdf/1915SPAW.......799E",
"sources/primary/1915SPAW-831-839-perihelbewegung.pdf":"https://articles.adsabs.harvard.edu/pdf/1915SPAW.......831E",
"sources/primary/1915SPAW-844-847-feldgleichungen.pdf":"https://articles.adsabs.harvard.edu/pdf/1915SPAW.......844E",
"sources/primary/1917SPAW-142-152-kosmologische.pdf":"https://articles.adsabs.harvard.edu/pdf/1917SPAW.......142E",
"sources/primary/1918SPAW-154-167-gravitationswellen.pdf":"https://articles.adsabs.harvard.edu/pdf/1918SPAW.......154E",
"sources/primary/e-rara-155030-foundation-offprint.pdf":"https://www.e-rara.ch/zut/download/pdf/32675509",
"sources/primary/e-rara-155030-foundation-offprint-ocr.txt":"https://www.e-rara.ch/zut/download/ftpack/plain/32675509",
"sources/primary/gutenberg-30155.txt":"https://www.gutenberg.org/cache/epub/30155/pg30155.txt",
"sources/primary/gutenberg-30155.html":"https://www.gutenberg.org/files/30155/30155-h/30155-h.htm",
"sources/primary/Einstein-Feldgleichungen.djvu":"https://commons.wikimedia.org/wiki/Special:Redirect/file/Einstein-Feldgleichungen.djvu",
"sources/cpae/princeton-writings-1891-1921.pdf":"https://assets.press.princeton.edu/books/einstein11/writings.pdf",
"sources/cpae/vol2-trans-154.html":"https://web.archive.org/web/20190726080458id_/https://einsteinpapers.press.princeton.edu/vol2-trans/154",
"sources/cpae/vol2-trans-186.html":"https://web.archive.org/web/20190726080501id_/https://einsteinpapers.press.princeton.edu/vol2-trans/186",
"sources/cpae/vol6-trans-160.html":"https://web.archive.org/web/20190724012354id_/https://einsteinpapers.press.princeton.edu/vol6-trans/160",
"sources/secondary/wikipedia-scientific-publications.raw.txt":"https://en.wikipedia.org/w/index.php?title=List_of_scientific_publications_by_Albert_Einstein&action=raw",
"sources/secondary/wikisource-albert-einstein.html":"https://de.wikisource.org/wiki/Albert_Einstein",
"sources/secondary/zenodo-7092832.json":"https://zenodo.org/api/records/7092832",
"sources/secondary/inspire-42608.json":"https://inspirehep.net/api/literature/42608",
}
zenodo = json.loads((ROOT / "sources/secondary/zenodo-7092832.json").read_text())
urls["sources/primary/zenodo-7092832-entwurf.pdf"] = zenodo["files"][0]["links"]["self"]
records = []
for path in sorted((ROOT / "sources").rglob("*")):
    if not path.is_file() or path.name in {"SOURCES.tsv", "SHA256SUMS"}:
        continue
    relative = path.relative_to(ROOT).as_posix()
    url = urls.get(relative, "")
    records.append({"path": relative,
                    "role": "downloaded-payload" if url else "derived-text-or-local-extraction",
                    "url": url, "sha256": sha(path)})
with (ROOT / "sources/SOURCES.tsv").open("w", encoding="utf-8", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=["path", "role", "url", "sha256"], delimiter="\t", lineterminator="\n")
    writer.writeheader(); writer.writerows(records)
with (ROOT / "sources/SHA256SUMS").open("w", encoding="utf-8") as f:
    for r in records:
        f.write(f'{r["sha256"]}  {r["path"]}\n')
print(f"validated_rows={len(rows)}")
print(f"complete_facsimiles={counts['originalFacsimileComplete']}")
print(f"pagination_conflicts={counts['originalFacsimilePaginationConflict']}")
print(f"authorized_translation_revisions={counts['authorizedTranslationRevision']}")
print(f"cpae_identified={sum(bool(r['cpae']) for r in rows)}")
print(f"distinct_schilpp={len({r['schilpp'] for r in rows})}")
print(f"november_documents={len(november)} november_schilpp={len({r['schilpp'] for r in november})}")
print(f"source_files_hashed={len(records)}")
print("Lean row/key/identifier/status consistency: PASS")
