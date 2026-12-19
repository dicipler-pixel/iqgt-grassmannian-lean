#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
MEMBER_DIR="$(cd -- "$SCRIPT_DIR/../../.." && pwd)"
CACHE="${1:-$MEMBER_DIR/.scratch/sources}"
mkdir -p -- "$CACHE"

fetch() {
  local name="$1" url="$2"
  curl -fsSL --max-time 90 -o "$CACHE/$name" "$url"
}

fetch mcmullen-math213b-course.pdf \
  https://people.math.harvard.edu/~ctm/math213b/home/course/course.pdf
pdftotext -layout "$CACHE/mcmullen-math213b-course.pdf" \
  "$CACHE/mcmullen-math213b-course.txt"

for section in 23.2 23.3 23.9; do
  fetch "dlmf-$section.html" "https://dlmf.nist.gov/$section"
done
for equation in 23.2.E4 23.2.E9 23.2.E10 23.3.E9 23.9.E2 23.10.E17; do
  fetch "dlmf-$equation.tex" "https://dlmf.nist.gov/$equation.tex"
done

printf 'Fetched source cache: %s\n' "$CACHE"
printf 'Next: verify against the reviewed hashes; a changed source requires re-reading, not hash removal.\n'
