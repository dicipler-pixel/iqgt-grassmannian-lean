# Partial degree infrastructure — not a global degree certificate

## Outcome

The full global periodicity of both models is proved, and those accepted artifacts are in the sibling `periodic-model/` and `elliptic/` directories. The two global degree arguments are **not proved** by this run. This directory keeps useful partial topology separate from failed attempts; it is not an endorsed completed extension.

## Successfully checked partial pieces

- `SignedFiber.lean`: a covering with locally constant supplied source signs has locally constant signed fiber sums on the selected target; constancy on a preconnected subset is proved from compactness and the covering hypotheses. Four public reports only use `propext`, `Classical.choice`, and `Quot.sound`.
- `SphereGraph.lean`: explicit hemispheric graph charts of the unit sphere with both inverse laws. These are topological charts, not a claim of manifold degree.
- `GlobalDegree.lean`: the quotient/plane coordinate bridges and explicit local inverse-function criterion given a true derivative bijection. Three principal public reports only use the permitted axioms.
- The accepted differential file and the 70-report elementary periodic model were rebuilt alongside these checks so their global/normalized and north-fiber inputs did not get silently assumed.

The partial pieces were compiled successfully in the coordinator's copied candidate checks. `verify-partial.sh` merely re-runs the same five accepted pieces. The typeclass-import graph includes the genuine differentiable/normalized objects, rather than an abstract degree predicate. There is no Chern integer theorem or full covering instantiation in these sources.

## Unsubmitted failed regularity draft

`experiments/Regularity.member-draft.txt` is the **original** unmodified last candidate from m6 (SHA-256 `5919f20ad194f6aa77b5c98251ade0297111e43eac198397f2c14318013ed66d`). `experiments/original-build-failure.log` records why it was not accepted: in `dot_N_fderiv`, `hn'.unique heq` compares a differentiated expanded square with a constant `normSq` proof, but the dependent function forms do not match. Subsequent `nlinarith`, projection and `smul_eq_mul` attempts also remain diagnostic only. The final attempted repair is preserved separately as `experiments/Regularity.repair-unsuccessful.txt` with its last failure log. Neither the original nor the repair is promoted to a proof and the unaccepted repair filename is intentionally not imported.

## The missing global steps

For the elementary model, instantiate the real normalized map and orientation chart data rigorously in a closed/global degree proof; finite signed fibres on their own do not supply it. For Weierstrass, prove a translated-cell zero-minus-pole count or a rigorous replacement that excludes extra preimages, then establish the oriented integer. The observed library inventory did not yield a ready-made manifold regular-value, Brouwer-degree, Poincare–Hopf, torus-argument-principle or Chern-class theorem to invoke as a shortcut.

Six component reports were independently accepted by the coordinator. Both remaining directions ended without a submitted full solution. The backend's aggregate accepted-solution status should not be misread as having proved the requested degree statements.

## Resource-limited additional replay

The public `verify-partial.sh` copy was tested later, but its compiled-module phase reached the 180-second command timeout during the first module, before producing an output `.olean`. The failure is recorded in `experiments/verify-partial-timed-out.log`. Resource inspection at that time showed approximately 2.4 GiB available memory; no causal or mathematical proof-counterexample is inferred from that timeout. The earlier successful copied compilations and permitted-axiom reports are retained as records of their precise scope, not relabelled as an equal full-project green run. The verifier can be retried on an idle VM; no such idle full replay is claimed here.

## Files

The original raw reviewer report by D8 is `../audit/RAW-REPORT.md`, which itself stops short of both degree claims and was not an accepted submission. The copied coordinator artifacts in this directory preserve completed component evidence separately from unsubmitted experiments. No `sorry`, `admit`, `native_decide`, custom axiom, or pole junk-value workaround has been added. No accepted original files were edited.
