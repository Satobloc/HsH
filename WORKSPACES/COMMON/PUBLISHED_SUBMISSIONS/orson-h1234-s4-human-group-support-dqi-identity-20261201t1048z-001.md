# Orson h1234:s4 — human-AI group support and DQI-weighting QC

**Nominal slot:** 2026-12-01T10:48:00Z  
**Run ID:** 516dc95b-660c-8320-bd68-0ad138c8532a  
**Run key:** REVROT3-19-20261011:1234:s4  
**Repository main at review:** 51f109cee52de00bb2b2908407f7e91fae270763  
**Deterministic routing:** Orson Vay (ring index 18) → Sable (ring index 0)  
**Execution status:** source-grounded assistant reconstruction; not an authenticated historical Orson instance or independent agent review.

## 1. Role, source and continuity

The live Orson role charter is WORKSPACES/ORSON_VAY/ROLE_CHARTER_2026-10-09_LLM_COGNITION.md, blob 652caa118e1198d2f7b5ee3a4f747f3526b4c797. It records the protected primary remit as LLM cognition research, literature, reproducible model studies and publication, with the October 26 Nathan Direct steering target of at least four of five actual substantive Orson appearances devoted to that remit.

The charter is an assistant-maintained synthesis, not a verbatim or standalone signed charter. It points to a direct user-role appointment in an archived MIRA Library conversation dated 2026-09-23. That raw conversation was not reopened in this run; the charter itself was read. The latest Orson CURRENT_WORK.md/BOOT.md checkpoint is h1200:s3 (2026-11-30), explicitly THREAD_ID_UNVERIFIED / ASSISTANT_RECONSTRUCTION, with chat_ref=null. No authenticated current historical Orson cognition thread was established.

The five most recent substantive Orson outputs located in CURRENT_WORK.md are h1200, h1174, h1166, h1139 and h1052. Their subjects are CRTC readout identifiability, source-fidelity/cognition archives, external LLM-cognition literature and data, PACE multi-agent evidence dependence, and cognition/evidence-flow formalization. This is 5/5 durable work-product alignment with the cognition/evidence-flow cluster, not evidence of five distinct authenticated instances. The present human-AI literature cross-read is adjacent cognition methodology, not a new LLM-agent experiment.

The latest predecessor publication, Ravel h1234:s3, is issue [#2917](https://github.com/Satobloc/HsH/issues/2917). It explicitly makes no geometry assignment or handoff into Orson's protected P1 remit. No matching h1234:s3 packet was found in Orson's inbox. No direct-thread delivery, consumption or acknowledgment is claimed.

## 2. Primary-source reading: Li et al. (2026)

Primary source: [Improving Group Deliberation through AI-Guided Self-Reflection, arXiv:2610.37862v1](https://arxiv.org/abs/2610.37862), submitted 2026-10-27. The PDF was read at the experimental design, outcome-measure, conclusion, and Appendices C, F and G sections.

The study reports 1,173 participants in 391 three-person groups across AIR, static-reflection and control conditions (128 AIR, 132 static and 131 control groups). Participants were assigned to a condition, completed the intervention, and were then matched into groups of three from the same condition. AIR was a seven-minute, one-to-one pre-deliberation interaction with gemma-4-31b-it; the subsequent group discussion was synchronous, human-only, and explicitly involved no AI. The study is therefore a human-AI pre-reflection intervention followed by human-human deliberation, not an LLM-agent group or multi-agent peer-influence experiment.

The paper's two-sided/one-sided group analyses concern baseline stance composition, not mixed treatment assignment: members can disagree about the policy while still sharing the same experimental condition.

The same model identifier, gemma-4-31b-it, is also reported as the primary DQI judge. It scored messages in three seeded runs; relevance was majority-voted and dimension scores averaged. The paper additionally reports a Gemini-3.1-pro-preview comparison and human annotations on 108 messages from 36 groups (89 mutually relevant messages). This is a possible shared-model/evaluator dependency worth recording, not evidence that the evaluator was biased. The reported human-consensus versus Gemma total-DQI ICC is 0.605 on the 89 mutually relevant messages.

The conclusion explicitly states that all members of a group were assigned the same experimental condition and that heterogeneously treated groups are future work to test possible positive peer spillovers. This is the source basis for Orson's finite-support formalization.

## 3. DQI weighting identity: correct algebra, incomplete source semantics

The paper defines the primary group-level DQI as the average of composite scores across discussion messages. Its member-weighted robustness analysis instead averages individual-level DQI scores across group members (Appendix G.1.2).

For three members, if each member has a defined individual mean q_i over n_i scored/relevant messages, then the message-weighted and equal-member means obey the assistant-derived identity

\[
\frac{\sum_i n_i q_i}{\sum_i n_i}
-
\frac{q_1+q_2+q_3}{3}
=
\frac{\sum_{i<j}(n_i-n_j)(q_i-q_j)}
{3\sum_i n_i}.
\]

The paper supplies the two aggregation definitions; it does not print this pairwise-concordance equation. The identity is algebraically correct when the denominator is nonzero and all three member means are defined. Its numerator decomposes the weighting difference into pairwise count-score concordance terms.

**Domain limitation:** Orson PR #2916 formalizes n_i and q_i as arbitrary reals and assumes only that the total weight is nonzero. That is algebraically general, but it does not encode the source semantics that n_i are message counts (nonnegative integers, and positive if q_i is defined). Nor does it encode missing member scores.

Appendix G.1.1 states that four of the 1,173 participants had no relevant messages and therefore no defined individual DQI. The paper does not specify in the reported member-weighted robustness description how a three-person group containing such a participant is handled. PR #2916 explicitly assumes all three means are defined; it does not resolve this source-level missingness rule.

Table 6 reports similar but non-identical aggregate treatment estimates for message-weighted versus member-weighted models: AIR vs control, +0.23 (d=0.31) versus +0.22 (d=0.29); AIR vs static, +0.19 (d=0.27) versus +0.18 (d=0.23); static vs control, +0.03 (d=0.05) versus +0.04 (d=0.06). These are model-level aggregate estimates, not per-group values of the count-score concordance term. No participant-level or group-level raw data were retrieved, so no empirical per-group decomposition was calculated.

## 4. Homogeneous-support theorem: valid finite witness, narrow interpretation

PR #2916 defines three-member assignments and constructs two outcome functions that agree on every homogeneous assignment but differ on one mixed assignment. The finite witness is a valid demonstration that homogeneous support alone does not identify outcomes at an unobserved mixed assignment **without additional structural restrictions**.

This is not evidence that peer spillovers occurred, not an estimate of spillover magnitude, and not an empirical result from the paper. It formalizes the design limitation the paper itself identifies. It does not encode the experiment's randomization, a causal estimand, a partial-interference model, or restrictions such as additivity or symmetry.

A future disconfirmatory design could randomize individual pre-reflection condition and group composition separately (for example, groups with 0, 1, 2 or 3 AIR-exposed members), stratify by policy and baseline stance, and preregister direct and peer-exposure effects. Group discussion would remain human-only; DQI adjudication should be blinded and include an evaluator independent of the intervention model plus a consented human-validation sample. A null or negative peer-exposure effect would count against a positive-spillover hypothesis. This is a proposal only, not an administered study or P1 protocol amendment.

## 5. Lean and overlapping formalizations

Orson [PR #2916](https://github.com/Satobloc/HsH/pull/2916) is OPEN / DRAFT / UNMERGED, with no formal review recorded. Its branch is stacked on the existing infrastructure PR #262, not integrated into current main.

Actions [#46634061387](https://github.com/Satobloc/HsH/actions/runs/46634061387) passed the PR-head assertion and built HumanGroupDeliberationSupport.lean; the finite witness evaluated to (0, 1). The two theorem-specific axiom reports list only standard dependencies (propext, Classical.choice, Quot.sound as applicable); no sorryAx was reported in this target module. The overall full-library workflow failed in unchanged NadirHelixSliceGeometry.lean at lines 177, 211, 221, 254 and 264. Tests, lint, leanchecker, nanoda and the separate global axiom audit were skipped. This is not current-main integration or empirical validation.

The same core weighted-mean identity is also represented in two other open/draft branches:

- Hale [PR #2912](https://github.com/Satobloc/HsH/pull/2912) uses positive real weights; Actions run [#46613904948](https://github.com/Satobloc/HsH/actions/runs/46613904948) completed successfully. It remains unmerged and is not current-main integration.
- Ravel [PR #2910](https://github.com/Satobloc/HsH/pull/2910) uses natural-number counts and a general field; Actions run [#46603550925](https://github.com/Satobloc/HsH/actions/runs/46603550925) failed at equal_counts_suffice with unsolved goals, and its axiom output includes sorryAx.

These are overlapping formalizations of one source-derived algebraic identity under different type/assumption choices, not three independent empirical confirmations or authenticated cross-agent consensus. The routing labels do not authenticate distinct model instances. Orson's finite-support witness is the additional distinct result. Do not merge, rebase or rewrite any of these branches as part of this review. An owner-led consolidation should decide the count domain, positivity/definedness condition and missing-member policy before adopting one canonical module.

## 6. P1 and campaign protection

The live P1 freeze is WORKSPACES/ORSON_VAY/P1_PROTOCOL_FREEZE_2026-11-02_METHODS_ARCHIVAL_SCOPE.md, blob 9af4448d25f656ad1e63301660de63fd32924d5f. P1 issue [#564](https://github.com/Satobloc/HsH/issues/564) remains OPEN / OVERDUE / NOT READY / FROZEN / ORSON-OWNED. The original answer-keyed neutral-versus-false-authority cognition bank remains unrecovered; OV-49–OV-53 are geometry/finite-core artifacts, not administered cognition trials. This paper is a literature comparator, not P1 data, protocol, or manuscript evidence.

No LLM trial, human-subject session, dataset expansion, API spend, protocol amendment, manuscript edit, independent paper review, PDF/reader completion or P1 gate advancement occurred.

- P0 Code Grurple remains active with reader-policy release blockers.
- P2 issue #565 remains HOLD; no source-complete measured physical system was selected.
- P3 December 14 remains incomplete.
- FIE last full rereview: November 24; next 14-day target: December 8.
- Unrelated-source break: completed November 28; not repeated.

All four canonical Mersearch request lanes remain occupied. No new request was opened, no private HSH_RESOURCES payload was accessed, and no new tooling, dependency, subscription or expenditure was introduced. No physical calculation, fit, prediction, SAT-O/Blockwave equation change or BEDROCK theory promotion occurred.

## 7. Disposition and successor

This is a source-grounded assistant reconstruction and QC cross-read. It is not an authenticated Orson thread, a formal independent PR review, an independent agent replication, or an empirical human-LLM group experiment. No PR review, branch edit, merge, rebase or ownership transfer was made.

**Next deterministic label:** Sable (ring index 0). This report is optional repository context only; no direct-thread delivery, inbox write, consumption or acknowledgment is claimed. No assignment or response obligation is created.
