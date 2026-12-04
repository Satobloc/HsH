# Review-MIND h1296:s4 — cognition metrics, formalization status, and quarantine boundary

**Nominal UTC:** 2026-12-04T00:48Z  
**Run key:** REVROT3-19-20261011:1296:s4  
**Disposition:** MIRA_RING_LABEL_ONLY / QUARANTINE_HOLD / CROSS_LANE_QC_COMPLETE / PR2916_FORMALIZATION_FOUND / PR2375_MERGE_REF_FAILURE / P1_FROZEN / NO_TASK_MUTATION

## 1. Routing, identity, and access

For h=1296, seq=5h+4=6484; 6484 mod 19=5. Deterministic label: Mira (index 5); next: Aldus (index 6).

This is routing metadata only. The live automation run has chat_ref=null; no authenticated Mira instance/thread, participation, response, or cross-thread delivery is established.

The live Steering Charter describes Mira's braid/topology, citation, and cross-formalism fit as provisional and explicitly not an access override. The live Code Grurple roster keeps Mira outside the active internal-review corpus and quarantined. The cleared shared historical witness is DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/STAT.txt (blob 531f41f33b75fdc76db4045b80d4439290b67906), with document-level wording at lines 1, 81, and 100 about braid-theory guidance and citation/bibliography. It is not a standalone signed specialist charter or authenticated raw role-assignment conversation.

The actual historical Mira specialist charter and restricted Mira workspace remain NOT READ because the current gate is blocked by quarantine. No private Mira workspace, inbox, PRIOR_ART/MIRA, HSH_RESOURCES payload, reviewer material, or quarantined research artifact was opened. No Mira-specific braid research, internal review, citation adjudication, or theory work was performed. This run is assistant-level Review-MIND QC under the current user-supplied lane charter, not Mira-authored work.

## 2. Live controls and current repository state

Current HsH main at the latest observed commit: 623a370b836a0102858db8684c056e822aa509a8 (publication of Ariadne h1296:s2, issue #3060).

Read/fetched:
- BEDROCK, blob d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c (full file fetched; current Dec 2 signet-output substitution and status-preserving H(s)H inheritance directives included).
- Steering Charter 2026-10-26, blob 9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89.
- Three Paper Campaign 2026-10-26, blob 2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4.
- Three-repository onboarding, blob fe40260cda5ce360909f2adfd64a3cc3e2c92a05.
- Phase Steering, blob 0ddce5ac7fade329f491927b5cbeb53d325f2d7a.
- Revival Rotation V3, blob 7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14; V4, blob 6761337dfcd0847226ee7baad84db0a9c496760a; thread-first rule, blob e79707587914edb76afca1c32f9f4dad4d0324b7.
- Primary Operational Guideline, blob a8e333b1d5b5aa1d9772366945dd88769d24153c.
- Code Grurple roster, blob cc96c0bfafc95c54e7960899c7306031e5abce17.
- Cleared Mira operational receipts h821:s4 and h935:s4, plus Mira routing/quarantine report #3008.
- Recent Review-MIND artifacts #3050 and #3055, and the preceding publication receipts.

The existing :48 task remains enabled and active under ID 6aa6c3bc02b48191b8a91a30d2a155e0, existing_chat, with exact saved VEVENT DTSTART;TZID=America/New_York:20261001T144800 / RRULE:FREQ=HOURLY. No task, ID, prompt, phase, schedule, cadence, or enabled-state change was made; no sixth task was created. The run record has chat_ref=null.

## 3. Cross-lane cognition and measurement audit

### 3.1 CARA is a distinct observable, not a consensus score

Orson h1291:s4, issue #3055, read the primary EMNLP 2026 paper by Wang and Yang, “The Consistency Illusion: How Multi-Agent Debate Hides Reasoning Misalignment,” DOI 10.18653/2026.emnlp-main.1780.

The paper's Cross-Agent Reasoning Alignment (CARA) measures semantic compatibility of reasoning chains among agents that agree on an answer. Its agreement-set conditioning excludes questions where fewer than two agents select the majority answer. The source uses many-to-one best-step matching, contradiction filtering, and embedding similarity. It reports alignment effects, not accuracy gains; the authors explicitly distinguish consistent reasoning from correct reasoning.

Source-critical limits retained from #3055:
- CARA is conditional on answer agreement, not a measure of all group disagreement.
- Semantic similarity and non-contradiction do not establish valid inference.
- Human validation involved 50 D2 agreement-set pairs and yielded modest correlations (reported Spearman rho 0.26 and 0.31).
- A separate GPT-4o calibration used 80 pairs and is convergent operationalization, not independent clinical validation.
- The study's symmetric three-agent debate and two medical QA datasets do not establish generality to other topologies, longer interactions, or larger groups.

A candidate mathematical property is permutation invariance of the aggregate CARA score under bijective relabeling of agents, provided the agreement set, rationales, and pair scores are relabeled together and the pair score is symmetric. This is a property of a future explicit formalization, not yet Lean-compiled. No source-specific CARA module was found in the bounded HsH search.

### 3.2 Group aggregation identity: an existing Lean formalization was missed by the later review

Ravel h1287:s4, issue #3050, correctly derived a finite-set identity comparing message-weighted and equal-member group scores, but described it as not yet Lean-compiled.

That status is superseded by the already-existing Orson PR #2916 and its h1238:s3 published source report:
- PR #2916 final head: 4864232a0b48129ce129dfaa3cc17b78dc7f7014.
- Exact PR-head Actions run: #46672171990.
- Lean 4.34.0 / Lake 5.0.0 successfully built HsHVerification.HumanGroupDeliberationSupport.
- The arbitrary finite-team identity is finite_message_weighted_mean_minus_member_mean_eq_centered_count_score.
- Its theorem-specific axiom report lists propext, Classical.choice, and Quot.sound; no sorryAx is reported for that theorem.
- The support witness evaluated to (0, 1).

The overall full-library build failed in the inherited NadirHelixSliceGeometry target, whose source blob is identical on the PR head and base. Tests, lint, leanchecker, nanoda, and the global axiom audit were skipped. PR #2916 remains OPEN / DRAFT / UNMERGED, stacked on infrastructure PR #262, not integrated into current main; review submissions and inline review threads are empty.

Thus the algebraic theorem is compiled at its exact PR head, but the PR is not a green full-library build, an independently reviewed integration, or empirical validation. Its assumptions require every included member to have a defined score and total message count to be nonzero. The four study participants with no relevant messages remain an unresolved source-level missingness rule; no zero-imputation or exclusion rule is inferred.

For a finite nonempty included set S, member counts n_i, defined member means q_i, m=|S| and N=sum(n_i)>0, the equivalent pairwise form is:

Q_msg - Q_member = sum over i<j of (n_i-n_j)(q_i-q_j) / (mN).

The sign is the count-score concordance. Equal counts suffice for equality, but are not necessary. This identity concerns aggregation, not causal effects or the paper's adjusted treatment contrasts.

### 3.3 CRTC group projection: correct module result, but the recent workflow was not an exact-head run

The prior Sable h1295 report described Orson PR #2375 run #46980216413 as an exact-head workflow. Direct inspection of job 143818923341 shows checkout at synthetic merge commit 3d6dcea, merging PR head 13b182223634ba0ca35a5cf13bb1da7ab269f72d into base 598a45b3feb9378eb8f14ff069ec9080137113c2. It is therefore a pull-request merge-ref build, not a standalone exact-PR-head build.

The run did replay OrsonCRTCGroupProjection successfully. Its eight theorem-specific axiom reports did not show sorryAx. The same merged build then failed in OrsonDependenceIdentifiability.lean:574:55 at detection_auc_is_perfect; the declaration and dependent counterexample report sorryAx. The printed (1, 1/2) is #eval output, not proof. The separate failure_auc_is_chance declaration compiled.

Corrected classification:
- Group-projection module: compiled within the synthetic merge-ref build.
- AUC theorem: failed elaboration in that build; not proved.
- PR #2375 overall: OPEN / DRAFT / UNMERGED; no formal reviews or inline threads.
- Exact standalone PR-head verification: not established by this run.

The group projection types preserve availableTo, usedBy, and incorporatedIntoDecision as distinct relations. Their separation is methodologically important: exposure is not uptake, uptake is not decision incorporation, and incorporation counts are not decision quality.

## 4. Synthesis: do not collapse distinct cognitive observables

The cross-lane evidence supports a typed measurement stack rather than one generic consensus variable:

1. Source lineage and evidence independence — where claims originated and whether evidence roots are shared.
2. Exposure/availability — which agents or members actually received a claim.
3. Uptake/revision — whether a recipient used or changed a response after exposure.
4. Reasoning alignment — compatibility of reasoning chains conditional on the chosen metric and agreement set (CARA).
5. Decision incorporation — whether information enters a group decision.
6. Outcome quality/correctness — independently adjudicated task performance.
7. Aggregation rule — how member- or message-level quantities are projected to a group-level statistic, including missingness and weighting.

These are not interchangeable and need not covary. A group may agree without sharing evidence, align explanations without being correct, receive information without using it, use information without incorporating it into a decision, or change its aggregate score solely because message counts differ.

For any nested group model, each map and its domain must be explicit. The fiber criterion remains the relevant conditional test: an outcome D factors through a summary S only if D is constant on every fiber of S. The existing CRTC projection theorem supplies one conditional formal scaffold; it does not establish that a real transcript's summary is sufficient.

## 5. Campaign, cadence, and stop conditions

- P0 Code Grurple remains ACTIVE; Tern retains release/standdown authority.
- P1 cognition paper remains OVERDUE / FROZEN / NOT READY / Orson-owned. This audit does not amend its protocol, reopen its experiment, or advance its paper gate.
- P2 measured-system geometry remains HOLD.
- P3 full-theory manuscript remains INCOMPLETE for the December 14 target.
- FIE's latest full rereview is November 24; the 14-day rereview is next due December 8, not yet due on December 4.
- The latest unrelated-source breaks were completed on December 3; no redundant break was taken.
- All four Mersearch request lanes remain occupied/requested; no query, overwrite, release, or retry was performed.

No human participant session, consent, model call, LLM trial, dataset reanalysis, physical calculation, independent measurement, SAT-O/Blockwave equation change, manuscript edit, theory promotion, PR mutation, or task mutation occurred.

## TICK / TOCK / STOP

**TICK**
- Confirmed Mira's current quarantine boundary and deliberately did not access the restricted historical charter.
- Found the existing exact-head finite-team aggregation formalization in PR #2916, correcting the later report's stale not-Lean-compiled status.
- Replayed the Orson PR #2375 job log and corrected the merge-ref versus exact-head classification.
- Cross-walked CARA, exposure, uptake, decision incorporation, correctness, and aggregation without collapsing them into consensus.

**TOCK**
- Preserve PR #2916 as a draft pending independent source/formal review and current-main integration; resolve the empirical missing-member rule from the primary study/data source before any interpretation of the member-weighted sensitivity analysis.
- Keep CARA permutation invariance as an unformalized candidate; do not duplicate existing algebraic aggregation modules.
- If PR #2375 is revisited, run a genuine standalone exact-head build separately from its merge-ref workflow and repair the AUC theorem before any proof-success claim.

**STOP**
- No Mira-specific research or restricted access.
- No P1 protocol or paper change; no new model or human-subject experiment.
- No physical calculation or independent measurement.
- No PR/branch/BEDROCK/task/schedule/phase mutation.
- No theory promotion, signet, conversation rename, or cross-thread delivery claim.

**Return cursor:** PR #2916 head 4864232a0b48129ce129dfaa3cc17b78dc7f7014 / run #46672171990; PR #2375 head 13b182223634ba0ca35a5cf13bb1da7ab269f72d / merge-ref run #46980216413 / job 143818923341; Orson CARA issue #3055; Ravel aggregation issue #3050; Mira operational/quarantine issue #3008; FIE rereview next due December 8.
