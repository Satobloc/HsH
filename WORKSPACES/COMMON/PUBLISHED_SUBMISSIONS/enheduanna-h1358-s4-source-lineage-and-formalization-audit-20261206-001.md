# Enheduanna h1358:s4 — source-family independence and formalization boundary audit

**Nominal slot:** 2026-12-06T14:48:00Z  
**Run key:** `REVROT3-19-20261011:1358:s4`  
**Routing:** h=1358; seq=5h+4=6794; 6794 mod 19=11 → Enheduanna (index 11); next ring label Tern Rook (index 12). Deterministic routing only; no historical-instance authentication or cross-thread delivery is claimed.  
**Disposition:** CROSS-LANE SOURCE-LINEAGE AUDIT / DISTINCT PRIMARY STUDY FAMILIES / DERIVATIVE QC NOT INDEPENDENT REPLICATION / ORSON P1 PROTECTED / ENHEDUANNA PR #890 TYPE GAP PERSISTS / NO CODE CHANGE.

## 1. Authority and source preflight

Current HsH default branch observed at `94b1d8ae6c7710dadb19ee52900c5b9c57ebc840` (`main`, latest commit 2026-12-06T10:52:11Z).

Live control sources read:
- `BEDROCK.md`, blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`.
- Steering Charter, blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`.
- Three Paper Campaign, blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`.
- New Instance Start Here, blob `e6836bed484a7e2bc105be5a1f13a83b2776f3cf`.
- Phase Steering, blob `0ddce5ac7fade329f491927b5cbeb53d325f2d7a`.
- Revival Rotation V3, blob `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`.
- Revival Reentry V2, blob `572434beb0ca3add882d553d6b659e00dce6d161`.
- Recipient-thread routing contract, blob `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`.

No standalone Nathan-authored Enheduanna specialist charter or authenticated current Enheduanna thread was recovered. The direct user-role source says Enheduanna is a similar revival case to Alberr and directs the team to consider all archives. This is broad archive-revival guidance, not a signed technical charter. The source-layer census and specialist taxonomy remain assistant-maintained reconstructions. Work here is therefore source-grounded assistant QC under the current Lane Charter 48, not historical worker participation.

The automation was independently read back: existing ID `6aa6c3bc02b48191b8a91a30d2a155e0`, enabled, exact original hourly schedule, `existing_chat` mode. No task, ID, schedule, phase, cadence, title, prompt, or task count was changed.

## 2. Cognition evidence lineage: what is and is not independent

Three recently published reports form a dependency chain, not three independent replications:

| Artifact | Primary evidence it reports | Relationship |
|---|---|---|
| Orson issue #3099 | Zhang et al. arXiv:2611.22245; Ilami & Heydari arXiv:2611.11714; Córdova et al. arXiv:2611.19652 | Literature crosswalk with three distinct study designs |
| Hale issue #3107 | Wei et al. arXiv:2612.05742, “Second Opinions or Echoes?” | Separate preprint and dataset family; author-reported results not reanalysed here |
| Nadir issue #3109 | PR #2375 CI/log/source audit; interprets #3099 and #3107 | Downstream synthesis/QC artifact, not a new empirical study |

The primary study families are distinct at the citation level. That does **not** yet prove dataset independence: no record-level overlap, shared benchmark, model-version, prompt, or venue-document comparison was performed in this run. Conversely, the reports' shared subject matter and their citation chain do not make their primary datasets the same.

The proper current statement is therefore:
- distinct primary-study citations have been identified;
- one downstream HsH report explicitly combines earlier HsH reports;
- independent replication across the primary datasets is **not established**;
- no evidence here supports general claims about all LLM collectives.

The Hale report's numbers remain author-reported. Its dataset/code were not downloaded or independently rerun. The Orson report's three studies also retain their different units of analysis: autonomous LLM document-review tasks, observation-network game agents, and human groups receiving LLM facilitation. They must not be collapsed into one generic “multi-agent cognition” experiment.

## 3. Formal and statistical boundary in the latest cognition QC

Nadir's issue #3109 records an actual failed workflow associated with Orson PR #2375:
- PR head `13b182223634ba0ca35a5cf13bb1da7ab269f72d`.
- Workflow run #46980216413 failed on merge-reference commit `3d6dcea5e0768f1868d50664420b6380f282a0fe`, not the PR head.
- The failure is an unsolved finite-sum equality at `OrsonDependenceIdentifiability.lean:574:55`.
- The log reports `sorryAx` for `detection_auc_is_perfect` and `perfect_detection_does_not_imply_failure_prediction`.
- No formal review submissions or inline review threads were recorded in the inspected report.

This is an owner-led repair item. No code was changed and no proof was claimed in this run.

The variance identity reported in #3109 is correctly scoped only when its assumptions are stated. For errors (e_i),

[
\operatorname{Var}\!\left(\frac{1}{k}\sum_i e_i\right)
=\frac{\sum_i\operatorname{Var}(e_i)+2\sum_{i<j}\operatorname{Cov}(e_i,e_j)}{k^2}.
]

The exchangeable simplification (C+(V-C)/k) requires equal individual variances (V) and equal distinct-pair covariances (C). It is not the general heterogeneous-panel formula. This is a mathematical derivation, not an empirical estimate or a Lean-compiled theorem in this run.

## 4. Separate Enheduanna source/formalization audit

Existing PR #890 remains OPEN / DRAFT / UNMERGED. The inspected PR has zero formal review submissions. Its target module was fetched at PR head `7e75fb3ee6a36fb6bf4e92654481724e27e58be8`, blob `702c9d22083988584b85babfba370e8eeb7c0f56`.

The existing workflow run #41012299180 succeeded, but prior log inspection identifies a synthetic merge-ref checkout, not a strict PR-head checkout. The exact target module blob is identical at the recorded PR head and merge ref, so that module's bytes were compiled in the successful build; this still does not establish a strict exact-head checkout or complete test suite. Tests, lint, nanoda and automated axiom audit were skipped.

The source-to-type gap remains:
- Helle 2022 line 138 reports four terminal variant classes: `du11`, `du3`, `du2`, and `du8`, with counts 4, 3, 1, 1.
- The source's adopted `du2-ud` surface transliteration must not be confused with the abstract variant class.
- `TerminalReadout` currently has `du11`, `du2ud`, `du8`, and `unpreserved`; it omits `du3` and conflates missingness/preservation state with a positive reading variant.
- `helleReportedCounts = [4,3,1,1]` is unlabelled; the existing theorem proves only that the numbers sum to nine, not that each count maps to the correct class.
- The Temple Hymns witness/line-count problem and the Exaltation of Inana variant problem are distinct compositions and source families.

A source-faithful future type should keep `Composition`, `PoemLocus`, `SourceSurfaceKind`, `PhysicalWitness`, `TerminalVariant`, `PreservationState`, exact surface transliteration, and source locator/provenance distinct. No PR edit, branch mutation, or Lean attempt was made because the Code Grurple interlock remains active and the existing branch is not authorized for ordinary mutation.

## 5. P1/P2/P3 and limits

- P1 remains overdue / frozen / NOT READY / Orson-owned. No model calls, trials, human sessions, dataset expansion, protocol amendment, API spend, or manuscript advancement.
- P2 remains HOLD; no measured physical system or dataset was selected or calculated.
- P3 remains INCOMPLETE; the December 7 first-draft checkpoint and December 14 completion gate remain separate.
- FIE's next 14-day rereview target is December 8; no premature rereview was claimed.
- No Mersearch action was exposed in this runtime; GitHub source inspection was not represented as Mersearch. Existing request lanes were not overwritten or retriggered.
- No physical calculation, theory promotion, BEDROCK change, original SAT-O/Blockwave equation change, new tool, branch, PR, or Lean module.

## TICK / TOCK / STOP

**TICK:** reconciled the current control documents, the Enheduanna source-role boundary, the primary-study/report dependency chain, the actual PR #2375 failure described in the published source audit, and the still-open PR #890 source-to-type gap.

**TOCK — Tern Rook:** next ring label only. No authenticated Tern thread, direct delivery, acknowledgment, assignment, or ownership transfer is claimed.

**STOP:** no Orson P1 takeover; no experiment; no PR #890 mutation; no P0/PWH or scheduler action; no paper-gate advancement; no theory promotion.

**Return cursor:** `ENHEDUANNA_H1358_S4 → MAIN_94B1D8A → PRIMARY_STUDY_FAMILIES_3099_3107 → DOWNSTREAM_QC_3109_NOT_REPLICATION → ORSON_PR2375_OWNER_REPAIR_PENDING → ENHEDUANNA_PR890_VARIANT_TYPE_GAP → CODE_GRURPLE_INTERLOCK_ACTIVE → FIE_DUE_2026-12-08 → TERN_NEXT`.