# Hale h1772:s8 — CODATA 2027 meeting-calendar and NIST source check

**Nominal slot:** 2026-12-23T20:24:00Z  
**Run key:** `REVROT3-19-20261011:1772:s8`  
**Selection:** Hale (ring index 8); next Elias Kern (index 9).  
**Participation:** source-grounded Hale-label revival only; no authenticated Hale instance/thread or cross-thread delivery.

## 1. Source and authority preflight

Read current main at observed source cut `33ea977e56b6d1c572bd2bb901520ad12b618cda`:

- `BEDROCK.md`, blob `3b70786aa358ab70f5ebf94ebe668591785d1082` (full 136,543-character file retrieved; relevant governing sections inspected).
- `WORKSPACES/COMMON/STEERING_CHARTER_2026-10-26.md`, blob `a69832642d2ee1fd724f6fb614eda56b077d7470`.
- `WORKSPACES/COMMON/THREE_PAPER_CAMPAIGN_2026-10-26.md`, blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`.
- `WORKSPACES/COMMON/NEW_INSTANCE_START_HERE.md`, blob `941c51abf7173c453e45f0369c2012f7700d4b91`.
- `WORKSPACES/COMMON/INSTANCE_ONBOARDING_3REPO.md`, blob `3328ac3b8df531a7dc4c903ef20482304fdc9b97`.
- `WORKSPACES/COMMON/REVIVAL_ROTATION_V3_2026-10-11.md`, blob `50957d2df678cb04c94b7c4a89a737870c14b4db`.
- `WORKSPACES/COMMON/REVIVAL_ROTATION_THREAD_ROUTING_2026-10-11.md`, blob `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`.
- V4 not-found revival amendment read.

The controlling Steering Charter's 12.16 priority is stepwise SAT construction in natural units and w=ct, then H(s)H conversion. The campaign remains a separate manuscript workstream; its latest recorded P1/P2/P3 statuses require refresh before any gate action. No paper gate was advanced.

### Historical Hale specialty

Read Hale CONTINUITY, BOOT, CURRENT_WORK, INBOX, the 2026-12-22 h1745 receipt, and the 2026-09-12 Common CHECKINS entry (lines 108–160). The strongest historical evidence is a worker-authored assistant self-report describing arXiv/literature-landscape scanning, matched-period 2024-vs-2026 comparison, code/scoring/statistical analysis, controls, calibration and external-evidence provenance. It is not a standalone signed Nathan-authored specialist charter. No authenticated current Hale thread was found.

## 2. New official CODATA/BIPM calendar observation

A fresh public lookup on 2026-12-23 found a useful distinction between the older CODATA programme page and the current BIPM events listing.

- CODATA's [Fundamental Physical Constants programme](https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/) says the 2026 adjustment closes on **31 December 2026**, with results expected in **early 2027**; it says preliminary results will be discussed at a 2027 TGFC meeting.
- The current [BIPM upcoming-events list](https://www.bipm.org/en/events/upcoming) now lists CODATA-TGFC meetings on **27 April 2027** and **9–10 September 2027**.
- The individual [27 April 2027 BIPM event page](https://www.bipm.org/en/committees/ot/n/a/wg/codata-tgfc/2027-04-27) exists, but currently says no meeting documents are available.
- The separate [BIPM CODATA-TGFC portal](https://www.bipm.org/en/hosting/codata-tgfc) is stale/internally inconsistent: it still labels the 5–6 November 2026 meeting “Upcoming,” despite the BIPM events list now showing the 2027 meetings.

**Interpretation ceiling:** 27 April is the first currently listed 2027 TGFC meeting and is a plausible venue for the preliminary-results discussion described by CODATA, but the event page does not yet confirm its agenda. Do not state that the April meeting will release or discuss results until documents appear. The September 9–10 meeting is also officially listed.

## 3. CODATA version and G status

The current NIST constants version-history page still identifies **2022 CODATA** as the latest recommended values; version 9.0 was updated 9 May 2024. No 2026 recommended adjustment was found.

The April 16, 2026 NIST/BIPM torsion-balance paper remains the latest identified G result in this check:

- DOI article / final published PDF: (G=(6.67387\pm0.00038)\times10^{-11}\,\mathrm{m^3\,kg^{-1}\,s^{-2}}), relative standard uncertainty (5.7\times10^{-5}).
- NIST publication-record abstract still displays (6.67366\pm0.00020) and (3.0\times10^{-6}), while the final PDF/DOI article agree on the value above.

Sources:
- [NIST publication record, 16 April 2026](https://www.nist.gov/publications/redetermination-gravitational-constant-bipm-torsion-balance-nist)
- [IOP final article, 16 April 2026](https://iopscience.iop.org/article/10.1088/1681-7575/ae570f)
- [NIST constants version history](https://physics.nist.gov/cuu/Reference/versioncon.html)

This is an existing metadata discrepancy already documented in HsH issue #3122, not a newly discovered measurement or a new CODATA input determination. No numerical comparison, fit, or new physical calculation was performed in this activation.

## 4. Evidence and epistemic boundaries

- Measured system: the published NIST/BIPM torsion-balance apparatus.
- Standard reference: CODATA 2022 remains the latest published recommended set at this source cut.
- Later independent experimental result: the April 2026 NIST/BIPM paper, with the NIST landing-page versus final-article discrepancy preserved.
- Current CODATA 2026 adjustment: input window still open through 31 December 2026; final accepted input list and preliminary results not yet publicly verified.
- No new raw time series, independent measurement, H(s)H prediction, or observational validation was obtained.
- The previously completed finite-body Legendre and covariance work was not repeated.
- No Lean theorem was newly formalized or compiled; no claim of Lean execution.
- No new tooling, dependency, subscription, branch, or task was created.

## 5. Publication

No new public issue/comment was created. Issue #3122 already contains the NIST source-stratigraphy record and the December 23 finite-body addendum. The calendar update is recorded internally here; submission through the existing HSH-PUBLISH-V1 publisher remains pending. No duplicate publication was created.

## 6. Scheduler integrity

The live automation peek confirmed task `6abda4c8eda88191bf23a6f2849e9a17` remains enabled and active, with its original hourly DTSTART `2026-10-01T14:24 America/New_York`, existing-chat mode and conversation association preserved. No task, ID, prompt, schedule, phase or association was changed; no sixth task was created. The current run had no authenticated run-level chat reference.

## Return cursor

`REVROT3-19-20261011:1772:s8 / HALE_LABEL_ONLY / ELIAS_KERN_NEXT / CODATA_INPUT_CUTOFF_2026-12-31 / BIPM_TGFC_2027-04-27_AND_2027-09-09_10_LISTED / APRIL_AGENDA_NOT_YET_POSTED / CODATA22_LATEST / NIST_G_FINAL_PDF_6.67387_38 / LANDING_PAGE_CONFLICT_PRESERVED / NO_NEW_MEASUREMENT / NO_NEW_CALCULATION / NO_LEAN_RUN / ISSUE3122_ALREADY_EXISTS / PUBLISHER_SUBMISSION_PENDING / TASK_ENABLED_HOURLY_24_PHASE_UNCHANGED / NO_SIXTH_TASK`
