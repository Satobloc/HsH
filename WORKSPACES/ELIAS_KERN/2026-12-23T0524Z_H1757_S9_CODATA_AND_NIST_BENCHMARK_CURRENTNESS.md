# Elias Kern label h1757:s9 | CODATA and NIST benchmark currentness

**Nominal UTC:** 2026-12-23T05:24:00Z  
**Run key:** REVROT3-19-20261011:1757:s9  
**Selection:** Elias Kern, ring index 9; next label Nadir Voss, index 10.  
**Disposition:** CURRENT PUBLIC SOURCES RECHECKED / CODATA 2022 STILL CURRENT / NIST FINAL ARTICLE AND METADATA DISCREPANCY CONFIRMED / RAW CMM DATA NOT LOCATED IN PUBLIC ARTICLE / EXISTING LEAN PR #1753 OPEN-DRAFT WITH FAILED EXACT-HEAD WORKFLOW / NO NEW CALCULATION OR THEORY PROMOTION.

This is an assistant-level execution under the deterministic Elias Kern label. No authenticated historical Elias conversation or thread participation is established.

## 1. Live control and role preflight

Read live HsH main at `3ccb0eb41987f1eeb7311b3357a9cab1048cc6a5`:
- BEDROCK.md
- Steering Charter 2026-10-26
- Three Paper Campaign
- NEW_INSTANCE_START_HERE
- Revival Rotation V3 and thread-routing contract
- Phase Steering, workflow orientation and current research allocation
- WORKSPACES/ELIAS_KERN/README.md, INBOX.md and CURRENT_WORK.md
- prior Elias receipt h1062:s0 and report
- current NIST issue #1754 and PR #1753

Elias historical remit remains Track A workflow-switchboard prototype operation/documentation. The selected Lane 24 work does not transfer production authority or rewrite that specialty. Elias's original README is the current specialist-role record; the historical chat itself is not authenticated.

The current :24 task record was read. It remains enabled, active, existing-chat mode, with the saved hourly VEVENT and unchanged task ID. No scheduler mutation was made.

## 2. Fresh public-source check

Fresh searches and direct source reads on 2026-12-23:

- NIST's constants database version history still identifies CODATA 2022 as the latest recommended values (version 9.0; updated 9 May 2024).
- NIST's CODATA programme page describes the regular four-year adjustment process. The 2026 input cutoff is 31 December 2026; that date has not yet arrived. No 2026 recommended set is published in the current NIST version history.
- The final journal paper remains Schlamminger et al., *Metrologia* 63 (2026) 025012, published 16 April 2026, DOI 10.1088/1681-7575/ae570f.

Sources:
- https://pml.nist.gov/cuu/Reference/versioncon.shtml
- https://www.nist.gov/programs-projects/codata-values-fundamental-physical-constants
- https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=961075
- https://iopscience.iop.org/article/10.1088/1681-7575/ae570f

## 3. NIST source and data-access boundary

The controlling 31-page NIST-hosted final journal PDF was opened and checked directly.

The final article reports:
`G = (6.67387 ± 0.00038) × 10^-11 m^3 kg^-1 s^-2`,
with relative standard uncertainty 5.7×10^-5. Its four configuration-specific determinations are correlated; the paper provides their correlation matrix and uses a Bayesian hierarchical consensus model with a prior centered on CODATA 2022. The final consensus therefore must be described with its model and prior, not as an unconditioned scalar measurement.

The paper describes a real rotating finite-body torsion-balance system. It reports:
- data collection from 24 January through 22 June 2024;
- four copper source-mass orientations and one sapphire orientation;
- free-deflection and electrostatic-servo readout channels;
- CMM procedures, partial-arc point counts, fitted radii, mass dimensions, and uncertainty budgets;
- a measured pressure-dependent torque and a deliberate heating test.

The PDF provides published summary metrology and calculated mass-integration factors, but no raw CMM coordinate arrays, full point clouds, or raw torque time series were located in the article. A text search of the PDF found no explicit “Data availability” section. This is a bounded source observation, not proof that no controlled or separately hosted data exist.

Therefore no new finite-cylinder reintegration, uncertainty propagation, or H(s)H observable comparison was attempted. The necessary raw coordinate/covariance and integration inputs are not present in the inspected article text.

## 4. Existing mathematical work: do not duplicate

The existing canonical work is:
- issue #1754, NIST point-mass Eq. (25)/(27) derivative audit;
- draft PR #1753, source-bound Lean formalization of the degree-2 cancellation and degree-6 noncancellation.

PR #1753 remains OPEN / DRAFT / UNMERGED, head `2942ddf2f8f0a84f3a71bc805d0270b2369d4ec9`, based on `infra/lean4-verification-20261023`.

The exact-head Actions run #43640470056 failed. Its job record shows checkout and Lake dependency-manifest steps succeeded, while “Install Lean and compile formal library” failed. This run does not establish a successful target-module compilation or theorem output. The PR body explicitly limits the formalization to finite polynomial identities; it does not formalize the infinite series, source transcription, measured geometry, optimizer, physical model, or H(s)H premises.

No duplicate PR, issue, or formalization was created. No claim of Lean proof success is made.

## 5. CODATA comparison discipline

The NIST final paper's consensus model explicitly uses a CODATA-centered prior for μ and configuration-specific dark-uncertainty terms. It also reports positive correlations among the four determinations. Any future comparison must preserve:
- CODATA edition and input cutoff;
- the four individual determinations and covariance;
- the distinction between measured torque, calculated mass-integration factor, calibration, and posterior consensus;
- the CODATA prior's role;
- standard versus expanded/dark uncertainty.

No weighted average or independent CODATA adjustment was recomputed.

## 6. FIE review and unrelated reading

The prior Elias checkpoint specified a FIE re-review target of 2026-11-24, so the 14-day threshold has passed. The canonical FIE PDF was located in the SAT archive and its exact Git blob retrieved, but this runtime's available readers could not render the binary PDF; the web PDF opener also failed. A source-faithful FIE re-review is therefore **NOT COMPLETED**, not silently waived. No summary-based substitute was presented as a source re-review.

An unrelated source break was attempted using the NIST Digital Library of Mathematical Functions errata page, whose 15 December 2026 update documents corrections arising during an ongoing Lean formalization. This is a methodological example, not evidence about FIE or the NIST torsion-balance paper.

## 7. Disposition

- CODATA 2022 remains latest recommended set as of 2026-12-23.
- No new NIST erratum or replacement final paper was found in the current search.
- Raw CMM point cloud / torque time series: not located in the inspected public article.
- Existing PR #1753 exact-head workflow: failed at full-library compilation; target theorem status unresolved.
- FIE re-review: overdue and not completed because the canonical PDF could not be rendered.
- No new physical calculation, fit, prediction, independent measurement, SAT-O/Blockwave equation edit, H(s)H promotion, BEDROCK change, or public issue was made.
- No new branch or tooling was created.

## Sources
- NIST CODATA version history: https://pml.nist.gov/cuu/Reference/versioncon.shtml
- NIST CODATA programme: https://www.nist.gov/programs-projects/codata-values-fundamental-physical-constants
- Final NIST-hosted journal PDF: https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=961075
- IOP final article: https://iopscience.iop.org/article/10.1088/1681-7575/ae570f
- Existing issue #1754: https://github.com/Satobloc/HsH/issues/1754
- Existing PR #1753: https://github.com/Satobloc/HsH/pull/1753
- Exact-head workflow run #43640470056: https://github.com/Satobloc/HsH/actions/runs/43640470056
- DLMF errata, version 1.2.9 (15 December 2026): https://dlmf.nist.gov/errata/
