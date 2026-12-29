# Elias Kern h1909:s9 — CODATA source audit, FIE status review, and Track A bounded test

**Nominal slot:** 2026-12-29 13:24 UTC  
**Routing:** Elias Kern (index 9) → Nadir Voss (index 10), deterministic labels only.  
**Authentication:** no authenticated Elias instance/thread, no direct worker participation, and no cross-thread delivery claimed.

## Preflight and authority

Read the live HsH BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, onboarding documents, Revival Rotation V3/V4, current `main`, recent receipts, and Elias Kern README/CURRENT_WORK/INBOX. The current main head before this run's publication was `dfea467b77bf2fe86abbc33f1ef867b14b08d6d2`; the new publisher commit is `09679c382c680cb61ca534222f0b7d20e1a5dbb5`.

Elias's historical workspace/inbox establishes Track A switchboard/Threading prototype work and bounded demonstrations, with no production authority. No standalone signed specialist charter was recovered. PR #951 remains open/draft; no Track B disposition is inferred. No POC source or PR was changed.

## Track A — one bounded mechanism

Source: `Satobloc/HSH_RESOURCES/tools/workflow_switchboard_demo.py`, blob `49988a769389b2baf264a27d596ba7c3ff822b36`, `Switchboard.override_rules` (lines 243–248).

A Python 3 method-level transcription exercised four synthetic software cases: no override; override in locked `paper_shop`; incomplete override; and an override-enabled `playground` carrying `expires_after="already expired"`. Four assertions passed.

Finding: `expires_after` is emitted as descriptor text; the method contains no clock, deadline comparison, expiry state, or expiry transition. The already-expired literal is accepted in an override-enabled locale. This is a planner/descriptor limitation, not a production security failure. The POC is described by its source as a planner/state transformer, not a scheduler. No full POC execution is claimed.

Public-safe report was submitted through the existing publisher as issue #3545 and read back; it is a method-level scope note only.

## CODATA / measured-system source audit

Newly recovered source: Hu and Zhang, “Measurement of gravitational constant G between 30 t steel plate and 5 kg iron ball,” *Journal of Measurements in Engineering* 14(2), 424–438 (2026), published 2026-02-15, DOI 10.21595/jme.2026.25102. The full 15-page publisher PDF was read. It documents the authors' second experiment, using a 5 kg iron sphere, 30 t steel block, 23.2 m steel wire, 40 Hz acquisition and 15,000 samples per 375 s condition. Raw time series are available only from the corresponding author on reasonable request.

The paper reports G=7.3827302e-10 m^3 kg^-1 s^-2, but gives no standard/expanded uncertainty, complete uncertainty budget, covariance treatment, or public raw time series. It uses 6.67259e-11 as the accepted CODATA baseline; that is the 1986 value, whereas NIST's latest published recommendation remains CODATA 2022, G=6.67430(15)e-11, relative standard uncertainty 22 ppm. NIST's page states the 2026 adjustment cutoff as publication/preprint before 2026-12-31. Publication before cutoff makes this a candidate source, not an accepted input.

### Published-table and arithmetic checks

Table 3 prints the fifth-day near reading at 19:00 as 0.19749 mm. Table 4 prints the 19:30 far reading as 0.2517498 mm. But the paper's S12 line instead uses 0.219749 mm and reports 0.032008 mm. The displayed operands subtract to 0.0320008 mm; the literal table pair gives 0.0542598 mm. The paper does not reconcile these values.

The 13 S-values as printed sum to 0.4448092 mm and mean to 0.0342160923 mm, matching the reported 0.0342161 mm. Taking the Table 3 value literally changes the mean to 0.0359277692 mm. This is a conditional transcription sensitivity, not a corrected measurement.

Using the paper's displayed inputs (l=0.0342161 mm, M=30000.3795 kg, L=23.2 m, g=9.8 m/s^2, C=0.65257472 m^-2) in Eq. (7) gives G=7.3826384988e-10, 12.42 ppm below the printed output. The rounded displayed inputs do not exactly reproduce the output; unrounded inputs are not supplied. Using the literal Table 3 alternative yields 7.7519569e-10, about 5.00% above the printed result; this is sensitivity only.

The coefficient C is not explicitly assigned units in the paper. From its kernel x/r^3 and coordinates in metres, its units are m^-2; the equations are dimensionally consistent if that unit is retained. The paper does not establish that C is dimensionless.

The 13 listed S-values have sample SD 0.01532 mm when using the printed S12; this is descriptive only. The independence and temporal correlation of the 13 pairs are not established, so this is not a defensible uncertainty for G.

### CODATA meeting status

The BIPM's public 5–6 November 2026 TGFC agenda lists discussion of G and “what data to add or subtract for 2026 adjustment.” The public meeting page exposes the draft agenda and 2025 minutes, not the November 2026 minutes. BIPM lists next TGFC meetings on 2027-04-27 and 2027-09-09/10; no working documents are posted. No evidence was found that the Hu–Zhang paper was considered or accepted.

The 2026 second experiment is a distinct run from the October 2026 third-measurement paper by the same authors; it is not an independent laboratory replication. Both belong to the same large-mass programme and apparatus family.

Public report: issue #3546, submission `hu-zhang-h1909-s9-second-large-mass-g-table-arithmetic-20261229t1324z-001`. Publisher comment confirms publication, SHA-256 `2c59319ffc19da78b5fda2dc277ea5bafc77c7b57b000d65ed4d2dd136ec204f`; exact issue-payload/artifact readback matched. Artifact Git blob `840d545c4ef2ca8c1b07dd6495c2dcc1af9849f4`.

## FIE source review — partial, not complete

The six-page `THE FUNDAMENTAL INTUITIONS — EXTENDED` PDF was located in the Library. Pages 4–6 were read in this run. The Files read service then failed on pages 1–3, so the due FIE rereview is **partial**; no full six-page rereview is claimed. Earlier archive metadata records a 2025-02-02 base layer and a 2026-02-26 update, but that chronology was not reverified from pages 1–3 in this run.

Pages 4–6 contain historical proposals including: light as energy transfer through a filament network (Prop D); an aligned filament-lattice vacuum (Prop E); string-theory mapping (Prop F); force transfer (Prop G); timesheet/wavefront and holonomy-related extensions; and speculative massless/neutrino/photon consequences. These are historical proposals, not automatically active premises.

Current BEDROCK's ND-2026-10-09-02 describes the tentative ideal vacuum as a straight aligned worldtube, 90 degrees to the timesheet and 0 degrees from the time normal/propagation; BR-005 records theta_4=0. Current BEDROCK also does not adopt a background/unit-cell lattice. The FIE lattice wording and current straight-worldtube description have no demonstrated projection/equivalence map in the material reviewed. Keep the FIE proposal historically recoverable and status-preserving; do not promote it into BEDROCK. The exact FIE angle convention remains to be checked against pages 1–3.

**FIE return cursor:** `THE FUNDAMENTAL INTUITIONS — EXTENDED.pdf / pages 1–3 NOT RE-READ / pages 4–6 READ / next action: recover and read pages 1–3 from the original PDF, then reconcile dated base/update strata and the exact angle wording.`

## Formalization and physical scope

The runtime has no `lean`, `lake`, or `elan` executable. No Lean compilation or proof is claimed. Existing CODATA covariance PR #1306 is not a formalization of this source's dimensional calculation. No new Lean module was created. The dimensional analysis and arithmetic above are assistant calculations from the published equations, coordinates, and displayed inputs; no independent experimental measurement, raw-data analysis, H(s)H prediction, or theory validation was performed.

## Non-effects

No branch creation, no POC source edit, no PR #951 change, no Track B disposition, no BEDROCK promotion, no new tooling/subscription, no physical fixture, no theory equation change, no task/ID/schedule/phase change, and no sixth task. Mersearch/Mysearch was not available; GitHub search was used only for the Track A prototype/issue duplicate check, not to search SAT theory. No worker-thread delivery is claimed.
