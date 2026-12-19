# Compiler and preservation check of entry #3

Kind: `lean`. Every build used the inherited configured `LEAN_PATH`,
Lean `4.35.0` (`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`) and Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679`. Commands were serial `lean -j1 -o`
inside each verifier, never a rebuild of `/opt/mathlib`.

* `cd order-bound` is relative to `research/chern-lattice` here. From the
  repository root, the core was run as
  `cd research/chern-lattice/order-bound/valency && bash verify.sh`, with
  overall output in `coordinator-verify.log`. The immutable proof sources are
  byte-identical to the m1 sources; only root discovery in `verify.sh` was
  adjusted for the coordinator copy. Its new verifier hash is
  `fcca89bdafb6cdec24861ee139a83b681501211cbc373753233c5b31b1f85bc0`.
* All six primary modules exited `0`; every one of their 15 axiom reports is
  exactly `[propext, Classical.choice, Quot.sound]`. Fresh source and build
  scans pass. Per-module report counts are 1,1,4,4,4,1; the exact theorem's
  own report is included in `WeierstrassExactCount-build.log`.
* Regularity retains its earlier complete verifier and exact 21-report audit;
  `Regularity.lean`, its audit and verifier at both `differential/` and
  `verified-phase1/` are byte-identical to the accepted hashes.
* The m8 audit separately rebuilt the accepted elliptic dependencies and both
  the upper and exact wrappers. Its complete signatures, command/status and
  source identity are retained in `audit/valency/` and `audit/valency/exact/`.
* The supporting m2/m7/m6 staffs passed their exact replay scripts, with ten,
  fourteen, and all listed unconditional/conditional axiom reports. m7 also
  reproduced all 41 exact/non-theorem diagnostics byte-for-byte. The regular
  topological and partial contour artifacts subsequently passed fresh
  five-module and three-module rebuilds with 33 and 4 permitted reports.
* Earlier phase manifests pass unchanged: the complete
  `differential-final.sha256` and `elliptic-alternative-final.sha256` check
  logs are in `coordinator-verification/`. The one older first-stage
  verifier-path change remains explicitly documented elsewhere; no hash check
  here silently replaces it.

No temporary `sorry`, custom axiom, numerical premise, or altered goal was
introduced. The failed resource admissions for an early m2 replay started no
Lean compiler; the eventual successful replay is separately logged with zero
active compilers before launch.
