# Reproduction

Prerequisites: the configured Lean 4.35.0 and `LEAN_PATH`, and Mathlib HEAD
`56a005855ea17e0b0958f73ec801ae140b0a1679` at `/opt/mathlib`.

```sh
bash verify.sh > .check/verify-output.log 2>&1
echo $?
sha256sum -c <(sed 's#  #  ./#' .check/source-hashes.txt)
```

The expected exit status is `0`. `verify.sh` finds the accepted core relative
to this member directory and writes only this directory's `.check/`. It runs a
single Lean process at a time with `-j1`.

The public aggregate theorem is
`ChernLattice.Global.global_elliptic_topological_certificate` in
`EllipticCertificate.lean`. Every module prints its principal public results'
axioms. The allowed set is exactly `propext`, `Classical.choice`, and
`Quot.sound`. There is no `sorry`, `sorryAx`, `admit`, `native_decide`, custom
axiom, unsafe declaration, or assumed periodicity/degree premise.

Raw per-module commands and statuses are visible in `.check/verify-output.log`
and `.check/*-build.log`. `REPORT.md` is authoritative for what these commands
do **not** prove, especially degree two and Chern number.
