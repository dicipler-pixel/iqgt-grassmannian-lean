#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
: "${LEAN_PATH:?Run with the configured Mathlib LEAN_PATH inherited}"

expected=56a005855ea17e0b0958f73ec801ae140b0a1679
actual="$(git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD)"
printf 'mathlib_expected=%s\nmathlib_actual=%s\n' "$expected" "$actual"
test "$actual" = "$expected"
lean --version

for source in EllipticLibraryProbe.lean OnePointEllipticProbe.lean DegreeLibraryProbe.lean; do
  log="${source%.lean}.log"
  printf 'checking=%s\n' "$source"
  set -o pipefail
  lean -j1 "$source" 2>&1 | tee "$log"
  status=${PIPESTATUS[0]}
  printf 'lean_exit=%s\n' "$status" | tee -a "$log"
  test "$status" -eq 0
  sha256sum "$source" | tee "${source%.lean}.sha256"
done

if rg -n '\b(sorry|admit|native_decide)\b|^[[:space:]]*axiom[[:space:]]' \
    EllipticLibraryProbe.lean OnePointEllipticProbe.lean DegreeLibraryProbe.lean; then
  printf '%s\n' 'prohibited_hole_or_custom_axiom_scan=FAIL'
  exit 1
fi
printf '%s\n' 'prohibited_hole_or_custom_axiom_scan=PASS'

sha256sum EllipticLibraryProbe.lean OnePointEllipticProbe.lean DegreeLibraryProbe.lean verify_library.sh \
  | tee source-hashes.txt
sha256sum verify_library.sh > verify_library.sha256
printf '%s\n' 'library_checks_status=PASS'
