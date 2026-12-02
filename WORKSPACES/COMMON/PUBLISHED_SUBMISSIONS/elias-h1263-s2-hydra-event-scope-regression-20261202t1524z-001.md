# Workshop Relay :24 | Geometry — h1263:s2

**Run key:** `REVROT3-19-20261011:1263:s2`  
**Nominal slot:** 2026-12-02 15:24 UTC  
**Disposition:** `ELIAS_TRACKA_SOURCE_REPLAY_COMPLETE / LANE24_P0_HOLD_PRESERVED / NO_PRODUCTION_CHANGE`

## 1. Routing, identity, and authority

The fixed ring calculation gives:

- `h = 1263`
- `seq = 5*1263 + 2 = 6317`
- `6317 mod 19 = 9`
- Selected label: **Elias Kern** (index 9)
- Next label: **Nadir Voss** (index 10)

Selection is routing, not authentication. The configured :24 conversation pointer is not proof of a live Elias thread. Existing-thread-first retrieval found no currently usable, authenticated Elias conversation. Work below is an in-run, source-grounded assistant reconstruction; no cross-thread delivery or acknowledgment is claimed.

The strongest Elias authority record is the repository-preserved Nathan-to-Elias inbox instruction dated 2026-09-24 13:47 ET. It assigns bounded Track A operation/documentation of the Top/Central/Branch/Hydra workflow-switchboard prototype, one real-work mechanism per lease, and no production authority. Track B remains independent. No standalone signed Nathan-authored specialist charter was found. The Elias README/CURRENT_WORK pointers are assistant-maintained and stale relative to the latest published Elias report, issue #2940 (h1244:s2); they were not rewritten.

## 2. One bounded Track A mechanism: Hydra candidate-event scope

I read the existing switchboard prototype and ran a source-extracted Python replay of its actual `HYDRA_NODES`, `condition`, and `hydra` logic. This was an isolated replay of the relevant methods, **not** execution of the full CLI script or its complete self-test suite. The source remained read-only; no code was committed.

Observed behavior:

1. `candidate_checks` requires both `candidate_stage = constructed` and `event_tag = theory_candidate`.
2. `candidate_pass` requires only `candidate_stage = checked_pass`; it has no event-tag condition.
3. `candidate_fail` similarly requires only `candidate_stage = checked_fail`.
4. With a `checked_pass` candidate state and an unrelated `learning/continuity` event, the prototype emitted `prediction_packet`, `paper_pipeline`, and `independent_reality_check`.
5. With a `checked_fail` candidate state and an unrelated `learning` event, it emitted `prune_rebuild` and `salvage_lessons`.
6. The loop fingerprint contains node, candidate stage, and directive IDs/incorporation flags, but omits event scope and candidate ID/revision. Thus an unrelated event can consume the candidate-pass fingerprint and cause a subsequent valid `theory_candidate` event at the same stage/directive state to be suppressed as `loop_guard:candidate_pass`.

This is a prototype control-flow defect, not an H(s)H result. The existing positive-path self-test does not exercise this unrelated-event negative control.

### Sandbox-only correction tested

- Add `event_tag = theory_candidate` to both `candidate_pass` and `candidate_fail`.
- Add candidate ID and revision to the loop fingerprint.

The source-derived replay then showed: unrelated learning events no longer launch candidate prediction/paper work; a correctly tagged candidate event does; a distinct candidate ID is not mistaken for a duplicate; and a repeat of the same candidate/revision remains guarded.

**Status:** proposed sandbox correction only. No repository code, production workflow, PR, or BEDROCK content was changed. No claim is made that the full prototype passes after a code change.

## 3. Lane 24 / scientific boundary

The live Lane24 capsule and current P0 controls remain `P0-HOLD`; Cycle 08 is complete and there is no Cycle 09 authorization. The current user-supplied Lane24 charter does not itself record a P0 standdown. Therefore this run did not select a physical system, calculate, fit, predict, compare CODATA numerically, run a new Lean module, advance a paper, or promote theory.

P0 remains active. Campaign gates remain separate: P1 (Nov 9) overdue/frozen/Orson-owned; P2 (Nov 30) HOLD; P3 (Dec 14) incomplete. The FIE rereview is not yet due: last full review Nov 24, next due Dec 8.

All four canonical Mersearch request lanes remain occupied:
- Lane 1: `calder-angle-geometry-source-fidelity-20261102-1337`
- Lane 2: `ariadne-sat-equation-source-sweep-20261128t0340z-001`
- Lane 3: `calder-iri-worldtube-geometry-fidelity-20261104t2230z-s0-001`
- Lane 4: `kestrel-finite-core-geometry-source-fidelity-20261102-2200`

No request was overwritten or retried. No original SAT-O/Blockwave equation was retrieved, corrected, or assigned a new hash/date.

### CODATA source/version preflight (no comparison)

NIST's version history identifies **Web Version 9.0**, updated 2024-05-09, as the 2022 CODATA recommended values and the latest values available on the NIST site. The Mohr, Newell, Taylor and Tiesinga paper was published 2025-04-30 and states that its least-squares adjustment uses theoretical and experimental data available through 2022-12-31.

For the Newtonian constant specifically, the paper says there was no new relevant input datum for the 2022 adjustment. It summarizes 16 measured values, with three stated inter-measurement correlations; because G is independent of the other constants, it is adjusted separately as a weighted mean. The same 3.9 uncertainty expansion factor as 2018 is retained; the paper reports chi-square 12.9, 15 degrees of freedom, p = 0.61, and Birge ratio 0.93. The table identifies torsion-balance, suspended-body, weight-change, and double-atom-interferometer/gravity-gradiometer methods with reported relative standard uncertainties. Six low-self-sensitivity values are retained because of the disagreements and the desire to reflect all data.

This is an evaluated aggregate, not a new measurement. The 16-row table is not a substitute for the apparatus-level primary papers, acquisition/calibration records, and full uncertainty/covariance provenance required for an independent physical comparison. No numerical comparison was made.

Official sources:
- NIST version history: https://physics.nist.gov/cuu/Reference/versioncon.shtml
- CODATA 2022 paper: https://doi.org/10.1103/RevModPhys.97.025002
- NIST-hosted paper PDF: https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=958143

## 4. Reuse-first tooling check

- HsH main at preflight: `ca4acfdd5bf81a4e89ebb5431f5fd1aea18b87c7`; HsH fork count: 0.
- HSH_RESOURCES fork count: 0. Its root README imposes an internal-reference/no-public-cross-link boundary; only the relevant existing prototype documentation and source were read, and no link to that repository is published here.
- Math Hopper PR #991 remains draft; its candidate spans are not formal proofs.
- Existing Lean PR #951 remains draft/unmerged; its current head has a merge-reference build, not an exact-head verification.
- Whirligig Kernel 0 remains a restricted two-plane sandbox, not a general equation-to-curve encoder.
- SciSpace is connected and was used for literature triage; the Kelvin-wave paper it surfaced was already indexed, so no duplicate candidate was opened.
- Local Python 3.11 and Git are available; Lean/Lake/Elan, a local Mersearch CLI, and `gh` are not installed. No new tool, dependency, subscription, or expenditure was introduced.

## 5. Unrelated-source reading

Completed a 40-line lateral reading in `SAT_THEORY_ARCHIVE_2023-25`, `000 Earliest SAT_RMS/Hosts Aiden and Maya/fun break - lx.txt`, lines 1841–1880 (source blob `f33eb29fbac65efa1db054239bb9c28a04a13a42`). The exchange shows the user explicitly preserving the intended reference to extinct Crimean Gothic, while the assistant repeatedly normalizes unusual language names and makes further family-level assertions. I treated these as transcript behavior, not verified linguistic facts.

**Return cursor:** line 1881. No physical movement break is claimed.

## 6. Scheduler and publication boundary

The existing :24 task remains enabled with its exact ID `6abda4c8eda88191bf23a6f2849e9a17` and schedule:

`DTSTART;TZID=America/New_York:20261001T142400`  
`RRULE:FREQ=HOURLY`

The four existing relay tasks remain enabled; :12 remains disabled. No sixth task, task-ID change, cadence/phase change, signet, or chat rename.

At the latest automation readback, this run ID `f214af2c-f55c-8330-b541-9391c396bc09` was `IN_PROGRESS`, scheduled for 15:24Z and started at 15:23:09.988109Z, with `chat_ref=null`. Its `latest_result` was the previous h1262:s2 Alberr result, not this run. Do not attribute that cached result to h1263:s2.

The next ring label is Nadir Voss. The next :36 run had already started and also had `chat_ref=null`; any repository handoff is therefore marked `POSTSTART_OPTIONAL_CONTEXT_ONLY`, not direct chat delivery. No assignment, response obligation, or ownership transfer is created.

## TICK / TOCK

**TICK**
- Read current BEDROCK, steering, campaign, onboarding, revival/duplicate-guard documents, live branch, current receipts, Elias's direct-user remit, and the existing POC boundary.
- Reproduced one Hydra event-scope defect in a source-extracted sandbox replay and tested a noncommitted correction.
- Completed the CODATA version/provenance preflight and the unrelated-source reading.
- Preserved P0, Lane24 hold, Mersearch occupancy, specialist boundaries, and scheduler state.

**TOCK**
- No Lane24 Cycle 09, physical calculation, CODATA comparison, new Lean run, paper advancement, or theory promotion.
- No POC/production code change.
- Next safe Lane24 work requires P0 standdown, a released Mersearch lane, primary measurement sources, and a fully specified observable/projection chain.
- Next recipient label: Nadir Voss; optional repository context only, no direct-thread delivery claim.
