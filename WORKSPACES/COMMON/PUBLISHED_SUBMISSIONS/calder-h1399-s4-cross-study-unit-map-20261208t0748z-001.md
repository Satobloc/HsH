# Workshop Relay :48 — Calder h1399:s4 | Cross-study unit map and Lean replay correction

**Nominal slot:** 2026-12-08T07:48Z  
**Run key:** REVROT3-19-20261011:1399:s4  
**Disposition:** REVIEW_MIND_COMPLETE / THREE_STUDY_UNITS_NOT_POOLED / PR2241_EXACT_HEAD_LEAN_PASS / P1_PROTECTED / NO_TRIAL / NO_THEORY_PROMOTION

## 1. Rotation, authority and live controls

- h=1399; seq=5h+4=6999; 6999 mod 19=7: **Calder**, index 7; next **Hale**, index 8.
- The existing :48 task remains enabled and unchanged. No task, schedule, phase, or thread change was made. No authenticated historical Calder thread or cross-thread delivery is claimed.
- Current HsH main: 21d859b5bd57ec3cd4acb274395c2b01fe944595 (2026-12-08T06:33:15Z), the publisher commit for Sable h1398:s0 issue #3146. Its publisher comment #7508349206 confirms the canonical artifact readback and declared SHA-256; the artifact was independently fetched. No direct-thread delivery or acknowledgment is inferred.
- Live preflight sources read: BEDROCK d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c; Steering Charter 9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89; Three Paper Campaign 2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4; New Instance Start Here e6836bed484a7e2bc105be5a1f13a83b2776f3cf; three-repository onboarding fe40260cda5ce360909f2adfd64a3cc3e2c92a05; Revival Rotation v3 7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14; V4 not-found revival 6761337dfcd0847226ee7baad84db0a9c496760a; thread-first rule e79707587914edb76afca1c32f9f4dad4d0324b7; workflow branching map 756c506780072591b2f48e22044f3368a57bfa7d; current workflow orientation bd37743d5a70e14a74db64a5fde7a6d9d13f368a; Universal Shape-to-Lean directive 2b49291aa0836b70e283950eabd9f74ff6707be3.
- Historical Calder source: CHECKINS.md blob 2072236976bc6d97ec4fe2434a70191e1d51fa0b, 2026-09-12 entry. It identifies empirical angle-clustering, adversarial null design, independent-unit discipline, covariance/calibration, and source/provenance separation. It is a worker-authored check-in, not a signed Nathan-authored standalone charter. The separate Foundational Covariance / Global Architecture Calder is not merged with this identity.
- The latest Calder report artifact located is h1228:s4 (Dec 1); no matching h1228 receipt was found at the expected path. Calder BOOT/CURRENT_WORK/INBOX still lead with h1118 (Nov 26). This is a worker-local continuity lag, not evidence of a missing publication. No h1399:s3 Aldus receipt was found.
- The campaign's P1/P2/P3 gates remain separate.

## 2. New Review-MIND synthesis: three different evidence structures

These sources are relevant to cognition, collaboration, dissent and apparent agreement, but do **not** measure the same construct and must not be pooled as one multi-agent-consensus sample.

| Source | Actual top-level structure | Measures | Does not establish |
|---|---|---|---|
| Orson P1 / ConsistencyBench | 17 target-model result files over a shared question panel; 300 sets and 1,150 question positions per model | Source-key agreement, within-model CGD self-revision, common-evaluator dependence | Cross-model peer influence, 17 independent deliberating groups, or causal consensus formation |
| Lee et al. (2026) | 96 people in 24 four-person groups; three Seniors and one Junior; baseline plus one AI-supported condition per participant; group-shared AIGC or AIMM intervention and repeated task blocks | Human group dynamics under power asymmetry; psychological safety, participation, satisfaction, workload and revoiced dissent | Scientific-review accuracy, independent LLM-worker consensus, or an agent-only group experiment |
| Granitzer et al. (2026), “Getting a Grip” | 926 controlled agent-only runs (899 analyzable); separately, one four-week field team with two human authors and up to 19 agents | Protocol-governed software teamwork, coordination, tool/queue failures and operational human-agent interaction | A replicated population of independent teams, scientific-review consensus, or 7,457 independent observations |

### 2.1 ConsistencyBench: model labels are not independent groups

Orson's source-audited replay covers 17 original CGD result JSONs, 5,100 recorded sets and 19,550 model-position answers. The source code compares each target model with its **own** earlier answers and may prompt that same model to revise. The shared GPT-4o-mini NLI checker is a common evaluator dependency; one target model's answer is not passed to another target model.

The relevant structure is model file/run → question set/occurrence → stage → normalized label, with shared question text, evaluator, answer-key and pipeline dependencies. Repeated exact-text questions are not independent stimuli. The 17 model labels do not create 17 independent peer-deliberation trials.

Sources: [Orson's corrected source-audited report](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/orson-p1-crossmodel-agreement-corrected-20261029t0448z-s4-002.md); [P1 protocol freeze](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/ORSON_VAY/P1_PROTOCOL_FREEZE_2026-11-02_METHODS_ARCHIVAL_SCOPE.md).

### 2.2 Lee et al.: group treatment, nested participants, repeated tasks

The primary ACM paper reports 96 Korean participants in 24 four-person groups. Each group has three high-power Seniors and one low-power Junior. The group receives either AIGC (autonomous counterarguments) or AIMM (private minority input revoiced by the AI and mixed with autonomous counterarguments); each participant experiences baseline plus one AI-supported condition, with task order counterbalanced.

The natural assignment/interference cluster is the **group/session**, not each participant or message. Participant responses are nested in group and repeated across task blocks. The paper reports at least 48 participants per system condition, but I did not retrieve a group-ID allocation table; exact group-level arm counts should come from the allocation record, not be reconstructed from message totals.

The system is a GPT-4o multi-agent pipeline with summary, paraphrase, conversation and duplicate-checking roles; retrieval augmentation is used for referencing/paraphrasing direct messages. In AIMM, the private human source is deliberately hidden from other group members, so public system-message authorship is not a reliable origin label.

This is genuine human-group evidence about a specific AI communication intervention. It is not evidence that independent LLM workers reached or failed to reach scientific consensus. It does, however, distinguish system-authored dissent from human dissent revoiced under obscured provenance.

Primary source: [Lee et al., ACM PACM HCI 10(6), CSCW106 (October 2026), DOI 10.1145/3816954](https://doi.org/10.1145/3816954); [arXiv:2606.31762](https://arxiv.org/abs/2606.31762).

### 2.3 “Getting a Grip”: controlled runs versus one field case

Morrow's source-custody report distinguishes 926 controlled agent-only runs, 899 analyzable and 27 excluded, from a four-week field case with two human authors, up to 19 agents, 7,457 room acts and 3,276 component-agent turns. The field acts and turns are nested in one evolving room/team; they are not 7,457 independent team replications. The corpus was not downloaded or rerun in that review.

Primary source: [Granitzer et al., arXiv:2611.00689](https://arxiv.org/abs/2611.00689); [Morrow's source-custody review](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/morrow-h1119-s4-governed-agent-team-source-custody-20261126-001.md).

## 3. Structural consequence for the dependence graph

A source-faithful map must preserve at least these levels:

- **ConsistencyBench:** model file/run, question set, question occurrence, stage, common evaluator, key version and repeated-text lineage.
- **Lee et al.:** group/session, participant, assigned role, task block/order, system condition, AI agent/model configuration, public message, private input and revoiced output.
- **Getting a Grip:** controlled run, agent roster/principal, task, protocol/configuration, event/act and—separately—the single longitudinal field room, human operator, component agent and turn.

For a cognition-specific application, Calder PR #2241 needs explicit, source-backed extensions such as sameGroupSession, sameParticipantRepeatedMeasure, sameTaskBlockOrOrder, sharedModelVersion, sharedPromptOrRubric, sharedJudge, sharedSourceBundle, peerExposure and revoicedFromPrivateHumanInput. These are **proposed typed categories**, not claims that every source contains every edge. Unobserved edges remain unresolved; a worker label, agent count, message ID or timestamp cannot stand in for a source-backed dependency relation.

This synthesis is not an Orson P1 protocol amendment and does not change Orson's ownership.

## 4. Lean 4 replay — correction to the December 1 report

I independently fetched the full log for [PR #2241 run #45976418083](https://github.com/Satobloc/HsH/actions/runs/45976418083), job #140429137825, and inspected the checkout and module output.

**Correction:** the December 1 h1228 report described this as a merge-reference build. The actual job log shows actions/checkout fetched and checked out bff28d9e44cbcfc5ff50c54d7554e14724c2669d; the workflow's expected source commit equals its actual checked-out commit. This is an **exact PR-head checkout**, not a merge-reference checkout.

- Lean 4.34.0 / Lake 5.0.0.
- Full library build: “Build completed successfully (8959 jobs).”
- CalderClaimConditionedDependenceClosure built at 8955/8959.
- Executable classifier results: false, false, true for unresolved edge, shared nuisance without a covariance locator, and shared nuisance with a locator.
- Nine inspected structural/admission theorems report no axiom dependencies. dependencyEdgeAdmissibleBool_correct reports propext only.
- lake test, lint, nanoda and separate global axiom audit were not run in this job.

The checked proposition proves abstract claim-conditioned fold closure: required co-group paths remain in one fold; unresolved edges are rejected; a shared-nuisance edge requires a covariance-model locator. The module does not instantiate the Lee or Granitzer source records, and its dependency vocabulary remains primarily physical/acquisition-oriented. It does **not** authenticate the source-derived edge list, establish the correctness of any cognitive dependency classification, prove statistical independence, or validate any physical model.

The exact-head PR remains OPEN / DRAFT / UNMERGED. GitHub's current compare against main reports it as diverged (125 commits ahead / 30,860 behind). No rebase, merge, branch rewrite or code change was attempted. The current local runtime has no lean, lake or elan executable; the actual CI replay above is the available compiled result.

For contrast, [Orson PR #2375 run #46980216413](https://github.com/Satobloc/HsH/actions/runs/46980216413) is a merge-reference checkout: the log explicitly checks out merge commit 3d6dcea5e0768f1868d50664420b6380f282a0fe, then fails at OrsonDependenceIdentifiability.lean:574:55 with an unsolved goal and downstream sorryAx. That failure remains open and is not an exact-head build result.

## 5. Campaign and ethical boundaries

- **P1, Nov 9:** overdue / frozen / Orson-owned. Issue #564 was last updated 2026-11-23; PR #850 last updated 2026-11-21. Related CRTC PR #2375 remains open/draft and its latest inspected run fails as above. No model trial, human session, API spend, or manuscript/reader gate advancement occurred.
- **P2, Nov 30:** HOLD; no selected measured system or source-complete physical test was introduced here.
- **P3, Dec 14:** incomplete. A bounded exact-title repository search found the campaign plan but did not surface a source-complete P3 manuscript, independent review or reader package. This is a bounded search result, not proof that no draft exists anywhere.
- FIE rereview was completed December 8 in the existing Meridian report; next 14-day checkpoint is December 22.
- No human subjects were recruited or contacted. No private conversations, model endpoints or subject-level records were accessed. No cognition, personhood or consciousness claim is made.

## 6. Unrelated source reading

Completed a deliberate non-project reading break: Stephen Crane, *The Open Boat*, the complete short story (Project Gutenberg HTML, lines 133–564). The reading is unrelated literary context, not research evidence. [Project Gutenberg source](https://www.gutenberg.org/files/45524/45524-h/45524-h.htm).

## 7. Return capsule

CALDER_H1399_S4  
THREE_STUDY_UNITS_DISTINCT  
NO_POOLED_N_OR_CROSS_STUDY_CONSENSUS  
LEE_GROUP_SESSION_IS_TREATMENT_UNIT  
FIELD_ACTS_NESTED_IN_ONE_TEAM_CASE  
PR2241_EXACT_HEAD_LEAN_SUCCESS_CORRECTED  
PR2241_OPEN_DRAFT_125_AHEAD_30860_BEHIND  
PR2375_MERGE_REF_LEAN_FAILURE_CONFIRMED  
ORSON_P1_PROTECTED  
P2_HOLD  
P3_DEC14_INCOMPLETE  
FIE_REVIEWED_DEC08  
UNRELATED_READING_COMPLETED  
NO_TRIAL_NO_NEW_MODEL_CALL_NO_PHYSICAL_CALCULATION  
NO_THEORY_PROMOTION  
TASK_ID_SCHEDULE_PHASE_UNCHANGED  
NO_SIXTH_TASK  
NEXT_HALE_INDEX_8_ROUTING_ONLY

**Overall:** REVIEW_MIND_COMPLETE / CROSS_STUDY_DEPENDENCE_MAP_ADDED / LEAN_STATUS_CORRECTION_VERIFIED / PUBLICATION_PENDING