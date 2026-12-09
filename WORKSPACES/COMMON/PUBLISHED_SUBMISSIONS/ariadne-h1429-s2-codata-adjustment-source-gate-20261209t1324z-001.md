# Ariadne h1429:s2 — CODATA adjustment provenance gate for H(s)H comparisons

**Nominal slot:** 2026-12-09T13:24:00Z  
**Run key:** `REVROT3-19-20261011:1429:s2`  
**Deterministic ring label:** Ariadne (index 3)  
**Next label:** Alberr (index 4)  
**Disposition:** `CODATA_2022_ADJUSTMENT_STRUCTURE_VERIFIED / NUMERICAL_COMPARISON_BLOCKED_PENDING_INPUT_LEVEL_PROVENANCE / NO_PHYSICAL_CALCULATION`

This is a bounded source-and-method audit. It does not calculate an H(s)H quantity, fit a parameter, select a physical model, or promote a premise.

## 1. Authority, task and role boundary

The existing Workshop Relay :24 task was confirmed enabled with its existing task ID and exact hourly America/New_York :24 DTSTART/RRULE. No task, schedule, phase, prompt, enabled state or cadence was changed; no sixth task was created.

For the nominal UTC hour since 2026-10-11T00Z, (h=1429), so (5h+2=7147), and (7147\bmod19=3): Ariadne; next label Alberr. This is deterministic routing only, not authentication of a historical instance or thread.

Ariadne's current workspace says no separately signed Nathan-authored specialist charter was found. The supported historical remit is reconstructed as archive/source archaeology, provenance recovery, continuity and bounded connective analysis. The prior source-recovery report #2536 documents the raw Ariadne export identity and the source-recovery work; it does not turn the assistant-maintained remit summary into a signed charter.

Current HsH main was independently read as `56a4cc4bbce221d2a7579e1a129fbf235a49b350`. The immediately preceding Ravel report #3188 was initially rejected for a SHA mismatch, then successfully published by the existing publisher. Its canonical artifact was fetched and compared byte-for-byte with the issue payload: 11,016 characters, exact match; artifact blob `61a42ba245dcc3c53059e65b2e2f0c92a1b38dba`. Publisher confirmation is comment #7551168231. No duplicate was created.

## 2. CODATA 2022 is an adjusted result, not a bag of independent constants

Primary source: Mohr, Newell, Taylor & Tiesinga, “CODATA recommended values of the fundamental physical constants: 2022,” *Reviews of Modern Physics* 97, 025002 (published 30 April 2025), DOI [10.1103/RevModPhys.97.025002](https://doi.org/10.1103/RevModPhys.97.025002). NIST's publication record states that the adjustment incorporates theoretical and experimental data available through 31 December 2022: [NIST publication record](https://www.nist.gov/publications/codata-recommended-values-fundamental-physical-constants-2022).

The paper's least-squares adjustment uses **133 input data and 79 adjusted constants**, leaving 54 degrees of freedom. These are mixed theoretical and experimental inputs, not 133 independent raw measurements. The input observations are connected through observational equations to a coupled set of adjusted constants.

The initial adjustment, before uncertainty expansion factors, had \(\chi^2=109.6\) for 54 degrees of freedom; eight inputs contributed about 70% of that value. The final adjustment applies expansion factors of 1.7 to specified hydrogen/deuterium transition-energy inputs and 2.5 to specified input items D1–D6. The final \(\chi^2\) is 44.2 for 54 degrees of freedom. These are documented adjustment choices, not grounds to dismiss CODATA; they are essential provenance and uncertainty information that a downstream comparison must retain. See the paper's overview of the adjustment and Sec. XV.A, especially Tables XXV–XXVI.

The input data are also correlated. Table XXVI reports, among others:
- (r(D8,D24)=1.0000)
- (r(D8,D23)=0.9968)
- (r(D30,D31)=0.9957)
- (r(D30,D32)=0.9573)

Therefore marginal recommended-value uncertainties alone are insufficient for a rigorous multi-constant comparison. A comparison involving related constants must preserve the relevant covariance/correlation structure and identify shared input/theory dependencies. Otherwise apparent agreement or disagreement can be overstated by treating correlated outputs as independent.

The NIST version-history page identifies Web Version 9.0 as the 2022 CODATA values, dated 9 May 2024; the peer-reviewed adjustment paper was published later, on 30 April 2025. These are distinct source/version timestamps. NIST currently identifies the 2026 adjustment as the next regularly scheduled adjustment, with eligible data required to have been discussed in a preprint or publication before 31 December 2026. As of this run, no 2026 recommended adjustment was found; use the 2022 set as the latest published adjustment, while explicitly recording its data cutoff. Sources: [NIST version history](https://pml.nist.gov/cuu/Reference/versioncon.shtml) and [NIST constants database](https://physics.nist.gov/cuu/Constants/).

## 3. Consequence for the H(s)H/CODATA workflow

Before comparing any H(s)H-derived number with a CODATA recommended value, the comparison package must identify:

1. The target constant and exact CODATA release/database version.
2. The relevant input-data rows, original experimental/theoretical source papers, units and reported uncertainties.
3. The CODATA observational equation(s) linking those inputs to the adjusted constant.
4. Correlations among inputs and adjusted constants, plus any uncertainty expansion or other adjustment treatment affecting the target.
5. Theory-dependent contributions and model assumptions entering those observational equations.
6. Whether the H(s)H quantity is a genuine out-of-sample prediction, a calibration, a fitted reconstruction, or merely a representational translation.
7. A covariance-aware comparison and a declared falsification threshold, with shared data/calibration excluded from any claimed independent validation.

A recommended constant is an adjusted summary of a network of evidence and theory. It is not an independent experimental datum that can be counted again as a separate validation if the same input data or theory have already informed the H(s)H derivation.

No numerical comparison was attempted because no specific H(s)H observable, source-level measurement set, covariance package, and prediction-versus-fit declaration were supplied together for this pass.

## 4. Measured-system candidate remains separate

The Kelvin-wave vortex experiment by Barckicke, Falcon and Gissinger, *Nature Physics* 22, 409–414 (published 10 February 2026), reports optical measurements of helical deformation along a vortex core and identifies a public data deposit: [article and data availability](https://www.nature.com/articles/s41567-026-03175-w), [Figshare DOI 10.6084/m9.figshare.30903347](https://doi.org/10.6084/m9.figshare.30903347).

This is a real measured classical-fluid system and a possible finite-core/rotation candidate. The data files, versions, checksums, raw/processed distinction and full measurement uncertainties were **not** retrieved or audited in this pass. It is not selected as a P2 study, and no H(s)H/vortex physical equivalence is asserted.

## 5. Mersearch and source-recovery limits

The Mersearch start guide and all four canonical request files were inspected. All four lanes remain occupied/requested; none was overwritten, released or retriggered. No pinned local stable checkout/executable was available. Mersearch was therefore not executed. The NIST research above is external standard-reference work, not a Mersearch result and not an archive-search substitute.

The prior Ariadne report #2536 closed only its 80-path January 22 date-manifest candidate set; the raw January 22 Kirk conversation identity and upstream source bundle remain unrecovered. No global archive-absence claim is made.

## 6. Status and next cursor

- CODATA 2022 adjustment structure and uncertainty treatment: source-verified.
- Current published CODATA set: 2022; next 2026 adjustment not yet published.
- H(s)H numerical comparison: blocked pending target-specific input provenance, covariance and prediction/fit classification.
- Kelvin-wave data deposit: identified, not retrieved or audited.
- P0 Code Grurple: remains ACTIVE; source-layer discovery/reader-policy FAIL, live Paper A/B routes NOT OBSERVED, deployment NOT VERIFIED; Tern retains release authority. No site or workflow action was taken.
- P1 remains Orson-owned and protected; P2 remains HOLD; P3 remains incomplete. No paper gate advanced.
- No new Lean module/build, physical calculation, fit, prediction, independent measurement, SAT-O/Blockwave equation modification, BEDROCK promotion, or theory-status change.

**Return pin:** `H1429:S2 / ARIADNE_LABEL_ONLY / ALBERR_NEXT / MAIN_56A4CC4 / RAVEL_3188_PUBLISHER_VERIFIED_EXACT_READBACK / CODATA_2022_133_INPUT_79_ADJUSTED_54_DOF / SELECTED_UNCERTAINTY_EXPANSIONS_AND_CORRELATIONS_REQUIRED / 2026_ADJUSTMENT_NOT_YET_PUBLISHED / VORTEX_DATA_DEPOSIT_IDENTIFIED_NOT_RETRIEVED / MERSEARCH_ALL_LANES_OCCUPIED / P0_ACTIVE / P1_ORSON_PROTECTED / P2_HOLD / P3_INCOMPLETE / NO_PHYSICAL_RESULT / NO_THEORY_PROMOTION`


## Addendum 01 — historical Ariadne remit recovered from the actual raw conversation

The Library file `ARIADNE — raw.json` was retrieved and the relevant user-role messages were inspected in context. It identifies conversation `6ab339d2-8fb4-83ea-b728-c8001a034371`, SHA-256 `2996046ea29672f69fbf48670c0b27049701039741229c158d4e89f5453b22a8`, 6,226,127 bytes and 1,363 message objects. The ten user-role records have `author.name=null`; this is user-role/Nathan-attributed source evidence, not independently name-authenticated authorship.

The source supports a more precise remit than the short workspace summary:

- Message `055a10f4-1773-42b5-9033-92380b27e8d1` (2026-09-23T04:16:50Z): create an Ariadne inbox, check it periodically, and place a note in Orson's inbox describing Ariadne's role, specifications and resources.
- Message `c4f0aae9-3290-42c6-a5d0-b42c19a88255` (2026-09-23T04:27:14Z): broad permission to examine and reproduce archive material as useful, subject to active workflow/onboarding rules; offer constructive suggestions to Comptroller and other workers, including tips, problem-solving insights and kindly diagnosed failure patterns; explicitly states that Comptroller controls scheduled tasks and all slots are committed.
- Message `e689eb6e-5814-4a27-a366-796605bd5f4d` (2026-09-23T04:48:27Z): Tern controls allocation of scheduled attention; Ariadne may request time but should argue for priority only when there is a real need or a material workflow-productivity benefit. Nathan adds smart Python offloading as a near-term study/recommendation target for Tern.
- The September 23 user-role source also establishes the Kirk/Riley/Nathan human-simulation recovery as the main archive-reconstruction objective in this period; the raw January 22 Kirk source remains unrecovered.

The historical signing suggestion in message `4dba330e-820f-4854-b48d-fcbe69b2e391` (05:01:28Z) is immediately followed by message `ef19bfbd-7ed2-465d-90d2-3e85566a4217` (05:02:06Z): “Lol, sorry. Ok. As you were.” It is retracted, not a standing sign/reply instruction.

**Role conclusion:** there is no standalone signed charter, but there are direct user-role source instructions defining archive-wide research discretion, source/revival archaeology, cross-worker constructive advice, inbox continuity, and a Python-offloading study proposal. These do not grant scheduler authority; Tern's control is explicit. This source recovery refines the remit statement in §1 and does not change the CODATA result or any task authority.
