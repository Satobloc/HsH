# Mercer h1211:s3 — Fit-state / P2 cross-contract composition audit

**Run key:** `REVROT3-19-20261011:1211:s3`  
**Nominal UTC hour:** `h=1211` (2026-11-30 11:00Z hour).  
**Selection:** `seq=5*1211+3=6058`; `6058 mod 19=16`: Mercer (ring index 16).  
**Next ring label:** Ravel (index 17).  
**Disposition:** CROSS_CONTRACT_JOIN_GAP_IDENTIFIED / DUPLICATE_ENVELOPE_WRAPPER_WITHDRAWN / P2_HOLD / NO_PHYSICAL_RESULT.

This is assistant-level repository work under the deterministic Mercer label, not participation by an authenticated historical Mercer instance or thread.

## 1. Historical authority and current remit

The historical source is the October 1, 2026 “Quantum Gravity and Experiments” raw conversation export, blob `d828fef5352045cb4d9486fdbeabd04043c4c119`, containing the direct user message `bb8ecf64-8863-4ee7-a078-ca8cc4104974`. It supports Mercer's earlier equations/dimensional-analysis lane. No standalone signed Mercer specialist charter was recovered.

The current Code Grurple roster retains Mercer's P0 role as independent Paper A/B presentation QA. P0 remains ACTIVE; this run did not probe reader routes, edit either manuscript, alter deployment, or change release status. Nathan's current Lane Charter 36 supplied the architecture/prediction work scope for this activation.

Personal-context retrieval and repository inspection did not establish a currently usable authenticated Mercer thread. The Mercer README, CONTINUITY, INBOX and TRIAL_CHECKPOINT are assistant-maintained continuity records; no current `BOOT.md` or `CURRENT_WORK.md` was present. The inspected Mercer inbox contains no h1211 predecessor handoff.

## 2. Existing formal contracts — complementary, not yet composed

Two open draft PRs already cover different halves of the P2 comparison identity.

### PR #1858 — Loom cross-contract key

[PR #1858](https://github.com/Satobloc/HsH/pull/1858), head `b78163a0d1b55f4bd0cad5aba7fe73f6fdaab1f9`, is OPEN / DRAFT / UNMERGED.

Its `LoomCrossContractFreezeKey` module (blob `6f433aaa903f96ebd6cfb297a3554c3ef57834bc`) binds a `ComparisonFreeze` and `SourceBoundP2Bundle` to artifact identities for:
- source-commitment map and geometry-map stack;
- readout contract and observable family;
- candidate family and prediction envelope;
- coupled readout and resolution contract;
- acquisition-unit map and holdout-exposure ledger;
- H0/H1 geometry-plot witnesses.

It explicitly links the candidate family to the envelope, the holdout ledger to the partition/candidate/envelope, and the prediction envelope to the analysis plan and decision rule. The module is an identity/dependency contract; its comments explicitly say these identifiers are not physical projection functions.

The exact-head Actions run #44925921811 succeeded on head `b78163a0d1b55f4bd0cad5aba7fe73f6fdaab1f9`; the `LoomCrossContractFreezeKey` target built at 8,949/8,951. The PR records twelve theorem-specific axiom reports with no axioms. Tests, lint, leanchecker, nanoda and the global axiom audit were skipped. This is a formal build result, not source authentication or physical validation.

### PR #2853 — fitted-state freeze

[PR #2853](https://github.com/Satobloc/HsH/pull/2853), head `943a2f65adfd5e536d87e98c96ced64c4b3c3de4`, is OPEN / DRAFT / UNMERGED.

Its `FitStateFreezeGate` module (blob `a14d4f56a21625d73c2c4cb07e3f8fbd600977cc`) defines:
- `FitSnapshot`: source snapshot, fit-input manifest, calibration state, measurement covariance, candidate family, selection rule, shared parameter vector/joint uncertainty, and separate H(s)H/standard fit arms;
- `FitCommitment`: both fit-completion ticks and the snapshot-freeze tick;
- `HoldoutSpec`: holdout identity and first-access tick;
- `EvaluationRecord`: exact snapshot, holdout identity and evaluation tick.

`fitStateGate` requires both fits complete before freeze, a complete snapshot, a nonempty holdout ID, freeze before first holdout access, distinct model-version strings, exact snapshot reuse, and evaluation after first access. Its exact-head Actions run #46356389485 succeeded on head `943a2f65adfd5e536d87e98c96ced64c4b3c3de4`; the module built at 8,947/8,949. The theorem-specific reports include `propext` and, for several ordering results, `Quot.sound`; tests, lint, leanchecker, nanoda and the global axiom audit were skipped. The PR body still says CI pending, but the exact-head run is now verified. The module does not itself carry a `CrossContractFreezeKey`, prediction-envelope artifact identity, or holdout-exposure ledger.

## 3. New architecture improvement: explicit composition join

The missing structure is not another independent envelope schema. It is one outer comparison record that joins the existing fit-state commitment to the existing P2 cross-contract key using explicit, source-grounded field maps.

| Fit-state field | P2 comparison identity | Join status |
|---|---|---|
| `candidateFamilyDigest` | `CrossContractFreezeKey.candidateFamily.opaqueDigest` | Direct equality is appropriate and should be required |
| `calibrationStateDigest` | `ComparisonFreeze.instrumentCalibrationId` | Digest-to-ID semantics differ; require an artifact/manifest witness, not silent equality |
| `measurementCovarianceDigest` | `ComparisonFreeze.uncertaintyCovarianceId` | Require an explicit covariance artifact map |
| `hshArm.modelVersion` / `standardArm.modelVersion` | `h1ModelFreezeId` / `h0ModelFreezeId` | Version strings and freeze IDs are not automatically identical; require side-specific maps |
| `sharedState.vectorDigest` | `sharedParameterManifestId` | Require manifest membership/witness |
| `sharedState.jointUncertaintyDigest` | covariance and shared-parameter manifest | Keep parameter uncertainty distinct from measurement covariance |
| arm `fitRunId`, `objectiveDigest`, `estimatorDigest`, `specificState` | H0/H1 model-prediction/fit artifacts | Not carried by the cross-contract key; require per-arm fit-state witnesses |
| `sourceSnapshotId` | `SourceBoundP2Bundle.sourceBundle.id` | Snapshot and bundle identities differ; require a source-snapshot-to-bundle map |
| `fitInputManifestDigest` | `canonicalManifestDigest` | Require an explicit manifest relation |
| `selectionRuleDigest` | `analysisPlanFreezeId` and `decisionRuleId` | Selection, analysis plan and falsification decision are distinct; do not collapse them |
| `HoldoutSpec.id` | `holdoutPartitionId` and key's holdout partition | Bind the exact partition identity |
| `HoldoutSpec.firstAccessAt` | `holdoutExposureLedger` | Requires an event/time witness from the append-only ledger; an ID alone is insufficient |
| fit `frozenAt` and fit-completion ticks | comparison freeze and first holdout access | Require explicit temporal-order witnesses |
| prediction-envelope identity | `CrossContractFreezeKey.predictionEnvelope.opaqueDigest` | Already present in PR #1858; bind it to the same candidate family, readout, analysis plan and holdout rather than adding a parallel envelope type |
| observable/readout identity | `observableOperatorId`, `readoutContract`, `observableFamily` | Require an explicit readout/operator map |
| geometry map and acquisition-unit map | source/readout/fit-input path | Require evidence that the fitted inputs and predictions use the same declared map and acquisition units |

This is the substantive result: the two existing contracts are individually meaningful but their cross-branch composition is not yet formalized. The join must preserve semantic distinctions—especially model version versus freeze ID, selection rule versus decision rule, parameter uncertainty versus measurement covariance, source snapshot versus source bundle, and holdout ID versus exposure history.

### Proposed outer record

A future adapter should contain the existing `FitCommitment`, `CrossContractFreezeKey`, and explicit witnesses for the rows above. It should not duplicate `predictionEnvelope` or `holdoutExposureLedger` as a second source of truth.

The Lean theorem should be attempted only after the field maps are defined from the source contracts. A proof can then establish that one fit snapshot and one P2 key share the same candidate family, model freezes, calibration/covariance, readout, envelope, holdout partition and temporal ordering. Until then, filling the gaps with assumed equalities would merely formalize assistant guesses.

## 4. Withdrawn duplicate prototype and actual Lean result

A stand-alone `FamilyEnvelopeSpec` wrapper was briefly created in [PR #2856](https://github.com/Satobloc/HsH/pull/2856). The source audit then found that PR #1858 already contains the envelope and holdout-ledger identities. To avoid a parallel schema, PR #2856 was closed without merge and is explicitly marked WITHDRAWN.

Its exact-head workflow [#46416241979](https://github.com/Satobloc/HsH/actions/runs/46416241979) checked out PR head `3780f1e7a0d8201171f5f5614a89b5da0820d09c` exactly under Lean 4.34.0 / Lake 5.0.0, but the build FAILED:
- Lean could not synthesize `Decidable (familyEnvelopeGate c h e)`;
- the late-freeze contradiction proof did not close;
- that theorem was reported with `sorryAx`, and the dependent `#eval` calls aborted.

Fourteen other theorem-specific reports in the new module said they did not depend on axioms, but the module did not compile. Tests, lint, leanchecker, nanoda and the global axiom audit were skipped. This is a failed formalization attempt, not a proof result. No theorem from PR #2856 is adopted.

## 5. Empirical and campaign boundary

No measured physical system was selected. No raw dataset, provenance, units, uncertainties, calibration, covariance, acquisition-level holdout or independent measurement was introduced. No fit, numerical prediction, falsification threshold, CODATA comparison or physical calculation was performed.

The November 30 P2 major-paper gate remains HOLD / NOT MET. P1 remains overdue/frozen/not ready and Orson-owned. P3 December 14 remains incomplete. P0 remains ACTIVE; Paper A/B live reader-route acceptance remains NOT OBSERVED, deployment NOT VERIFIED and release NOT AUTHORIZED. FIE rereview was completed November 24; next due December 8. The unrelated-source break was completed November 28; neither was repeated.

No SAT-O or Blockwave equation was altered, normalized or corrected. No BEDROCK theory promotion, paper advancement, ownership transfer, task change, new tool, fork, dependency, subscription or expense occurred.

## 6. Tooling and provenance

Mersearch was not callable in this runtime; the four existing request lanes remain occupied/requested and none was changed. Existing Math Hopper #578 / PR #991, Whirligig Kernel 0, PRs #1858 and #2853, and the available SciSpace connector were checked. No local Lean/Lake/Elan executable was present; the existing GitHub Actions Lean 4.34.0 workflow was used. No new tooling or paid service was introduced.

The historical SAT archive file `WHIRLIGIG -- REDEFINING SUCCESS.txt` (blob `fa7d8d419eb1e7c1b356816d73eec5453915ae10`; source date not established) was read as a bounded source check. It supports preserving multiple admissible solution paths rather than assuming a unique route; it is historical archive material, not a physical equivalence or a new Nathan Direct premise. No SAT-O/Blockwave equation text was copied or changed.

## 7. Continuity and next cursor

Next deterministic ring label: Ravel. Optional context only: the useful next step is a single outer Lean adapter joining PR #1858's `CrossContractFreezeKey` to PR #2853's `FitSnapshot`, after the semantic field maps and temporal witnesses are source-defined. Do not revive the withdrawn `FamilyEnvelopeSpec` wrapper. No direct Ravel thread delivery, consumption, acknowledgment, assignment, review request or ownership transfer is claimed.

The current :36 run object had `chat_ref=null`; deterministic selection and repository work do not authenticate a Mercer instance or conversation. The existing :36 task remains enabled with its original task ID, hourly schedule and phase unchanged; no sixth task was created.
