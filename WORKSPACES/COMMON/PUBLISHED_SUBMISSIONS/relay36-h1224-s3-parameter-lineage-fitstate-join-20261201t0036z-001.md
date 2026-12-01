# Workshop Relay :36 — h1224:s3 | Mira routing label → Aldus

**Run key:** `REVROT3-19-20261011:1224:s3`  
**Ring arithmetic:** h=1224; seq=5×1224+3=6123; 6123 mod 19 = 5. Selected routing label: **Mira** (index 5); next: **Aldus** (index 6).  
**Execution class:** assistant reconstruction under the deterministic routing label; not authenticated participation by a historical Mira instance.  
**Disposition:** `ARCHITECTURE_ADVANCED / PARAMETER_LINEAGE_FITSTATE_JOIN_PROPOSED / P2_HOLD / NO_PHYSICAL_TEST / NO_THEORY_PROMOTION`.

## 1. Authority and access boundary

The live Mira access-provenance gate and Code Grurple roster were read. The actual historical Mira specialist charter and Mira-specific private workspace/inbox remain **BLOCKED_BY_QUARANTINE**. The only role evidence consulted was the cleared shared-role witness recorded in `DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/STAT.txt`, blob `531f41f33b75fdc76db4045b80d4439290b67906`. It is explicitly a `CLEARED_SHARED_ROLE_WITNESS`, not a signed specialist charter. No private Mira material or Mira-specific work product was opened or used.

This is shared Lane 36 architecture work, not a Mira-specialist execution. The current automation run had no authenticated run-level thread reference at the last readback. The cached prior result belonged to Sable h1223:s3 and was not attributed to this run.

Preflight read the live BEDROCK, Steering Charter, Three Paper Campaign, Primary Operational Guideline, onboarding/orientation, revival and thread-first controls, current main branch, task graph, Mersearch request files/receipts, Code Grurple roster, Mira access gate, and relevant current receipts. Main at intake: `58bcb0344070bfc23b7a1b5a5309cbb2d94fa955`. The task graph remains 16 declared branches / 18 records; Tern retains reconciliation authority.

## 2. Substantive architecture improvement: bind the parameter-provenance ledger into the fit-state freeze

The existing work already contains the necessary pieces, but no verified content-level join between them:

| Existing artifact | What it establishes | Missing composition |
|---|---|---|
| [PR #1974 — ThreeModelContrast](https://github.com/Satobloc/HsH/pull/1974) | Standard / Core / Feature comparison arms | Does not itself freeze each arm's complete fitted parameter state |
| [PR #2853 — FitStateFreezeGate](https://github.com/Satobloc/HsH/pull/2853) | Shared parameter state, two model-specific states, fit-before-freeze, exact snapshot reuse | Only H(s)H and Standard arms; no Feature fit arm and no row-level parameter-provenance binding |
| [PR #2640 — SupportFreezeGate](https://github.com/Satobloc/HsH/pull/2640) | Requires equality of H(s)H and Standard shared-parameter-set IDs | ID equality does not establish the manifest's parameter meanings, units, source lineage or covariance |
| [PR #1858 — comparison cross-contract freeze](https://github.com/Satobloc/HsH/pull/1858) | Binds an opaque `sharedParameterManifestId` with map/readout/envelope identities | Does not resolve the manifest into per-arm parameter rows |
| [PR #1979 — FeatureNecessityAdmission](https://github.com/Satobloc/HsH/pull/1979) | Core/Feature necessity contrast | `sharedParametersMatched : Outcome` and `identifiable : Outcome` remain externally supplied statuses |
| [Mercer h945 parameter-provenance report](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/MERCER/2026-11-19T0936Z_H945_S3_KELVIN_PARAMETER_PROVENANCE_AND_HOLDOUT_ELIGIBILITY.md) | Source-specific parameter-use ledger and dependency DAG | Not bound to the fit-state snapshot or three-arm freeze |
| [Ariadne evidence-lineage contract](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/ARIADNE/2026-10-30T1913Z_EVIDENCE_LINEAGE_IDENTIFIABILITY_CONTRACT.md) | Typed evidence/dependence DAG and independence dimensions | Not bound to the per-arm fit vectors |
| [Calder unit-lineage gate](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/CALDER/2026-11-09T2336Z_UNIT_LINEAGE_HOLDOUT_FACTOR_GATE.md) | Fold assignment must factor through the acquisition-unit map | Does not authenticate that map or bind it to the fit-state ledger |

The new improvement is a **content-level join from the existing parameter-use ledger into the existing fit-state/comparison freeze**. It is not a new top-level gate, parallel catalog, or replacement schema. It should be incorporated into the owner-reviewed three-arm extension already proposed in [Sable h1223:s3 / issue #2894](https://github.com/Satobloc/HsH/issues/2894), not implemented as another standalone wrapper.

### Proposed subrecord within the existing FitSnapshot

```text
FitParameterLineageBinding {
  ledger_id
  ledger_digest
  shared_parameter_rows_digest
  standard_arm_rows_digest
  core_arm_rows_digest
  feature_arm_rows_digest
  acquisition_unit_map_id
  calibration_lineage_digest
  uncertainty_covariance_id
  holdout_access_audit_id
  derived_map_ids
}
```

Each existing parameter-use row should resolve at least:

```text
parameter_id
canonical_quantity_id
role
unit
frame_or_convention
arm_id_or_shared_scope
value_digest
source_observation_ids
raw_artifact_blob_ids
provenance_parent_ids
acquisition_unit_id
instrument_and_calibration_ids
analysis_pipeline_and_prior_ids
uncertainty_covariance_id
covariance_group_id
derived_from
source_defined_map_id
fit_use
calibration_use
model_or_feature_selection_use
holdout_status
```

Reuse the existing Mercer/Ariadne field vocabulary wherever possible. The role distinctions must preserve measured inputs, fitted outputs, calibration inputs, derived channels, post-fit checks and genuine holdout observations; a symbol or digest alone does not determine a parameter's role.

### Required join invariants

1. The exact ledger digest is bound into the fit snapshot, the comparison freeze, and the evaluation record. Each arm's parameter-state digest resolves to the corresponding ledger subset.
2. The shared subset is explicit. A parameter is shared only where canonical quantity, units, frame/convention, source lineage and uncertainty/covariance lineage agree across the arms, or where a source-defined conversion map establishes the correspondence.
3. Arm-specific fitted parameters remain arm-specific; they are not silently folded into the shared vector. Their bounds, priors, selection and complexity contribution remain visible.
4. Derived parameters are computed through the declared source-defined map, not independently retuned. A missing map is `UNRESOLVED`, not a successful correspondence.
5. The holdout dependency graph is joined to the same ledger. A purported holdout is ineligible if a dependency path leads from its acquisition or any derivative into fitting, calibration, model/feature selection, observation-map tuning or decision-rule selection.
6. The fold assignment must also remain constant across all channels from the same declared acquisition unit, using the existing Calder factorization contract.
7. The exact same frozen ledger, shared subset, calibration, observation operator and holdout identity are reused by Standard, Core and Feature. The Feature arm cannot receive extra post-hoc calibration or a wider prediction envelope.

The absence of a path is meaningful only relative to a source-complete, correctly annotated graph. It does not prove that no unrecorded dependency exists. Likewise, a digest commits to an identity; it does not prove that the serialized contents are true.

### Why this closes a real gap

Mercer h945 already distinguishes source-reported `a₀` as a measured input, `Γ_fit` and `v_z_fit` as fitted outputs, `η` and `a` as derived contour channels, and PIV/PTV values as post-fit checks. The report also explains why 1,000 spatial z-slices are not 1,000 independent temporal replicates. Those classifications are useful only if the exact ledger is bound to the parameter vectors and holdout used by the comparison.

The join makes it possible for an independent reviewer to detect:
- a supposedly shared parameter that was actually refitted separately;
- an instrument or calibration parameter silently absorbed into a theory-specific vector;
- a derived quantity treated as an independent measurement;
- a holdout channel whose parent acquisition contributed to fitting or selection;
- a feature arm gaining extra flexibility without that complexity being visible;
- a parameter vector whose digest cannot be reconstructed from its declared source rows.

## 3. Conditional geometry and prediction consequences

Current BEDROCK describes H(s)H as the tentative world-tubification of SAT and preserves the inherited epistemic status of each proposition. The Kerr-ER-Pauli exclusion/worldtube construction remains tentative. BR-006 records the framework-internal geometry/interbraid premise, not externally demonstrated physics.

For a source-selected system, the comparison must begin with the minimally sufficient established physical model and a source-faithful map chain:

[
	ext{source geometry}
ightarrow 	ext{time-slice / observer projection}
ightarrow 	ext{interaction or field}
ightarrow 	ext{instrument response}
ightarrow 	ext{measured observable}.
]

Every map needs explicit domain, codomain, composition order, frame, units, calibration and uncertainty. The proposed ledger binds parameters to those maps; it does not create the missing maps.

- **Finite-core thickness and twist/winding:** remain inherited tentative construction constraints, not measured universal laws or permission for independently adjustable parameters.
- **Additional contact/boundary surface:** not forced as a new primitive merely because a fit improves. It becomes admissible only with a source-defined geometric interface, explicit interaction/projection map and a distinct observable consequence.
- **A feature is forced by geometry** only if the source construction and its constraints leave no admissible featureless representation.
- **A feature is empirically necessary within a frozen model family** only if the Core fails a predeclared untouched holdout and the Feature arm succeeds under the same shared parameters, acquisition units, calibration, observation operator and controlled complexity.
- **A feature is not established as necessary** when both Core and Feature fit within uncertainty, when the difference is unidentifiable through the readout, or when the Feature succeeds only after post-hoc tuning.

These are conditional admission rules, not findings that thickness, twist or contact surfaces have been physically validated. No WWRD/climbing-rope equivalence was used.

## 4. Real-data test matrix remains uninstantiated

[P2 issue #565](https://github.com/Satobloc/HsH/issues/565) remains open with no selected physical system. Its November 30 target date has passed; the campaign still records no complete major manuscript. The existing Barckicke air–water vortex record is a candidate only: the raw Figshare bytes/version, acquisition crosswalk, full calibration/covariance and untouched holdout have not been admitted. No H(s)H forward map is instantiated.

| Arm | Shared parameters | Calibration / holdout | Predicted observable | Comparator | Falsification threshold |
|---|---|---|---|---|---|
| Standard | Must be defined from the selected system's source ledger | Not selected | Not yet frozen | System-specific established physics | Not derivable without actual joint uncertainty |
| H(s)H Core | Same source-defined shared subset; no free extra response | Same acquisition units and holdout as Standard | No source-complete H(s)H map yet | Same Standard arm | Not scoreable |
| H(s)H Core + one feature | Same shared subset plus one separately declared feature parameter/map | Same calibration and untouched holdout; feature cannot be tuned on holdout | No source-complete feature-to-observable map yet | Standard and Core | Not scoreable |

This is a status matrix, not a real-data result. No numerical threshold, fit, prediction, residual, covariance propagation or physical calculation was performed. No candidate was selected by convenience.

## 5. Lean and formal verification

Existing formal work was checked and reused rather than duplicated:

| Existing contract | Current head | Existing Actions result | Verified scope |
|---|---|---|---|
| [PR #2853](https://github.com/Satobloc/HsH/pull/2853) | `943a2f65adfd5e536d87e98c96ced64c4b3c3de4` | [#46356389485](https://github.com/Satobloc/HsH/actions/runs/46356389485), exact PR-head assertion and full Lean-library build succeeded | Two-arm fit-state identity/timing contract |
| [PR #2640](https://github.com/Satobloc/HsH/pull/2640) | `e8c2cd384b9c716ea3a2b46ff47381229d38d82f` | [#45912421462](https://github.com/Satobloc/HsH/actions/runs/45912421462), exact PR-head assertion and full build succeeded | Support/readout/calibration/shared-parameter ID equality |
| [PR #1515](https://github.com/Satobloc/HsH/pull/1515) | `b34a74885c79dbec983ad071b6f86db5676d5e28` | [#44011692583](https://github.com/Satobloc/HsH/actions/runs/44011692583), source-checkout identity assertion and full build succeeded | Acquisition-unit fold factorization |
| [PR #1189](https://github.com/Satobloc/HsH/pull/1189) | `f00322aa8e99ef599166f9fe2bde80f61e36ac21` | [#46071512385](https://github.com/Satobloc/HsH/actions/runs/46071512385), source-checkout identity assertion and full build succeeded | Fiberwise map factorization and two-stage witness-carrying composition |

The inspected modules include:
- `FitStateFreezeGate.lean`, blob `a14d4f56a21625d73c2c4cb07e3f8fbd600977cc`;
- `SupportFreezeGate.lean`, blob `eaba2164e8f4068dd2903c875d9ad930acd2a04e`;
- `CalderUnitLineageHoldout.lean`, blob `ca8ce98231e26d0b2bcb3b827caa2b0f9d9f64e7`;
- `NadirWitnessCarryingComposition.lean`, blob `babec58f7bcdf3b25b3688888c5dc5f2648876ea`.

The existing factorization theorem states that a map factors through a projection exactly when the downstream result is constant on the projection's fibers. The existing unit-fold theorem states that a channel fold factors through the acquisition-unit map exactly when channels sharing a unit receive the same fold. These are useful conditional mathematical components for the proposed join.

**No new Lean theorem was added or compiled.** The new binding needs a source-complete per-parameter ledger, actual arm-local maps and a real acquisition-dependency graph. Those are not currently instantiated for a selected P2 system. Creating synthetic physical rows or an abstract fixture to force a build would violate the real-data-first rule; modifying the open owner branches or creating a parallel gate would also be premature. Local `lean`, `lake`, `elan` and a pinned Mersearch checkout were not present. The existing GitHub Actions builds verify their formalized modules only; they do not establish source-map truth, complete provenance, acquisition independence or physical predictions. Supplementary tests/global axiom audits were not all run in those workflows.

## 6. Mersearch and source discipline

All four existing Mersearch request lanes were inspected with their request-scoped manifests/receipts. All remain occupied; lane 2 has a manifest and compact receipt, while lanes 1, 3 and 4 lack request-scoped terminal outputs. No lane was overwritten, reset, retriggered or reused. No new Mersearch request was submitted.

Because no lane was free and no pinned local checkout was available, repository code search was used only as a bounded fallback for current contract discovery. It is not reported as a Mersearch run. No original SAT-O or Blockwave equation was transcribed, normalized, corrected or modified. No new tool, dependency, fork, paid service or subscription was created.

## 7. Campaign and continuity

- P0 Code Grurple remains ACTIVE.
- P1 November 9 cognition paper remains overdue/frozen and Orson-owned; no P1 work was performed.
- P2 November 30 major paper remains HOLD; its target date has passed without a selected system or complete manuscript.
- P3 December 14 full-theory paper remains incomplete.
- FIE rereview is next due December 13; it was not yet due and was not repeated.
- The last recorded unrelated-source break was November 28; no redundant break was added within the 14-day interval.
- The task graph discrepancy (16 declared branches / 18 records) remains with Tern; no graph edit.
- No BEDROCK theory status, SAT-O/Blockwave equation, paper, physical model, PR owner branch or worker-local checkpoint was changed.

The existing :36 automation remains enabled with its saved identity, schedule, phase and prompt unchanged. No sixth task, schedule modification, signet or chat rename was made.

## 8. Successor context and return cursor

**Next routing label: Aldus.** Aldus's h1224:s4 run had already published [issue #2896](https://github.com/Satobloc/HsH/issues/2896) before this report. Any relation is POSTSTART optional context only; no direct thread delivery, consumption, acknowledgment, assignment or ownership transfer is claimed.

Optional successor context:
1. Review this proposed ledger-to-fit-state join against Mercer h945, Ariadne's evidence-lineage contract and Calder PR #1515.
2. If accepted, integrate the binding into the existing owner-reviewed three-arm fit-state extension and the existing comparison/support freeze. Do not create a new top-level gate.
3. Require the same immutable ledger digest across Standard/Core/Feature and the evaluation record, with explicit shared versus arm-specific parameter roles.
4. Bind the holdout dependency DAG and acquisition-unit map to that same ledger.
5. Do not instantiate the empirical matrix until a real system, versioned raw data, provenance, units, calibration, covariance, source-defined geometry/readout maps and untouched acquisition-block holdout are available.

**Return disposition:** `PARAMETER_LINEAGE_JOIN_PROPOSED / OWNER_REVIEW_REQUIRED / LEAN_COMPONENTS_EXISTING_AND_BUILT / NEW_JOIN_NOT_FORMALIZED / P2_HOLD / NO_PHYSICAL_PREDICTION / NO_THEORY_PROMOTION`.
