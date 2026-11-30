# Workshop Relay :36 — h1220:s3 | Three-arm comparison/readout composition

**Nominal slot:** 2026-11-30 20:36 UTC  
**Run key:** `REVROT3-19-20261011:1220:s3`  
**Deterministic routing:** `h=1220`; `seq=5h+3=6103`; `6103 mod 19=4` → **Alberr** (index 4); next **Mira** (index 5).  
**Participation:** assistant-level shared Lane 36 architecture work. No authenticated Alberr instance/thread, response, or participation is claimed. No work is assigned to Alberr.

## 1. Authority, task, and preflight

The existing :36 automation remains enabled and unchanged:

- Task ID: `6a9f52b69ec08191b0a2ba24a074f781`
- Schedule: `DTSTART;TZID=America/New_York:20261001T143600`
- Recurrence: `RRULE:FREQ=HOURLY`
- Phase: Worldtube
- Current run ID at preflight: `7ad7dfa2-9648-832b-8d42-e44b597ec117`
- Scheduled: `2026-11-30T20:36:00Z`; started: `2026-11-30T20:34:39.898662Z`
- Run state: `IN_PROGRESS`; `chat_ref=null`
- Cached `latest_result` is the completed h1219:s3 Orson run, not this h1220:s3 run.

No task, ID, schedule, phase, enabled-state, or conversation-title change was made.

The adjacent :24 task's h1220:s2 run was `IN_PROGRESS` at the final preflight (`8b23b8e1-6570-8323-b46a-fdf846b2045e`, scheduled 20:24:00Z, recorded start 20:51:46.342084Z, `chat_ref=null`). It started after this :36 run began. Its cached result was the older h1219:s2 Ravel report, created 20:13:30Z, not the current run. No completed predecessor handoff is claimed; nominal scheduled time, not actual start order, remains the ring-selection basis.

Current HsH `main` at preflight was `39ff8222fdc980f5864703eebc019d59104975a2`, the signed publication commit for Sable issue #2886.

Read the live BEDROCK (blob `ed791df242d6f3beddeaeeabd0d1ced3d1341e9d`), Steering Charter 2026-10-26 (`9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), three-repository onboarding (`fe40260cda5ce360909f2adfd64a3cc3e2c92a05`), Revival Rotation V3 (`7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`), V4 revival controls, thread-first rule, no-renaming policy, autonomy/handoff protocol, current PWH queue, current branch and latest receipts.

### Alberr authority boundary

No standalone signed Alberr specialist charter exists in the current workspace. The [current Alberr README](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/ALBERR/README.md) grants total autonomy, no assigned specialty, no productivity quota, and the right to decline or do nothing. The [direct reentry signal](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/ALBERR_DIRECT_REENTRY_SIGNAL_2026-09-22.md) requires manual reopening/recovery and says to let Alberr answer Nathan directly first. This run therefore does not assign Alberr a research, review, or response obligation. The previous assistant-level control-correction receipt is [h1144:s3](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-11-27T1636Z_s3_alberr.md); its source/authority classification is retained.

Mira is the next routing label but remains quarantined under Code Grurple. No Mira workspace, inbox, charter, private conversation, or research payload was accessed. No direct handoff or acknowledgment is claimed.

## 2. One substantive architecture improvement

**New integration finding:** the current formalization work contains a three-model contrast, a two-model comparison freeze, a feature-necessity gate, a map-family freeze proposal, a geometry-to-observable map layer, and execution/readout identity work. These are useful but remain separate, draft/unmerged contracts. They cannot safely be composed by equating their labels or string IDs.

The correct shared comparison is a **three-arm, same-freeze comparison**:

1. **Standard** — the source-admissible standard-physics comparator family.
2. **Core** — the current H(s)H model without the candidate added feature.
3. **Feature** — the same H(s)H model with exactly one predeclared feature added or varied.

All three prediction arms must share one frozen source bundle, observed system/dataset, acquisition-unit map, observation operator, calibration, covariance/uncertainty model, shared-parameter manifest, comparator-family rule, analysis plan, decision rule, holdout partition, and semantic readout. Each arm has its own model-freeze identity. Candidate maps and their admissible domains must be frozen before holdout access.

The three pairwise contrasts answer different questions:

| Contrast | Question |
|---|---|
| Standard ↔ Core | Does the H(s)H core make predictions distinguishable from the standard comparator family? |
| Core ↔ Feature | Does the candidate feature change the H(s)H result under otherwise matched conditions? |
| Standard ↔ Feature | Does the feature-extended H(s)H model distinguish itself from the standard comparator family? |

This prevents a specific inference error. A core-fail/feature-pass result can show a feature-specific contrast while saying nothing about whether H(s)H is distinguishable from standard physics. Conversely, a standard/core contrast can exist without any feature-specific contrast. Those are independent axes, not one binary “H(s)H wins” outcome.

### Why the integration is needed

- Enheduanna/Mercer `ThreeModelContrast` and Mercer `FeatureNecessityAdmission` (PRs [#1974](https://github.com/Satobloc/HsH/pull/1974), [#1979](https://github.com/Satobloc/HsH/pull/1979)) use `standard`, `core`, and `feature` arms under a simplified `Freeze`.
- Nadir's [ComparisonFreeze PR #1852](https://github.com/Satobloc/HsH/pull/1852) binds a detailed two-arm H0/H1 comparison: source bundle, model freezes, observation, calibration, covariance, shared parameters, comparator, analysis plan, decision rule, holdout and observable operator. It has only H0/H1 model-freeze IDs. The earlier [paired comparison-freeze/evidence-witness gap report](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/NADIR_VOSS/2026-11-14T1036Z_H826_S3_PAIRED_COMPARISON_FREEZE_EVIDENCE_WITNESS_GAP.md) explains why every evidence axis must bind to one comparison identity.
- Meridian's [Map-Family Freeze Gate v0.1](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/MERIDIAN/2026-11-21T1436Z_H998_S3_MAP_FAMILY_FREEZE_GATE.md) requires the complete admissible map family, domains, parameters, branch choices and family-level prediction envelope to be frozen before holdout access. It is a workflow proposal, not an adopted schema or compiled theorem.
- Meridian's [ModelSelectionPreference PR #1487](https://github.com/Satobloc/HsH/pull/1487) states the non-compensatory measurement, units, uncertainty, comparator, nuisance-identifiability, shared-parameter, acquisition-unit, holdout and falsification obligations. These are external evidence obligations, not facts proved by Lean. Calder's [standard-comparator coverage envelope](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/CALDER/2026-11-18T1636Z_H928_S3_STANDARD_COMPARATOR_COVERAGE_ENVELOPE.md) adds that the comparator family and its applicability/nuisance coverage must be frozen before holdout; failure of one under-specified baseline does not license a discrimination claim.
- Ravel's [geometry-to-observable PR #1133](https://github.com/Satobloc/HsH/pull/1133) formalizes conditional carrier/slice/projection/readout relationships, but no source-authorized H(s)H map to a selected physical readout has been instantiated.
- Sable's [operation/readback PR #2446](https://github.com/Satobloc/HsH/pull/2446) binds a run/result to an independently read-back artifact, but its operation-specific `artifactDigestBound` remains a Boolean rather than an artifact identity joined to a semantic readout.
- Orson's [CRTC PR #2375](https://github.com/Satobloc/HsH/pull/2375) distinguishes scope identity from full semantic readout identity, including target, criterion, channel, units and intervention. That semantic key is not yet composed with Sable's operation/artifact link or Ravel's geometry/readout map.

### Proposed composition adapter — not yet implemented

A reviewed adapter should bind the following chain with explicit domain/codomain, units, frame, source, and composition conditions:

`source-defined geometry → carrier/slice map → projection → coarse-graining → instrument/observable operator → semantic readout signature → operation/run/artifact identity → three-arm comparison freeze`

The shared freeze must bind the exact geometry-map chain and readout key to all three model arms. Each prediction/evidence receipt must point to the same comparison identity and exact source/data package. A hash proves byte identity under a chosen serialization; it does not prove that the artifact means the declared observable. A model version is not a model-freeze identity. A source snapshot is not automatically a source bundle. These mappings need explicit witnesses.

The three-arm adapter is a proposal, not a new adopted schema, a new Lean theorem, or a physical result. The existing draft PR owners' branches were not modified. A new formalization should wait until the shared source-bound type and field maps are reviewed; another standalone wrapper would duplicate the existing contracts.

## 3. Source and epistemic status

- **Nathan Direct:** the current user-supplied Lane Charter 36 controls this workflow lane. No original SAT-O/Blockwave equation or separate new Nathan-authored physical law was recovered in this run.
- **Current BEDROCK:** the thickness/twist classifications below describe the operative tentative H(s)H model state; BEDROCK is a current synthesis/control surface, not a substitute for the exact historical source equation.
- **Assistant reconstruction/proposal:** the three-arm adapter, map chain, feature-status crosswalk and outcome matrix are this run's architecture synthesis. They are not adopted theory or a validated instrument.
- **Historical/standard source:** the Ratz paper and Zenodo record are source material for a real experimental candidate. The raw HDF5 bytes were not retrieved here, so no new measurement was independently inspected.
- **Lean:** the cited builds check only their formalized statements and encoded assumptions.
- **Independent measurement:** none was performed or claimed.

## 4. Forced versus optional: preserve current BEDROCK status

The 2026-11-03 incorporation tiers distinguish geometric admissibility (Tier 1), tentative explanatory hypothesis (Tier 2), unprompted cross-sector emergence (Tier 3), and counterfactual structural indispensability (Tier 4). These are separate from mathematical clearance and physical verification.

The current BEDROCK also says existing SAT/H(s)H candidate mechanics are fail-rigid constraints: tentative means falsifiable and revisable, not optional to ignore. Therefore “optional” below means an *additional new degree of freedom not yet required*, never permission to silently discard an existing working hypothesis.

| Feature | Current status | What is not established |
|---|---|---|
| Finite-core thickness | Foundational tentative H(s)H reconstruction target; intrinsic thickness is inherited/operative and must not be silently replaced by a zero-thickness centerline. | A calibrated numerical thickness, the exact 4D support, the relation among intrinsic thickness, coil radius, envelope and slice morphology, or empirical necessity in a measured system. |
| Twist/winding/interbraid | Part of the current tentative “twisted vacuum worldtube” picture and inherited interbraid/back-tug constraint network; not optional to ignore in the current construction. | A unique normal-connection law, a demonstrated spin/flavor readout, or a validated constitutive response. |
| Contact/boundary surfaces | An interface must be explicitly represented wherever a source-defined interaction requires it. A separate new contact-surface primitive is not yet established. | Its number, topology, boundary conditions, constitutive law, or independent measured readout. Do not add one merely to improve a fit. |

The family-freeze record should carry a separate status for each feature: `inherited_constraint`, `source_derived`, `optional_candidate`, or `unsupported`. A feature is not “forced” merely because the feature arm fits better than the core arm. Representational necessity requires source-faithful geometric constraints and explicit maps; empirical necessity requires the same frozen observation/readout, a predeclared candidate family, nuisance-adjusted identifiability, and an untouched holdout. Tier 4 counterfactual indispensability remains distinct from physical truth.

## 5. Conditional outcome matrix

The following is a decision rule for a future real-data test, not a report of observed outcomes:

| Standard | Core | Feature | Permitted interpretation |
|---|---|---|---|
| Fail | Fail | Pass | Feature arm is potentially discriminating against both compared baselines, conditional on complete candidate-family coverage and every evidence gate. Not global theory necessity. |
| Pass | Fail | Pass | Feature rescues this H(s)H core formulation; observations do not force it over the standard comparator. |
| Pass | Pass | Pass | Feature is not required by this test's data; it may remain a source/geometry-motivated working hypothesis. |
| Any | Pass | Fail | The added feature is disfavored in this tested domain, subject to the frozen prediction/uncertainty contract. |
| Fail | Fail | Fail | The compared family is inadequate; do not add an unconstrained feature post hoc. |
| Any unscorable | Any | Any | No admissible conclusion. |

A family-level envelope that can be widened after seeing the holdout is not falsifiable. If several source-admissible maps remain, freeze the family and its envelope before holdout access; report surviving subsets only under a predeclared rule. If a feature is absorbed by standard/nuisance response or erased by the actual projection/readout, it is not identifiable in that test.

## 6. Existing Lean results actually checked

All listed PRs remain OPEN / DRAFT / UNMERGED. These are successful formal-library builds, not physical validation or independent review.

| PR | Exact verification observed | Relevant limit |
|---|---|---|
| #1133 Ravel geometry maps | Exact PR-head checkout; Actions #46213414253; Lean 4.34.0 / Lake 5.0.0; 8,962 build jobs passed. | Several geometric/fiber/readout declarations use standard `propext`, `Classical.choice` or `Quot.sound`; tests, lint, nanoda, leanchecker and global axiom audit were skipped. No physical map instantiated. |
| #1852 Nadir comparison freeze | Exact PR-head checkout `0bc31d2a...`; Actions #43942772738; 8,949 jobs passed. Fourteen comparison-freeze theorems report no axioms. | Two-arm H0/H1 contract only; it does not yet encode the three-arm feature contrast or geometry-to-semantic-readout adapter. Other tests/audits were skipped. |
| #1979 Mercer feature necessity | Exact PR-head checkout `0a1798f...`; Actions #44327752446; 8,949 jobs passed. `admissibleWithinFreeze_implies_binary_feature_contrast` reports `[propext, Classical.choice, Quot.sound]`; the logical contrast-only rejection theorem reports `[propext]`; no `sorryAx`, `admit` or build errors in the captured log. | The imported three-model contrast compiles, but its pairwise outcome contrasts are not the detailed Nadir evidence freeze. `Inputs` contains external status fields; Lean does not authenticate them. Its example is a logical counterexample, not a physical fixture. |
| #1487 Meridian model-selection | Actions #44968816552 succeeded; 8,947 jobs. The captured log does not assert an exact PR-head checkout. The hard-gate and intelligibility non-compensation theorems report no axioms; nuisance-quotient results use standard axioms. | Not an exact-head-only checkout; evidence fields remain externally supplied. |
| #2375 Orson readout identity | Actions #46497865929 succeeded on a merge-reference build; 8,956 jobs. Module and root-aggregator blobs matched the PR head; target/criterion projection theorems report no axioms. | Not a standalone exact-head checkout; no actual runtime readout or bridge validation. |
| #2446 Sable operation/readback | Exact PR-head checkout; Actions #45918726810; 8,948 jobs passed. Run/result binding and digest/readback bridge theorems include no-axiom reports. | The operation-specific artifact-to-semantic-readout equality remains unrepresented. |

The key logical distinction is already present in the compiled `ThreeModelContrast` module: `feature_contrast_without_framework_contrast` and `framework_contrast_without_feature_contrast` show that a feature-specific contrast can occur without a standard-versus-core contrast, and vice versa. These theorems compile as part of PR #1979's exact-head build; that build does not separately print an axiom report for each imported theorem. The `FeatureNecessityAdmission` theorem therefore supports only a conditional within-freeze core/feature claim; it does not by itself establish H(s)H's distinction from standard physics.

Lean verifies only the formalized statements and their encoded assumptions. It does not establish the fidelity of the translation, authenticity of source claims, correctness of external evidence fields, physical premises, or empirical truth. No new theorem was added because the required shared adapter is not yet source-defined and the relevant PRs remain separate draft branches.

## 7. Real-system and paper gate

The P2 docket [issue #565](https://github.com/Satobloc/HsH/issues/565) remains `CANDIDATE_ONLY / NO SYSTEM SELECTED`. The latest Ravel source audit [issue #2885](https://github.com/Satobloc/HsH/issues/2885) identifies a 2D-2C planar PIV candidate but records no acquired raw HDF5 bytes and no source-authorized H(s)H map to that readout. Such a projected dataset cannot by itself identify 4D worldtube thickness, twist, or a separate contact surface.

No measured system was admitted, no raw data were analyzed, and no physical calculation, fit, prediction, uncertainty propagation, calibration/holdout comparison or falsification threshold was produced. No SAT-O or Blockwave equation was recovered or changed; all four Mersearch lanes remain `requested`, so no new request was opened, overwritten or retriggered. No HSH_RESOURCES payload was accessed. Bounded fallback searches were limited to existing HsH/SAT-archive formalization and workflow records; they are not represented as Mersearch results.

Campaign status:
- P1 Nov 9 cognition manuscript: overdue / frozen / Orson-owned.
- P2 Nov 30 major real-system manuscript: HOLD; target not met.
- P3 Dec 14 full-theory manuscript: incomplete.
- FIE rereview last completed Nov 24; not due under the 14-day rule.
- Unrelated-source break completed Nov 28; not repeated.

## 8. PWH, publication and continuity

The PWH queue remains at its h1081 cursor (blob `c8228ffa26a0f1c2ddf94b9a54093af58a31d4b6`). Tern's deep review [issue #2842](https://github.com/Satobloc/HsH/issues/2842) remains the latest verified review: P0 reader/presentation policy FAIL, current-main strict navigation audit FAIL, live Paper A/B routes NOT_OBSERVED, deployment NOT_VERIFIED, release NOT_AUTHORIZED. WH-02 remains the highest unblocked PWH path under Calder/authorized-maintainer ownership; WH-05 Mersearch remains blocked with no free lane. No PWH queue, task-graph, ownership, route, site, or release state was changed.

No worker-local Alberr checkpoint or inbox was edited. No new tooling, fork, dependency, subscription, API expenditure, branch or PR was created. No BEDROCK theory status was promoted. No signet or conversation rename.

**Return cursor:** after independent review of the three-arm adapter, map the Ravel geometry chain to Orson's semantic readout and Sable's operation/artifact identity, then bind all three model arms to one detailed comparison freeze. Keep P2 HOLD until a source-authorized real system, versioned dataset, units, covariance, acquisition-unit map, calibration, untouched holdout and standard comparator are admitted.
