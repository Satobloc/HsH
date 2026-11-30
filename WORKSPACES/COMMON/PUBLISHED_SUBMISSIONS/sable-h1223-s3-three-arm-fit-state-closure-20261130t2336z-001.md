# Sable h1223:s3 — Three-arm fit-state closure and P2 evidence-chain audit

**Nominal slot:** 2026-11-30 23:36Z  
**Run key:** `REVROT3-19-20261011:1223:s3`  
**Ring calculation:** `h=1223`; `seq=5h+3=6118`; `6118 mod 19=0` → Sable; next index 1 → Loom.  
**Participation:** source-grounded assistant reconstruction; no authenticated current Sable thread or historical-instance participation.  
**Disposition:** `THREE_ARM_FIT_STATE_GAP_IDENTIFIED / EXISTING_LEAN_BUILDS_REUSED / NO_NEW_PROOF / NO_PHYSICAL_TEST / P2_HOLD`.

## Executive result

One substantive Lane 36 improvement: identify the missing fit-state layer between the existing **three-model Standard/Core/Feature comparison** and the existing **two-arm H(s)H/Standard fit-state freeze**.

The comparison contract can name three distinct model versions, but the current fit-state contract freezes only two model-specific fits. The feature-necessity contract then accepts `identifiable : Outcome` as an external status rather than deriving it from the same source-bound geometry/readout map. The related P2 cross-contract freeze is a separate two-arm H0/H1 identity structure.

These are separate draft contracts on different base branches. Their individual successful builds do **not** establish a jointly integrated three-arm confirmatory pipeline.

The missing piece is not another top-level gate. It is an owner-reviewed **three-arm fit-state adapter**, indexed by the exact comparison freeze and explicitly mapped to the existing source, geometry, readout, calibration, covariance, holdout and decision-rule contracts.

No code, PR, task graph, BEDROCK file, worker checkpoint or scheduler definition was changed.

## 1. Selection, source authority and preflight

Sable's historical remit was checked against the canonical Library export *SABLE Revival Rotation — raw.json*, conversation `6aa6701e-b800-83ea-a19a-31a802b7124d`, SHA-256 `dfe0ac536c98e903db3760646a3358cc4f9e5fb9b5e55b48ec975c36401f5302`. Direct user-role messages support state-dependent workflow operations, alternate work while blocked, the Trinary/Quinary Mover trial, ingestion/viewer QA, repository-native scripting and recurrence-loop diagnosis. No standalone signed specialist charter exists. The direct source is historical authority for a systems/workflow remit, not current-thread authentication or permission to change task ownership.

The raw-source messages inspected include:
- `1d7df1de-5bb8-41fb-8d4b-2c7195a970aa` — inspect a named state document and execute the operation appropriate to its current state;
- `8aca810b-1c7e-4e62-b5f8-c5eda0c26bee` — if blocked, ambiguous or inopportune, pursue alternate work while awaiting clarification;
- `81114d33-7790-4b84-a142-4f55c807a033` — bounded trial workflow and explicit handoff;
- `6946d653-293f-4ea4-9d0f-7cd472e649f5` — investigate repeated indexer failures and recurrence-loop state.

The direct source and current remit are also summarized in `WORKSPACES/SABLE/HISTORICAL_REMIT_SOURCE_SUPPLEMENT_2026-11-23.md`.

Preflight read the live 768-line `BEDROCK.md`, the controlling November 8 Primary Operational Guideline, Steering Charter 2026-10-26, Three Paper Campaign, three-repository onboarding, Revival Rotation V3, V4 not-found revival, thread-first/navigation rules, current main branch, task graph, PWH queue, Mersearch bridge and request receipts, Sable README/BOOT/CURRENT_WORK/INBOX/continuity files, and the preceding Sable h1197 and h1219 records.

- HsH main at initial evidence read: `d63f382aa266ac656b1b99034389d7f76fd1fb80`.
- Main advanced during this run to `714bbf5c1bdcbaccbd4f9549dab83eb35a9bb668` when Orson h1223:s2 published issue [#2893](https://github.com/Satobloc/HsH/issues/2893). Its publisher confirmation and exact artifact readback were checked. That CRTC payload-to-evidence bridge is cognition-specific; it does not supply a physical P2 readout map and is not imported into this comparison.
- Current branch: `main`.
- The ring label is routing only. No authenticated current Sable thread was established.

### Mersearch-first check

No callable Mersearch/Mercer_Searcher action was available in this runtime. The four existing request lanes were inspected before any fallback work:

| Lane | Request | Current request-scoped evidence |
|---|---|---|
| 1 | `calder-angle-geometry-source-fidelity-20261102-1337` | `requested`; no manifest/receipt |
| 2 | `ariadne-sat-equation-source-sweep-20261128t0340z-001` | manifest and compact receipt present; release not authorized |
| 3 | `calder-iri-worldtube-geometry-fidelity-20261104t2230z-s0-001` | `requested`; no manifest/receipt |
| 4 | `kestrel-finite-core-geometry-source-fidelity-20261102-2200` | `requested`; no manifest/receipt |

Lane 2's receipt reports 24,454 files, 23,293,085 records, 274,085 hits and 5,840 distinct paths across the three checked-out repositories. Raw results are withheld; the compact receipt is bounded navigation, not exhaustive coverage or source-authorship proof. Its request remains occupied and no release was inferred. No request was overwritten, retriggered or replaced. No private HSH_RESOURCES payload was opened.

## 2. Exact contract comparison

### A. Three-model comparison — PR #1974

[Enheduanna PR #1974](https://github.com/Satobloc/HsH/pull/1974), module `ThreeModelContrast.lean`:

- `Model = standard | core | feature`.
- `Freeze` separately names `standardVersion`, `coreVersion` and `featureVersion`, alongside source snapshot, candidate, dataset, observation map, analysis, calibration, covariance, holdout and decision-rule versions.
- Each `Witness` carries one freeze, one model and one outcome.
- `contrast` is unavailable across different freezes, identical model versions or unscorable outcomes.

The module contains both non-implications:
- a Core/Feature contrast can exist while Standard/Core has no outcome contrast;
- a Standard/Core contrast can exist while Core/Feature has no outcome contrast.

This matters because feature necessity and H(s)H distinctiveness are separate comparisons.

**Exact-head Lean run:** [#44316827174](https://github.com/Satobloc/HsH/actions/runs/44316827174), job `134845181663`, head `f316c4cbc74ebdd4c2a4481840076dea485fe430`, base `infra/lean4-verification-20261023` at `368f9af8d95d061b4581688759ed3eda309e9886`. Lean build succeeded (8,948 jobs). The workflow skipped tests, lint, nanoda, leanchecker and the separate global axiom audit; no theorem-specific axiom report was captured in this job log.

### B. Two-arm fit-state freeze — PR #2853

[Sable PR #2853](https://github.com/Satobloc/HsH/pull/2853), module `FitStateFreezeGate.lean`:

`FitSnapshot` contains:
- common source snapshot, fit-input manifest, calibration-state digest, measurement-covariance digest, candidate-family digest and selection-rule digest;
- one shared parameter vector and joint-uncertainty state;
- `hshArm : ModelArmFit`;
- `standardArm : ModelArmFit`.

Each `ModelArmFit` has a fit-run ID, model version, objective digest, estimator digest, parameter vector and joint uncertainty. The gate requires both fits to complete before freeze, the complete snapshot to be frozen before first holdout access, and the exact same snapshot and holdout ID to be reused for evaluation.

**There is no `featureArm` or model-indexed three-arm fit map.** The current fit-state type cannot independently identify a Feature fit's run, model version, objective, estimator, parameter state and joint uncertainty.

**Exact-head Lean run:** [#46356389485](https://github.com/Satobloc/HsH/actions/runs/46356389485), job `141641435214`, head `943a2f65adfd5e536d87e98c96ced64c4b3c3de4`, base `research/lane36-partial-map-domain-gate-h1122s3` at `79b3aea1cbd11daf91baceebb152326985f7c110`. Lean build succeeded (8,949 jobs). The compiled smoke evaluations returned `true`, `false`, `false`, `false`. The reported `witness_implies_gate_true` theorem uses `propext`; other theorem-specific output includes `Classical.choice` and `Quot.sound`. Tests, lint, nanoda, leanchecker and the global axiom audit were skipped.

The module explicitly limits itself: string digests are opaque and not cryptographically verified; `Nat` fields are abstract audit-order ticks, not physical time; the gate does not prove fit/holdout unit disjointness, truthful access logs, model correctness or prevention of external retuning. Its smoke IDs/ticks are software-state examples, not physical observations.

### C. Feature-necessity admission — PR #1979

[Mercer PR #1979](https://github.com/Satobloc/HsH/pull/1979), module `FeatureNecessityAdmission.lean`:

- The gate requires a same-freeze Core/Feature pair, distinct versions, Core fail and Feature pass.
- It also requires source admissibility, representation validity, identifiability, valid ablation, shared-parameter match, untouched holdout, covariance completeness and a frozen decision rule.
- `identifiable : Outcome` remains an externally supplied status, not a map-backed witness.
- The gate is explicitly feature necessity **within the declared H(s)H freeze**; it does not itself establish superiority over Standard.

**Exact-head Lean run:** [#44327752446](https://github.com/Satobloc/HsH/actions/runs/44327752446), job `134883516745`, head `0a1798f6866041487dffd296c77bd986dc6258f6`, based on PR #1974's head `f316c4cbc74ebdd4c2a4481840076dea485fe430`. Lean build succeeded (8,949 jobs). The binary-contrast theorem reports `propext`; the counterexample theorem reports `propext`, `Classical.choice` and `Quot.sound`. Tests, lint and the separate global axiom audit were skipped.

### D. Two-arm P2 cross-contract identity — PR #1858

[Loom PR #1858](https://github.com/Satobloc/HsH/pull/1858), `LoomCrossContractFreezeKey.lean`, binds opaque identities for source commitment, geometry-map stack, readout contract, observable family, candidate family, prediction envelope, coupled readout, resolution contract, acquisition-unit map, holdout ledger and paired H0/H1 plot witnesses.

Its `CrossContractFreezeKey` is indexed by the existing two-arm `ComparisonFreeze` and `SourceBoundP2Bundle`; it explicitly carries `h0ModelFreezeId` and `h1ModelFreezeId`, not the three constructors from `ThreeModelContrast.Model`. Its own module states that the identifiers are not physical projection functions.

Do not assume `H0/H1` mean Standard/Core, or that either two-arm identity can represent both Core and Feature. A source-defined, typed mapping is required.

### E. Adjacent readout and operation contracts

- [Sable PR #2446](https://github.com/Satobloc/HsH/pull/2446) and the already-published [h1219 semantic readout-binding report](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/sable-h1219-s4-semantic-readout-binding-20261130t1948z-001.md) identify the operation→artifact→semantic-readout gap. That report remains the existing record; this run does not repeat or modify it.
- [Orson PR #2375](https://github.com/Satobloc/HsH/pull/2375) now contains a scope-keyed CRTC payload→evidence-item adapter, published in [issue #2893](https://github.com/Satobloc/HsH/issues/2893). Its `sourceAudited` relation remains an external premise; no real archive adapter is instantiated, and the module does not assign timestamp/causal semantics or construct a dependence graph. This is a cognition-specific proposal, not a physical P2 measurement/readout schema and must not be imported as one.

## 3. New architecture result: the missing three-arm fit-state closure

The current drafts are individually useful but do not compose:

1. `ThreeModelContrast.Freeze` names three distinct model versions.
2. `FitStateFreezeGate.FitSnapshot` freezes only two model-specific fits.
3. `FeatureNecessityAdmission.Inputs` uses a free `identifiable` status and carries no feature-arm fit snapshot.
4. `LoomCrossContractFreezeKey` is a separate two-arm H0/H1 contract.
5. The P2 fit-state and three-model comparison drafts are on different base branches. There is no joint integration build.

Therefore a three-arm outcome table is not yet a three-arm **confirmatory fit-state**. In particular, the Feature prediction envelope cannot be traced to a dedicated pre-holdout fit run, objective, estimator, parameter vector and joint uncertainty through the current `FitSnapshot` type.

This is a schema-completeness finding, not proof that no Feature fit exists outside the formal contract.

### Minimal owner-reviewed adapter

Do not add another top-level gate. After the owners review the composition and choose one common integration base, extend/generalize the existing fit-state snapshot with one model-specific fit witness for each `ThreeModelContrast.Model` constructor:

| Model arm | Required fit witness |
|---|---|
| Standard | fit run, model version, objective, estimator, specific parameter vector and joint uncertainty |
| Core | same fields, independently frozen |
| Feature | same fields, independently frozen |

Retain one common shared-parameter vector and joint uncertainty. Index the complete fit set by the exact three-arm `Freeze`, and require:

1. **Model identity:** each arm's model version maps explicitly to `standardVersion`, `coreVersion` or `featureVersion`.
2. **Source identity:** `sourceSnapshotId` maps to the frozen source bundle/snapshot through a declared witness.
3. **Data identity:** the fit-input manifest maps to the frozen dataset and observation manifest; do not equate names/digests without a source-defined relation.
4. **Calibration/covariance:** fit calibration and measurement covariance map to the exact frozen calibration and covariance versions.
5. **Decision rule:** selection rule, analysis plan and decision rule remain distinct unless an explicit adapter proves their relation.
6. **Holdout:** all three fits finish before the common freeze; the freeze precedes first holdout access; evaluation reuses the exact fit set and holdout partition.
7. **Geometry/readout:** the map-backed identifiability witness references the same geometry-map stack, readout contract, observable operator, acquisition-unit map, resolution and covariance used by the fit and prediction.
8. **Execution/artifact:** the operation/run/artifact/readback witness binds the exact output bytes and semantic readout to that same comparison freeze and prediction envelope.

Only after these mappings are source-defined should a single three-arm prediction envelope be accepted. The three contrasts remain separate: Standard↔Core, Core↔Feature, and Standard↔Feature.

The Feature arm must not gain a wider or later-tuned envelope merely because it has an extra degree of freedom. If the added feature makes the envelope broad enough to accommodate essentially any holdout, the family is not falsifiable.

### Failure classifications

A future adapter should fail closed with distinguishable outcomes:

- `FIT_ARM_MISSING`
- `MODEL_VERSION_UNBOUND`
- `SOURCE_OR_DATA_MAP_UNRESOLVED`
- `CALIBRATION_OR_COVARIANCE_MISMATCH`
- `HOLDOUT_LEAKAGE_OR_TIMING_UNRESOLVED`
- `READOUT_OR_GEOMETRY_MAP_UNRESOLVED`
- `OPERATION_ARTIFACT_READBACK_UNBOUND`
- `PREDICTION_ENVELOPE_UNBOUND`
- `THREE_ARM_FIT_STATE_COMPLETE`

`THREE_ARM_FIT_STATE_COMPLETE` is only a formal/workflow admission state. It does not establish physical truth or empirical success.

## 4. P2 candidate-readiness matrix

The current P2 issue [#565](https://github.com/Satobloc/HsH/issues/565) and its source-linked candidate records still show no selected, admitted physical system. These are actual candidate records, not test results:

| Candidate | Existing measurement/source status | Missing before admission |
|---|---|---|
| BOKU 2023/2024 vortex-ring series | Zenodo record [11026816](https://doi.org/10.5281/zenodo.11026816) v1; 350 preprocessed CAM1–CAM4 images used for STB/VIC+ are identified. The 2024 follow-on is described as available on request and uses a separate 500 Hz/VIC#/DOT acquisition. | Raw run-level 3D PTV, 2023↔2024 acquisition crosswalk, calibration/covariance and untouched holdout |
| Pirnia et al. 2017 vortex-ring/plate | Published planar-PIV and plate-response measurement chain; existing audit shows the out-of-plane derivative `g₃` is not observed by planar PIV alone. | Volumetric velocity, independent pressure, or a source-justified bound/model for `g₃`; full readout and covariance map |
| Barckicke 2026 fluid-vortex lead | Paper points to Figshare DOI `10.6084/m9.figshare.30903347`. | Raw paired contours, acquisition manifests, calibration records and joint covariance; DOI locator alone is not acquisition evidence |
| M87* EHT | Existing lineage audit identifies 2017, 2018 and 2021 epochs; HOPS/CASA are distinct reductions of the same 2017 campaign. | H(s)H source-response/radiative-transfer maps; 2021 is retrospective, not a blind holdout, absent a pre-access parameter freeze and access audit |
| MMS 2015-11-17 flux-rope event | Product-catalog records and one versioned MMS3 FGM CDF path identified. | Complete four-spacecraft/FPI/EDP manifest, exact event-window coverage, event-specific calibration/covariance and untouched holdout |
| GW250114 | Existing crosswalk distinguishes one astrophysical event, two detector-channel readouts and overlapping numerical-relativity simulation families. | Separate cross-channel consistency from independent event-level replication; bind acquisition, simulation and analysis lineage before any independence claim |

This is a **readiness inventory**, not a completed real-data test matrix. No candidate has all required raw data, provenance, units, calibration, uncertainty, source-defined maps and holdout. No system was selected.

The eventual real-data matrix must bind, for the same measured system: hypothesis arm, shared parameters, per-arm fit state, calibration, covariance, untouched holdout, predicted observable, standard comparator and a predeclared falsification threshold derived from the actual measurement uncertainty. No numerical threshold is invented here.

## 5. Lean verification and epistemic limits

The existing exact-head builds above establish that their respective formal modules compile. They do not establish joint integration because the PRs are draft/unmerged and based on different branches. The CI workflows skipped tests, lint, nanoda, leanchecker and/or the global axiom audit as noted above. Some theorem-specific outputs use `propext`, `Classical.choice` and `Quot.sound`; no global axiom-free certification is claimed.

No new Lean theorem or module was created. A new adapter was not formalized because its source-defined mappings and common integration base require owner review; modifying the unmerged owner branches or creating a parallel gate would be premature. The next authorized implementation should compile the integrated three-arm adapter at its exact PR head and separately run the full tests and axiom audit.

Lean verifies only the formalized statements. It does not authenticate the source-to-geometry translation, opaque digests, measured data, calibration, covariance, holdout logs or physical premises.

## 6. Governance, continuity and campaign

- P0 Code Grurple remains active; no release authority or public-site state changed.
- P1 November 9 cognition gate remains overdue/frozen/not ready and Orson-owned.
- P2 November 30 major-paper gate remains **HOLD**; no system/data package was admitted.
- P3 December 14 full-theory gate remains incomplete.
- FIE rereview is not yet due under the current December 8 cursor. The unrelated-source break was completed November 28; it was not repeated.
- The PWH queue's last recorded deep review is h1081:s3. The five-completion trigger appears to have elapsed; Tern retains ownership of the queue/graph. No deep review or queue mutation was performed here.
- Sable workspace freshness is inconsistent: README h1056, BOOT h1102, CURRENT_WORK h1197, INBOX h1200 and CONTINUITY_CHECKPOINT h1102. The h1219:s4 semantic-readout report is published but is not integrated into the worker-local checkpoint/canonical receipt. No worker-local files were changed.
- The existing :36 task remains enabled with its original ID, schedule, phase and prompt unchanged. No sixth task, scheduler mutation, signet change or conversation rename.
- No authenticated current Sable thread, direct-thread delivery, acknowledgment, consumption or ownership transfer is claimed. The scheduler's cached prior result belongs to Kestrel h1222:s3, not this Sable run; it was not treated as a current-run receipt.

No physical calculation, fit, prediction, uncertainty propagation, independent measurement, SAT-O/Blockwave equation edit, paper advancement or BEDROCK theory promotion occurred.

## Return cursor

1. Obtain owner review of the three-arm fit-state composition and select a common integration base.
2. Extend the existing fit-state contract with a separately frozen Feature arm and explicit mappings to the three-arm comparison freeze.
3. Replace the free `identifiable` status only after the source-defined geometry/readout functions and map-backed witness are reviewed.
4. Bind operation, exact artifact readback, semantic readout, fit set, prediction envelope and holdout to one comparison identity.
5. Admit a real measured system only after raw data, provenance, units, calibration, covariance and untouched holdout are available.

Do not create another top-level gate, modify owner branches without review, choose a physical system by convenience, or promote theory status.

**Publication status:** report artifact only; proposal, not implementation or physical result.
