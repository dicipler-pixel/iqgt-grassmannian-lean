# D8 reproducibility ledger (working snapshot, 2026-12-18)

All reruns wrote only under `.ultramath/smxt2jomq/m8/` (and D8's own
`research/iqgt-ladder/audit/`). No owner artifact was executed with an output
redirect into its directory. `PYTHONDONTWRITEBYTECODE=1` was used on later
cold reruns. Python success is executable support, not a Lean proof.

| Artifact checked | Exact command/independent action | Status and byte comparison | Source/output SHA-256 observed |
|---|---|---|---|
| D1 `core/Residual.lean` | Copied byte-identically into m8 `.check/core-residual/`; `lean -j1 .check/core-residual/Residual.lean` with inherited `LEAN_PATH` | **exit 0**, all five axiom reports only `propext, Classical.choice, Quot.sound`; no forbidden tokens | source/copy `4332ab20b5a9993306a9945234497f2e624be570e8519531120e945bf6dacad6` |
| D1 `core_residual_checks.py` | Cold m8 directory, `PYTHONDONTWRITEBYTECODE=1 python3 ABS_PATH` | **exit 0**, JSON byte-identical | `ae203d193189b8fb1ea06bb909b4435099a23ffeb344d6e8c32c1139d2122bbb`; JSON `84dba5ae9bafb92c6e9811b10fc5141b0ef8b334bf0d7070737092e2e9f16a36` |
| D2 `layers/check_layers.py` | `PYTHONDONTWRITEBYTECODE=1 python3 ABS_PATH > layers-rerun.json` | **exit 0**, byte-identical to `check-output.txt` | `4bec501c36a3ba318424b0beedb7ca6fb027b983c4a37f38e75753b821beeacd`; output `ab6fda528044116093953a872378dff3ce8c099bf19614a5631aebbe06b43b65` |
| D3 `moments/checks.py` | `python3 checks.py > m8/moments-checks-rerun.txt` | **exit 0**, `diff` empty against `CHECKS.txt` | `5ac79e2580018c18fdbf092b59b5b22aa63c8cba9ba52d5df295322c453124c8`; output `b75b5ee2dd3b52b0b24755060cfaaec11f73c134f14b93a9c904142c134c2a55` |
| D3/D8 `response_sign_check.py` | Independent exact two-level ground-eigenvalue/eigenvector check | **exit 0**, $H_0-\lambda D$ gives $+\sigma_x/\Delta$; updated D3 suite separately verifies $H_0+\lambda D$ gives $-\sigma_x/\Delta$ | source `f6bc1c85d26b1d7d6ae34f0fc50712d81b38f6e70433718ced3d7c038d4ca858` |
| D4 `higher_order_checks.py` | Updated qutrit source, `PYTHONDONTWRITEBYTECODE=1 python3 ABS_PATH > higher-order-rerun-v3.json` | **exit 0**, byte-identical to final observed JSON | `d679fbd67e418b94ae62b68073843bdcc5119a6d09a5ac44cd8a851924009a5f`; JSON `866775bdc5c83c26e8758a6cd9a9a995b1f2732b693c35df3b00a5449a2c5cef` |
| D5 `calc/exact_models.py` | Updated 109-assertion source, cold m8 output | **exit 0**, `exact_assertions_passed=109`, byte-identical JSON | `c82e3d84bd09f83b546fcef87bae2f6f44c630023d274a0eaeaaba4f28538e36`; JSON `4a3d5edf0217a6e00a486aac051d874796c73503338e7272e17551ef1f18a38e` |
| D6 `history/check_separation.py` | `python3 ABS_PATH > history-separation-rerun.json` | **exit 0**, byte-identical JSON | `ca6b82c829d3b772faef34f5fba815548d5ff1f14473fd24b48458b5119faad4`; JSON `c430516ec56f92638810accf34939b8c07f44b2814b7ed0245a4de5685aad883` |
| D7 `sources/verify_sources.py` | Run with absolute `--source-dir .ultramath/smxt2jomq/m7/.scratch/sources` | **exit 0**; canonical JSON equal after normalizing only `source_dir` spelling; five body hashes and sign control pass | `2d2c94bc9102b8351ff0055a7c62b8a21f7be49142e74f753c2a226e93567712`; manifest `779faabdbbbef2bf81854030ba5702f770428fa9b02d4b61c381dcb0bc9610cf`; expected JSON `ea987e63bbedd7fcb16e2950ae7f6806b4b961af479ef7513b66faa5593bcb66` |
| D8 `audit/independent_checks.py` | Cold copy under m8 `.check/audit-cold/`, `PYTHONDONTWRITEBYTECODE=1 python3 independent_checks.py > actual.json` | **exit 0**, all exact SymPy assertions; output byte-identical | `7806d9082ca4feb8d74b505b88c6b7a4e17666e8c1d06ec8765cbd7564f44452`; JSON `454e47fd147b1ff9c6a574bc0403dd6bd4ae13c6db67a2d48ca399776bc7a6ec` |

## Toolchain and Lean concurrency

`lean --version` reports Lean 4.35.0, compiler
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`. `/opt/mathlib` resolves to
`/opt/mathlib.4.35.0-56a005855ea1`; command-local safe-directory Git query
returned `56a005855ea17e0b0958f73ec801ae140b0a1679`. The D8 cold build began
with zero processes whose executable name was `lean`; only one new Lean
compilation was run. `LEAN_PATH` was neither unset nor replaced. The first
attempted process-guard shell stopped before invoking Lean because `ps` returns
1 when no match; this was corrected without a compilation. The successful
shell exited from the logging group after Lean, so its wrapper did not print
the log; the log was then read directly and confirms the actual compiler exit
status 0. No identical recompile loop was run.

The log and hash receipts are in
`.ultramath/smxt2jomq/m8/.check/core-residual/{build.log,source-hashes.txt}`.
It is significant that the proof is an **abstract real-inner-product residual
theorem**. A declaration count or axiom whitelist does not establish the still
open matrix/J/trace bridge.

## Primary-text and history receipts

* D7's exact source verifier was rerun, not merely its hash manifest read. D8
  also read the decisive surrounding source paragraphs: MAM Eq.15 scope,
  Eq.31 two-state meaning, Eqs.42–46 matrix information; AP Eqs.32–36;
  Mera–Ozawa Propositions 1/3 and Theorem 3.
* The Mitroy–Safronova–Clark original 44-page v1 PDF has SHA-256
  `2d6cdea53b268c4d402e5cce077842220477654c56a4d9138cbfb4d9aa89c9ad`.
  Its displayed Eq.26/27/32/33 formulas support D3. Current LaTeXML HTML
  (SHA-256 `14e6d157d6877913a184eb1b5ec336081d797fec20780d5913d9fbc564d64430`)
  renumbers the corresponding displays 36/37/42/43. D8's initial HTML-only
  citation criticism was explicitly retracted; see `mitroy-source-check.md`.
* Every internal history hash listed in `notes/history/SOURCES.md` §2–3 was
  spot-rechecked and matched, including E1/E4/E13, Palomar E1/E8/E10/E11/E13,
  ST11, cross-project mining, Yamagishi, and the six retained 1905/1909/1916
  source bodies. This verifies bytes, not a new diplomatic transcription.
* **Not rerun:** the complete Palomar cold gate, archived `Spectral.lean`, the
  hydrogen radial problem, or historical facsimile glyph certification. Those
  remain source-reported/access-bounded rather than D8-formal verification.

## Receipt-quality issues found and resolved

* An early D4 JSON labeled numbers of performed residual checks as
  `*_residuals: 16/8`; the final observed source reports actual nonzero
  residual counts `0`, adds nonzero raw-versus-corrected controls, and reruns
  byte-identically. The earlier output is not accepted as the final receipt.
* D5 was first replayed at 89 assertions, then materially updated to 109. Only
  the final 109-assertion source/JSON hashes above are the final D8 check.
* D8's first process listing regex matched task text rather than compiler
  executables. It was discarded; subsequent guards use executable name only.

## Final manifest checks

`sha256sum -c` passed for core `SHA256SUMS`, moments `SHA256SUMS`, and history `DELIVERABLES.sha256`. The history manifest is project-root-relative and was checked from the project root; an initial lane-directory invocation was a caller path error, not an artifact failure. D5 and D2 receipt hashes match their current report/source/output bytes. D4 has no separate manifest, so its hash-matched source/JSON rerun above is the controlling receipt.
