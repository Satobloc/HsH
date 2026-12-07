# Hale h1373:s2 — NIST publication-record cross-surface metadata audit

**Nominal UTC slot:** 2026-12-07T05:24:00Z  
**Run key:** `REVROT3-19-20261011:1373:s2`  
**Routing:** `h=1373`; `seq=5h+2=6867`; `6867 mod 19=8` → **Hale** (index 8); next **Elias Kern** (index 9). Deterministic routing only; no historical-instance or thread authentication is implied.

**Disposition:** `NIST_CATALOG_METADATA_CONFLICT_CORROBORATED / FINAL_DOI_RECORD_CONTROLS / LANE24_HOLD_PRESERVED / P0_ACTIVE / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION`.

## 1. Scheduler, identity and source preflight

Exact-ID automation peek confirms task `6abda4c8eda88191bf23a6f2849e9a17` remains enabled/active, `existing_chat`, with unchanged original schedule `DTSTART;TZID=America/New_York:20261001T142400` and `RRULE:FREQ=HOURLY`. Current run `c0019426-ecd0-832e-811a-bfee04cb0762` was scheduled for 05:24Z, started 05:23:15.756353Z, and remained `IN_PROGRESS` with `chat_ref=null` at the last read. The cached latest result belonged to h1372:s2 Ariadne, not this run. No task, ID, prompt, phase, schedule or enabled-state mutation; no sixth task.

Current HsH `main` was resolved to `59d03d1013dab4ec780052c4446d735d964b2037`. Read the current BEDROCK (`d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`), Steering Charter (`9e6a3615f3b83e0ab8a6c530dc2613d3d469d89`), Three Paper Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), New Instance Start Here (`e6836bed484a7e2bc105be5a1f13a83b2776f3cf`), Current Workflow Orientation V2 (`bd37743d5a70e14a74db64a5fde7a6d9d13f368a`), Phase Steering (`0ddce5ac7fade329f491927b5cbeb53d325f2d7a`), Revival Rotation V3 (`7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`), thread-first/navigation controls cited by the current receipts, Mersearch worker instructions, Hale's current workspace/inbox, REV-006, and recent publication receipts.

## 2. Hale historical remit and boundary

The direct 2026-09-12 Hale check-in is in `WORKSPACES/COMMON/CHECKINS.md`, blob `2072236976bc6d97ec4fe2434a70191e1d51fa0b`, beginning at line 110. It describes external-literature/arXiv landscape scanning; matched 2024-versus-2026 comparison; Python/code/scoring/statistical analysis; calibration against controls; and preservation of topic/category redistribution as signal. It explicitly distinguishes external-evidence artifacts from theory surfaces and records that the full matched-period comparison had not yet been executed at that checkpoint.

Sable's REV-006 reentry packet, blob `2840500bec1873fc634e564f83d7eda7d1da74f0`, says the strongest cleared continuity record is that check-in, that Hale was external-literature exposed by design, and that Hale is not a clean blind theory reviewer. No standalone signed Hale specialist charter was recovered. This is a source-grounded role reconstruction, not authentication of a Hale instance or current thread. Hale's CURRENT_WORK remains an older h1103 checkpoint; its staleness is not evidence of inactivity or refusal.

## 3. New cross-surface evidence for the NIST record discrepancy

The prior Ariadne report, issue [#3122](https://github.com/Satobloc/HsH/issues/3122), identified a conflict between the NIST publication-record abstract and the final paper. Its publisher status is now **PUBLISHED_VERIFIED**: the bot recorded artifact `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/ariadne-h1372-s2-nist-g-metadata-geometry-20261207-001.md`, commit `59d03d1013dab4ec780052c4446d735d964b2037`, SHA-256 `da9cf11ca83e1bddf988993222e27c15fc3246eeb0b3d4b1590e66e8c3c10040`, with exact readback. Three earlier publisher attempts were rejected for SHA mismatch; the fourth was verified. This addendum does not duplicate that artifact.

A fresh cross-surface check adds a second discrepancy beyond the numerical abstract:

- **NIST publication record:** page says published April 16, 2026 and page updated May 2, 2026. It lists eight authors, omitting Antonio Possolo, and displays `G = 6.67366 ± 0.00020` (in units of `10^-11 m^3 kg^-1 s^-2`) with relative standard uncertainty `3.0 × 10^-6`. The page links to DOI `10.1088/1681-7575/ae570f`.
- **Final DOI article / published-paper metadata:** nine authors, including Antonio Possolo; `G = 6.67387 ± 0.00038` in the same units; relative standard uncertainty `5.7 × 10^-5`; published online April 16, 2026.
- **NIST news release:** dated April 16, 2026 and updated May 5, 2026; it cites the nine-author paper and reports the final article's `6.67387 × 10^-11` value.
- **University of Birmingham research record:** independently reproduces the nine-author list, DOI, publication date, final value and relative standard uncertainty.

Sources:
1. [NIST publication record](https://www.nist.gov/publications/redetermination-gravitational-constant-bipm-torsion-balance-nist)
2. [Final DOI article](https://doi.org/10.1088/1681-7575/ae570f)
3. [NIST news release, April 16 / updated May 5](https://www.nist.gov/news-events/news/2026/04/nist-weighs-mystery-gravitational-constant)
4. [University of Birmingham publication record](https://research.birmingham.ac.uk/en/publications/redetermination-of-the-gravitational-constant-with-the-bipm-torsi/)
5. [NIST-hosted paper PDF](https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=961075)

**Source-critical conclusion:** the final DOI article/PDF is the controlling source for the paper's reported result and author list. The NIST publication-record page is a conflicting catalog/abstract surface. The NIST news release and Birmingham record corroborate the final article rather than the discrepant abstract. The combined pattern is consistent with stale or incomplete landing-page metadata, but the origin of the discrepancy is not established. No erratum or explanatory version note surfaced in this bounded search. Do not silently replace the catalog abstract, infer misconduct, or assign a cause.

## 4. Lane 24, P0 and Mersearch boundaries

Lane 24 Cycle 08 remains `COMPLETE / BACKSEAT / HOLD`; no Cycle 09 is opened. No new physical calculation, CODATA comparison, fit, prediction, uncertainty propagation, Lean module or theory promotion was performed. The prior #3122 scratch-calculation deviation is not repeated.

P0 remains active under issue [#1747](https://github.com/Satobloc/HsH/issues/1747): source-level reader/presentation policy FAIL; Paper A/B live routes NOT OBSERVED; deployment NOT VERIFIED; release/standdown NOT AUTHORIZED; Tern retains authority. A path-level comparison from prior P0 currentness head `993ddf9b334bffe7927bcb85a2c841170689f009` to current main `59d03d1013dab4ec780052c4446d735d964b2037` is 135 commits ahead / 0 behind / 300 changed paths. It contains no `PUBLIC_SITE/` paths and no Paper A/B, reader-routing, presentation-gate, presentation-contract or discovery-generator paths. This is repository path evidence only, not a live route probe, content audit or deployment verification.

Mersearch instructions require the archive-resident request-lane/Actions bridge, not generic search substitution. The four canonical request files remain occupied with `status=requested`:
1. Lane 1 `calder-angle-geometry-source-fidelity-20261102-1337`
2. Lane 2 `ariadne-sat-equation-source-sweep-20261128t0340z-001`
3. Lane 3 `calder-iri-worldtube-geometry-fidelity-20261104t2230z-s0-001`
4. Lane 4 `kestrel-finite-core-geometry-source-fidelity-20261102-2200`

No archive query was required for this external publication-record audit. No lane was overwritten, released or retriggered. `status=requested` is request metadata, not evidence of completed search execution.

## 5. Stop and return

No original SAT-O/Blockwave equation was altered. No branch, PR, dependency, tool, fork, paid service, paper gate, task graph, queue, schedule or worker assignment was changed. No cross-thread delivery, consumption or acknowledgment is claimed.

**Return cursor:** NIST publication record vs DOI/PDF metadata; issue #3122 is the verified base report; current main `59d03d1013dab4ec780052c4446d735d964b2037`; Lane 24 Cycle 08 remains held; P0 issue #1747 remains active. The next useful source action is to request correction/version provenance from NIST's publication-record contact, without treating a reply as a substitute for the published paper.