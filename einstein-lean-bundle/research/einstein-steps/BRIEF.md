# Tracing Einstein's actual published steps — brief

## Goal
Line-by-line audit of Einstein's own published work, using primary full texts rather than summaries. For each retained statement: exact citation, original page/section/equation anchors, hypotheses, what is derived versus asserted, independent check, and any correction. Separate proof strengthening from prior-art narrowing. Never attribute to Einstein a theorem his text does not state.

## Corpus boundary
- Target eventually: the scientific-publications corpus, indexed by Schilpp numbers and Collected Papers volume/document IDs.
- Do not claim "complete" or "every line" until the inventory and coverage are actually finished; label every access or edition gap explicitly.
- Start with the geometric/relativistic sequence, then widen to all publications:
  1905 electrodynamics, mass-energy, Brownian motion, photoelectric; 1907 equivalence principle; 1913 Entwurf; 1914 review; 1915 November papers; 1916 Foundation of the General Theory of Relativity; 1917 cosmology; 1918 geometric/motion; 1920 authorized Lawson translation; later unified-field papers.
- The 1920 Gutenberg #30155 is Lawson's authorized translation of Relativity: The Special and General Theory (1916; revised 1924), Parts I–III + appendices. It is not the original 1905 paper nor the original 1916 journal article. Keep editions and translations distinct. Any statement taken from it is explicitly marked [authorized Lawson translation, 1920].

## Evidence rules
- Prefer original facsimiles and the Collected Papers (Princeton), publisher/authorized translations and Project Gutenberg/public-domain editions. Record URL, edition, file SHA-256, and page anchors. Abstracts or secondary summaries never count as full-text evidence.
- Respect access controls: CAPTCHA/403/429/paywall -> record access hole, no bypass.
- Every reported mathematical claim must be derived or tested, not merely paraphrased. Mark proof status (proved, reformulated, source-reported, access-limited).
- Full-text-used lists split (i) Lean/proof strengthening and (ii) prior-art narrowing. If a lane yields neither, say so.
- Do not conflate Hilbert–Schmidt/intrinsic QGT objects with Riemannian metric/curvature. If mapping to the user's works (IQGT/UPG/layered QGT) is only analogy, mark D and do not promote it.
- No commits/pushes/PRs/external messages; no edits to attachments or prior reports.
- If you use Lean (local Lean 4.35.0), give exact command and axiom output. No new axioms or sorry.

## Initial assignments (16 lanes)
E1 1905 electrodynamics (special relativity)
E2 1905 photoelectric, Brownian motion and mass-energy
E3 1907 equivalence principle and 1913 Entwurf
E4 1915 November sequence and 1916 Foundation of the General Theory of Relativity
E5 1920 Lawson translation (Gutenberg #30155), exact section-by-section contents and internal consistency
E6 1917 cosmology and 1918 geometric/motion
E7 Later unified-field/relativistic-generalization papers
E8 Complete bibliography inventory via Schilpp/Collected Papers and access holes
E9 Tensor apparatus audit: coordinates, metric, Christoffel symbols, covariant derivatives, Bianchi identities and conservation
E10 Full corpus access inventory (facsimiles and authoritative translations), with SHA-256 and source/edition flags
E11 Referee: sign, factor-of-two, normalisation and theorem-hypothesis cross-checks on retained lines
E12 Prior-art and attribution audit (Lorentz, Minkowski, Riemann, Ricci, Levi-Civita, Grossmann, Hilbert)
E13 Mapping audit to IQGT/layered QGT (only evidence-supported mappings; analogy D)
E14 Corpus coverage synthesis with explicit complete/incomplete counts and edition conflicts
E15 Independent mathematical referee of proposition/proof statements
E16 Final integrated report and works-used split
