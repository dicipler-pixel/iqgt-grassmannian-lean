#!/usr/bin/env bash
set -uo pipefail
cd "$(dirname "$0")"
mkdir -p .check

expected=56a005855ea17e0b0958f73ec801ae140b0a1679
actual=$(git -c safe.directory='*' -C /opt/mathlib rev-parse HEAD 2>&1)
g=$?
printf 'mathlib_revision_command\tgit -c safe.directory=* -C /opt/mathlib rev-parse HEAD\nmathlib_revision_exit\t%s\nmathlib_revision\t%s\n' "$g" "$actual" | tee .check/environment.log
if [ "$g" -ne 0 ] || [ "$actual" != "$expected" ]; then
  echo 'BLOCKER: Mathlib revision could not be confirmed' | tee -a .check/environment.log
  exit 96
fi
/opt/lean/bin/lean --version | tee -a .check/environment.log
sha256sum AlgebraicValency.lean verify.sh /opt/mathlib/Mathlib/Analysis/SpecialFunctions/Elliptic/Weierstrass.lean | tee .check/source-hashes.txt

running=$(ps -C lean --no-headers 2>/dev/null | wc -l)
printf 'active_lean_processes_before\t%s\n' "$running" | tee -a .check/environment.log
if [ "$running" -ge 2 ]; then
  echo 'BLOCKER: refusing to exceed the two-Lean-process campaign cap' | tee -a .check/environment.log
  exit 97
fi

printf '/opt/lean/bin/lean -j1 AlgebraicValency.lean\n' > .check/command.txt
/opt/lean/bin/lean -j1 AlgebraicValency.lean > .check/AlgebraicValency-build.log 2>&1
s=$?
cat .check/AlgebraicValency-build.log
{
  printf 'source\ttool\texit\n'
  printf 'AlgebraicValency.lean\t/opt/lean/bin/lean -j1 AlgebraicValency.lean\t%s\n' "$s"
} > .check/command-status.tsv
cat .check/command-status.tsv
if rg -n '\bsorry\b|sorryAx|\badmit\b|native_decide|^[[:space:]]*axiom\b|^[[:space:]]*unsafe\b' AlgebraicValency.lean; then
  echo 'BLOCKER: forbidden source construct found'
  exit 98
fi
exit "$s"
