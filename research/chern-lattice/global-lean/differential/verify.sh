#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
mkdir -p .check
: "${LEAN_PATH:?Run with configured Mathlib LEAN_PATH inherited}"

accepted="$PWD/../../../../research/chern-lattice/lean"
printf '%s\n' 'D5 global differential certificate: clean rebuild'
lean --version
printf 'mathlib_head=' | tee .check/toolchain.log
git -c safe.directory=/opt/mathlib -C /opt/mathlib rev-parse HEAD | tee -a .check/toolchain.log

sha256sum "$accepted/ChernProjector.lean" "$accepted/Ramification.lean" \
  "$accepted/verify.sh" | tee .check/accepted-source-hashes.txt

rm -f .check/GlobalDifferential.olean .check/ChernProjector.olean \
  .check/ProjectorBridge.olean

printf '%s\n' 'command=lean -j1 -o .check/GlobalDifferential.olean GlobalDifferential.lean' \
  > .check/GlobalDifferential-build.log
lean -j1 -o .check/GlobalDifferential.olean GlobalDifferential.lean \
  2>&1 | tee -a .check/GlobalDifferential-build.log
printf '%s\n' 'status=PASS' | tee -a .check/GlobalDifferential-build.log

accepted_olean="$PWD/.check/ChernProjector.olean"
printf '%s\n' "command=(cd $accepted && lean -j1 -o $accepted_olean ChernProjector.lean)" \
  > .check/AcceptedCore-rebuild.log
(cd "$accepted" && lean -j1 -o "$accepted_olean" ChernProjector.lean) \
  2>&1 | tee -a .check/AcceptedCore-rebuild.log
printf '%s\n' 'status=PASS' | tee -a .check/AcceptedCore-rebuild.log

printf '%s\n' 'command=LEAN_PATH=$PWD/.check:$LEAN_PATH lean -j1 -o .check/ProjectorBridge.olean ProjectorBridge.lean' \
  > .check/ProjectorBridge-build.log
LEAN_PATH="$PWD/.check:$LEAN_PATH" \
  lean -j1 -o .check/ProjectorBridge.olean ProjectorBridge.lean \
  2>&1 | tee -a .check/ProjectorBridge-build.log
printf '%s\n' 'status=PASS' | tee -a .check/ProjectorBridge-build.log

if rg -n '\b(sorry|admit|native_decide)\b|^[[:space:]]*axiom[[:space:]]' \
    GlobalDifferential.lean ProjectorBridge.lean; then
  printf '%s\n' 'prohibited_hole_or_custom_axiom_scan=FAIL'
  exit 1
fi
printf '%s\n' 'prohibited_hole_or_custom_axiom_scan=PASS'

if rg -n 'sorryAx|declaration uses' .check/GlobalDifferential-build.log \
    .check/ProjectorBridge-build.log .check/AcceptedCore-rebuild.log; then
  printf '%s\n' 'axiom_log_scan=FAIL'
  exit 1
fi
printf '%s\n' 'axiom_log_scan=PASS'

sha256sum GlobalDifferential.lean ProjectorBridge.lean verify.sh \
  | tee .check/source-hashes.txt
printf '%s\n' 'D5 global differential status=PASS'
