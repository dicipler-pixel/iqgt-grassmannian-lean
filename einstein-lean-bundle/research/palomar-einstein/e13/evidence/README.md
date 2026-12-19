# Ricci p.142 raster evidence

`ricci-p142.png` is PDF page 18 (printed p.142) rendered at 400 dpi from the retained primary scan hashed in `../manifest/retained-primary.sha256`. From the repository root it was reproduced with:

```bash
pdftoppm -f 18 -l 18 -singlefile -r 400 -png \
  .ultramath/smxs5s3ep/m13/sources/ricci-levi-civita-1900.pdf \
  research/palomar-einstein/e13/evidence/ricci-p142
```

The resulting 2645 x 4362 RGB PNG is byte-identical to the accepted prior render and has SHA-256 `dd566919c48ef0570232bbb48833cd69f9a207a6a7920187766401d6a02b23da`.

The crops were produced from that PNG, without contrast changes or retouching:

```python
from PIL import Image
im = Image.open("research/palomar-einstein/e13/evidence/ricci-p142.png")
im.crop((190, 2720, 2440, 2870)).save(
    "research/palomar-einstein/e13/evidence/ricci-p142-n1-line.png")
im.crop((190, 2700, 2440, 3040)).save(
    "research/palomar-einstein/e13/evidence/ricci-p142-surface-paragraph.png")
```

For the optional OCR re-check, the locally retained Tesseract 5.5.0 unpack was used without installing anything:

```bash
OCR_ROOT="$PWD/.ultramath/smxs5s3ep/m13/.scratch/ocr/root"
export LD_LIBRARY_PATH="$OCR_ROOT/usr/lib/x86_64-linux-gnu"
export TESSDATA_PREFIX="$OCR_ROOT/usr/share/tesseract-ocr/5/tessdata"
for psm in 3 6; do
  "$OCR_ROOT/usr/bin/tesseract" \
    research/palomar-einstein/e13/evidence/ricci-p142.png \
    research/palomar-einstein/e13/evidence/ricci-p142-psm${psm} \
    -l eng --psm "$psm"
done
```

The PSM 3 and PSM 6 outputs both retain the right-hand `= 1` but OCR the italic mathematical $n$ inconsistently. They are not treated as a substitute for inspecting the supplied crop. The crop and paragraph context also show $a_{12,12}$ and the reference to Gaussian surface curvature; the arithmetic correction is independently compiled in `PalomarEinstein/E13/PriorArt.lean`.

No source PDF or earlier artifact was edited. The OCR executable and trained data remain historical dependencies of the old lane, not dependencies of the integrated Lean build.
