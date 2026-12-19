#!/usr/bin/env bash
set -uo pipefail

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
lane=$(CDPATH= cd -- "$script_dir/.." && pwd)
build_dir=${1:-"$lane/.build"}
mkdir -p "$build_dir"
build_dir=$(CDPATH= cd -- "$build_dir" && pwd)
export LEAN_PATH="$build_dir${LEAN_PATH:+:$LEAN_PATH}"

expected_mathlib=56a005855ea17e0b0958f73ec801ae140b0a1679
actual_mathlib=$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)
[[ "$actual_mathlib" == "$expected_mathlib" ]] || {
  printf 'mathlib HEAD mismatch: expected %s, got %s\n' "$expected_mathlib" "$actual_mathlib" >&2
  exit 2
}
lean --version
printf 'mathlib_HEAD=%s\n' "$actual_mathlib"
printf 'build_dir=%s\n' "$build_dir"
printf 'LEAN_PATH_PREPEND=%s (existing LEAN_PATH preserved)\n' "$build_dir"

sources=(
  Historical/E13/PriorArt.lean
  Historical/E13/ParallelTransport.lean
  PalomarEinstein/E13/PriorArt.lean
  PalomarEinstein/E13/Transport.lean
  PalomarEinstein/E13/Controls.lean
  PalomarEinstein/E13.lean
)

cd "$lane" || exit 2
for src in "${sources[@]}"; do
  name=${src%.lean}
  mkdir -p "$build_dir/$(dirname -- "$name")"
  sha256sum "$src"
  printf 'command: lean -j 1 -o %s/%s.olean %s\n' "$build_dir" "$name" "$src"
  if /usr/bin/time -f 'elapsed=%e maxrss_kb=%M exit=%x' \
      lean -j 1 -o "$build_dir/$name.olean" "$src"; then
    rc=0
  else
    rc=$?
  fi
  printf 'exit_status=%s\n' "$rc"
  ((rc == 0)) || exit "$rc"
done
