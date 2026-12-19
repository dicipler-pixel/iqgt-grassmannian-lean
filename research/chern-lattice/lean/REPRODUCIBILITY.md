# Reproduction record — D5

## Environment

Final clean replay, member directory `.ultramath/smxt45yqa/m5/`:

```text
Lean (version 4.35.0, x86_64-unknown-linux-gnu,
commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, Release)
Mathlib expected HEAD: 56a005855ea17e0b0958f73ec801ae140b0a1679
```

The configured `LEAN_PATH` was required and otherwise preserved. For the second
module only, its own newly built `.check` directory was prepended so that the
local `import ChernProjector` resolves to the just-built module. There was no
network access, installation, full Mathlib rebuild, background Lean process, or
parallel Lean process. Both compiler invocations used one process and `-j1`.

## One-shot replay

From this member directory, with the configured environment:

```bash
./verify.sh
```

The verifier performs exactly the following clean build sequence (the logging
and hole scan are omitted here for readability):

```bash
rm -f .check/ChernProjector.olean .check/Ramification.olean
lean -j1 -o .check/ChernProjector.olean ChernProjector.lean
LEAN_PATH="$PWD/.check:$LEAN_PATH" \
  lean -j1 -o .check/Ramification.olean Ramification.lean
```

Final observed results:

```text
core_status=PASS
ramification_status=PASS
prohibited_hole_or_custom_axiom_scan=PASS
D5 certificate fixture status=PASS
verify_exit=0
```

The scan rejects `sorry`, `admit`, `native_decide`, and a source-level `axiom`
declaration in either final Lean source. The build itself is the soundness check:
the scan is supplementary, not used as a substitute for elaboration.

## Axiom output

The core file prints 16 reports and the derivative file prints 7. Every report
in the final clean replay is exactly:

```text
depends on axioms: [propext, Classical.choice, Quot.sound]
```

In particular, the final `Ramification.lean` does not contain the rejected
mid-edit `sorryAx` dependencies seen while developing it. Its final source hash
below, clean build log, and printed axiom output are the acceptance snapshot.

## Source hashes

```text
98623b38a6dc45af6fde00e437876f6079ffc710af0cf4f8ac80f5387f3f3546  ChernProjector.lean
60a54a970725e9d73e8b97d4b04901a178830b1a62e25bce5b694b39aee84bd5  Ramification.lean
13006a5fe481e2436da8f4208e32e58f3b931cefee9ad919fb0cec3da366a309  verify.sh
```

`SHA256SUMS` additionally covers the final report files and observed raw logs.
The `.check/*.olean` files are rebuild products rather than source evidence.

## Raw artifacts

* `.check/core-build.log` — final core elaboration and 16 axiom reports.
* `.check/ramification-build.log` — final derivative elaboration and 7 reports.
* `.check/verify.log` — combined clean replay, statuses, and source hashes.
* `.check/source-hashes.txt` — verifier-emitted source hashes.

Successful local elaboration does not certify the omitted Weierstrass analytic,
torus topological, degree/Chern, or folded retained-direction inputs. Those are
explicitly outside the D5 formal scope described in `REPORT.md`.
