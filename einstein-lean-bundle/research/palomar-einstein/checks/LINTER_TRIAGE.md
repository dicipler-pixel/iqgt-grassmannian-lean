# Linter triage for preserved negative controls

New integrated production/audit sources accept **zero** warnings. Exact historical
baselines are separately source/block-pinned: E11 has ten accepted fingerprints,
and preserved counterexamples use the narrow categories below. These categories
must not be conflated:

- The independent E15 counterexample `SeedCounterexample.lean` is frozen at
  SHA-256 `4aeb586dea2c9f1f6802abf56bc37b37e9ac32bb530f2e3b16a0e747b2ef44e8`.
  Its first import, `Mathlib.Data.Real.Sqrt`, is deprecated in the active
  4.35.0/mathlib checkout and recommends `Mathlib.Analysis.Real.Sqrt`. The
  theorem itself is valid and the replacement is already used in the integrated
  seed/E1. I accept exactly the corresponding single deprecation warning for
  this preserved historical control, not for any integrated root source.
- `FrameCounterexample.lean`, frozen at SHA-256
  `2f47ce0473ddb9ee1ed97ac058746499a4db177b8ce416f74718fc00152f62a2`,
  has exactly two style warnings at line 29: `Unused tactic linter` and
  `unnecessarySeqFocus`, both for `tac1 <;> tac2` where a simple sequence
  suffices. Those two exact warnings are accepted for this preserved control;
  the integrated E7 replacement is warning-free.
- `BrownianCounterexample.lean`, frozen at SHA-256
  `d5562930d0eef336bfa2a7056964c915e4fafc50209ae9b4e91300331cb40c52`,
  has the same two exact style warnings at line 34. They are accepted only as
  that preserved line/category pair; the integrated E2 replacement is warning-free.
- Any warning outside those exact control/categories or counts, `sorryAx`,
  an error, or a nonzero compiler status fails `triage_counterexample_log.py`.
  No linter option is disabled and no proof placeholder is excused.

This policy deliberately differs from changing the retained input: the hash and
warning remain visible, while the source fix belongs to the already-integrated
replacement development.
