#!/usr/bin/env bash
# Independent E15 builds of immutable copies of other lanes' retained sources.
set -u -o pipefail

run_one () {
  local name="$1" src="$2"
  local log="logs/${name}.log"
  {
    printf 'independent E15 command: lean -j 1 %s\n' "$src"
    lean --version
    sha256sum "$src"
  } > "$log"
  local status
  if { /usr/bin/time -f 'elapsed=%e maxrss_kb=%M exit=%x' lean -j 1 "$src"; } >> "$log" 2>&1; then
    status=0
  else
    status=$?
  fi
  printf '%s exit=%s log=%s\n' "$name" "$status" "$log"
  printf 'exit_status=%s\n' "$status" >> "$log"
  return 0
}

: > logs/retained-summary.tsv
for name in "$@"; do
  case "$name" in
    E14) src=retained/E14/CorpusInventory.lean ;;
    E1) src=retained/E1/E1.lean ;;
    E2-Algebra) src=retained/E2/Algebra.lean ;;
    E3) src=retained/E3/EquivalenceEntwurf.lean ;;
    E4-November) src=retained/E4/November1915.lean ;;
    E4-Perihelion) src=retained/E4/PerihelionAlgebra.lean ;;
    E7) src=retained/E7/LaterUnified.lean ;;
    E8) src=retained/E8/TensorCore.lean ;;
    E13) src=retained/E13/PriorArt.lean ;;
    E10) src=retained/E10/Conservation.lean ;;
    E11) src=retained/E11/Geodesics.lean ;;
    E6) src=retained/E6/Cosmology.lean ;;
    E5) src=retained/E5/Lawson.lean ;;
    *) printf 'unknown audit target %s\n' "$name" >&2; continue ;;
  esac
  run_one "$name" "$src"
  status=$(tail -1 "logs/${name}.log")
  printf '%s\t%s\t%s\n' "$name" "$status" "$(sha256sum "$src" | cut -d' ' -f1)" >> logs/retained-summary.tsv
done
cat logs/retained-summary.tsv
