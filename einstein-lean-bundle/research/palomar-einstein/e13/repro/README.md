# E13 cold-copy Lake reproduction

The actual cold-copy run is logged in `../logs/clean-copy-lake.log`. It used a new member-owned directory containing no project `.olean` files, the six delivered Lean sources, the root `ENVIRONMENT.json` and `lean-toolchain`, P1's unchanged `check_environment.py`/`prepare_oleans.py`, and the `lakefile.toml` beside this document. Every copied Lean source was compared byte-for-byte with the delivered source. It was a source-only clean copy, not a fresh git clone.

Equivalent layout and commands (`DEST` must name a new directory):

```bash
ROOT="$PWD/research/palomar-einstein"
DEST=/replace/with/a/new/e13-clean-copy
mkdir -p "$DEST/scripts" "$DEST/manifests" \
  "$DEST/e13/Historical/E13" "$DEST/e13/PalomarEinstein/E13"
cp "$ROOT/ENVIRONMENT.json" "$ROOT/lean-toolchain" "$DEST/"
cp "$ROOT/scripts/check_environment.py" \
   "$ROOT/scripts/prepare_oleans.py" "$DEST/scripts/"
cp "$ROOT/e13/repro/lakefile.toml" "$DEST/lakefile.toml"
for f in \
  Historical/E13/PriorArt.lean \
  Historical/E13/ParallelTransport.lean \
  PalomarEinstein/E13/PriorArt.lean \
  PalomarEinstein/E13/Transport.lean \
  PalomarEinstein/E13/Controls.lean \
  PalomarEinstein/E13.lean
do
  cp "$ROOT/e13/$f" "$DEST/e13/$f"
  cmp "$ROOT/e13/$f" "$DEST/e13/$f"
done
test "$(find "$DEST/e13" -name '*.olean' | wc -l)" -eq 0
cd "$DEST"
python3 scripts/prepare_oleans.py
lake build E13PriorArt
```

The adapter verifies the exact Lean/mathlib pins and exposes prebuilt dependency artifacts beneath the new package only. No Lake `require`, `lake update`, cache download, network mutation, or write to `/opt/mathlib` is used. The actual run built 8 jobs with `exit_status=0`, elapsed 32.86s (including environment preparation), maximum RSS 2,591,552 KiB, and all 28 permitted axiom reports.
