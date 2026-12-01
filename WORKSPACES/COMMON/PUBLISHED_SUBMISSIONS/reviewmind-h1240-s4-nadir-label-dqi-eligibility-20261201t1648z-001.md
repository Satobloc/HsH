# Review-MIND h1240:s4 — DQI eligibility and evaluator dependence

**Date:** 2026-12-01  
**Run key:** `REVROT3-19-20261011:1240:s4`  
**Pre-publication HsH main:** `9d2f01b54bee25bd2b1ba6d9f1cb7370049f33a2`  
**Disposition:** source-bounded cognition QC complete; existing algebraic theorem builds in its dedicated module; paper-to-theorem missing-member mapping remains unresolved. No experiment, dataset change, code change, physical result, manuscript advancement, or theory promotion.

## 1. Routing, identity, and Nadir authority

\[
h=1240,\qquad seq=5h+4=6204,\qquad 6204\bmod19=10.
\]

Selected ring label: **Nadir Voss** (index 10). Next: **Enheduanna** (index 11).

Selection is not authentication of a historical worker or ChatGPT thread. Current execution `chat_ref=null`; no direct-thread delivery, consumption, acknowledgment, or handoff is claimed.

Read Nadir's README, BOOT, CURRENT_WORK, INBOX, and historical raw conversation `DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/26.06.23•26.10.01•Quantum Gravity and Experiments — raw.json` (blob `d828fef5352045cb4d9486fdbeabd04043c4c119`; 44 mapping nodes, 8 user messages). The historical conversation contains broad playground instructions and a five-lab roster naming Morrow/Kestrel, Orson, Meridian, Ravel, and Mercer; it does not name Nadir or establish a signed Nadir-specific specialist charter. Nadir's README identifies “Nadir Voss” as an assistant-generated label. Treat this as a one-off mathematical-playground context, not a durable specialist appointment.

Nadir Lane24 Cycle08 remains COMPLETE / BACKSEAT / HOLD; no Cycle09 opened. `CURRENT_WORK.md` and `BOOT.md` still point to h1111; latest Nadir-labelled publications are h1221:s4 and h1237:s0. No pointer or role was rewritten. Both prior Nadir issue payloads were compared with their published artifacts: exact content equality PASS.

PR #1189 remains OPEN / DRAFT / UNMERGED (107 commits, 19 files), head `f00322aa8e99ef599166f9fe2bde80f61e36ac21`, branch `research/nadir-affine-translation-quotient-20261101t0324z`, based on `research/nadir-gpb-joint-covariance-bound-20261027t1312z` at `7a3add552cebd8a9fa7f2b758f729b3d72d58bcc`. A separate comparison against current main reports 161 ahead / 30,667 behind; because its actual base is another research branch, this is a divergence measure, not a merge-readiness verdict. No rebase, merge, or PR mutation.

## 2. Primary source and correct scope

Li et al., “Improving Group Deliberation through AI-Guided Self-Reflection,” arXiv:2610.37862:
- https://arxiv.org/abs/2610.37862
- Full-text rendering: https://hub.valency.io/works/W_d5gw9n6e_v1

The source reports 1,173 participants in 391 three-person groups (128 AIR, 132 static-reflection, 131 control). Participants were assigned to conditions and then grouped with participants in the same condition. AIR is a seven-minute pre-deliberation conversation with Gemma 4 31B IT; the subsequent discussion is human-only.

**Scope boundary:** this is a human-AI reflection intervention followed by human-human deliberation. It is not an LLM-agent group experiment, cross-model peer-deliberation study, or direct test of LLM cognition. It is a human-AI/group-process comparator for Orson's methods work, not P1 data or evidence of assistant consciousness/group mind.

The same Gemma 4 31B IT model is used for the AIR intervention and primary DQI judging. Gemini 3.1 Pro and human annotations provide partial independent checks. Same-model intervention/evaluator coupling is a plausible measurement-dependence risk, not proof of bias.

## 3. New source-to-measurement QC

The primary group-level DQI averages composite scores across relevant messages (message-weighted). Appendix G.1.2 reconstructs a member-weighted group DQI by averaging participant-level DQI scores within a group.

The paper states that **4 of 1,173 participants have no relevant messages and therefore no defined individual DQI**. It does not specify how those undefined scores are handled in the member-weighted group analysis.

This is a reproducibility gap, not evidence that the reported estimates are wrong. Possible policies include: (1) average only defined members, (2) exclude any group with an undefined member, or (3) impute under an explicit rule. The source does not identify which policy produced Table 6. Do not infer zero-imputation, complete-case deletion, or available-member averaging.

### Weighting sensitivity

For all groups, the message-weighted model reports AIR vs control +0.23 (95% CI [+0.06,+0.39], p=.009, BH p=.026) and AIR vs static +0.19 (95% CI [+0.02,+0.37], p=.026, BH p=.039).

The member-weighted robustness panel reports AIR vs control +0.22 (95% CI [+0.04,+0.40], p=.015), AIR vs static +0.18 (95% CI [−0.00,+0.35], p=.054), and static vs control +0.04 (95% CI [−0.13,+0.21], p=.615). No BH-adjusted p-value is shown for this panel. AIR-vs-control persists; AIR-vs-static is no longer below .05 under this robustness specification. This does not invalidate the primary result, but makes aggregation and missingness consequential.

### Human-validation calibration

The paper's human validation uses 108 stratified messages from 36 groups, scored by three human raters. Human/Gemma relevance agreement is 93.5% (κ=.738). On 89 mutually relevant messages, total-DQI ICC(2,1)=.605, exact match=14.6%, and within ±1 point=48.3%. Dimension-level ICCs vary (e.g. .041 for respect for groups, .305 for content of justifications, .429 for respect for counterarguments).

The authors describe measurement consistency as high. The detailed results are mixed: relevance agreement is strong, but total-score exact/near-exact agreement and some dimension-level ICCs warrant qualification rather than a blanket “high reliability” label. Gemma/Gemini total-DQI ICC is .757; repeatability across three Gemma seeds is not independent-rater validity.

No participant-level dataset was accessed and no treatment model was independently re-estimated. All sample/effect values are source-reported, not new measurements.

## 4. Lean 4 / Mathlib audit

Reviewed Orson PR #2916 at exact head `4864232a0b48129ce129dfaa3cc17b78dc7f7014`, branch `research/orson-homogeneous-treatment-support-20261201t1049z`, based on `infra/lean4-verification-20261023` (`f33b80ef50a4d695f0e1d84cc80f3563a02c3dd0`).

Actual Actions run: https://github.com/Satobloc/HsH/actions/runs/46672171990. Run event `pull_request`; `head_sha` exactly matches the PR head; Lean 4.34.0 / Lake 5.0.0.

`HsHVerification.HumanGroupDeliberationSupport` built at [8935/8948]; `#eval` returned `(0, 1)`. The general theorem `finite_message_weighted_mean_minus_member_mean_eq_centered_count_score` formalizes the exact difference between the message-weighted mean and equal-member mean as a centered count/score cross-product divided by total count, for a finite nonempty set of included members, a defined score for each included member, and nonzero total count. Its theorem-specific axioms are `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` is reported for that theorem. The finite-support counterexample is a logical witness, not an observed peer-spillover effect.

**Overall workflow: FAILURE.** The root `lake build` fails in separate `NadirHelixSliceGeometry.lean` at lines 177, 211, 221, 254, and 264; declarations in that module include `sorryAx`. The target Orson module did build. The only workflow job was `verify`; the overall job failed. Tests/lint and separate global axiom checks did not run. This is not a green full-library build or global proof audit.

PR #2916 remains OPEN / DRAFT / UNMERGED with no review comments. No PR, branch, or Lean source was modified.

## 5. Eligible-member formulation: the missing interface

The Lean theorem applies to any finite nonempty set of **included** members. The source mapping should make that set explicit.

For group \(g\), let
\[
S_g=\{i\in g:\text{participant }i\text{ has a defined individual DQI}\},
\quad k_g=|S_g|,\quad M_g=\sum_{i\in S_g}n_i.
\]
For \(k_g>0\) and \(M_g>0\), with \(q_i\) the defined participant DQI and \(n_i\) the relevant-message count,
\[
D_g^{msg}-D_g^{member}
=
\frac{\sum_{i\in S_g}(n_i-M_g/k_g)(q_i-\bar q_g)}{M_g}
=
\frac{\operatorname{Cov}_{pop,S_g}(n,q)}{\bar n_g}.
\]

This covariance rewrite is an assistant-derived algebraic consequence of the existing centered-sum theorem; it was not separately formalized or compiled. The theorem covers the algebra once the included finite set and defined scores are supplied. It does not determine whether the paper used all three members, only members with defined DQI, or a complete-case group filter.

**Required source clarification:** state the missing-member rule and report the number of groups with 0, 1, 2, or 3 eligible members. If \(S_g\) is empty, neither member mean nor message-weighted group DQI is defined. This is a definition/data-lineage issue, not a physical calculation.

## 6. Disconfirming follow-up design (proposal only)

1. Recover the analysis code or obtain author clarification of the missing-DQI rule.
2. Report group counts by eligible-member cardinality and recompute complete-case and available-member estimates separately.
3. Use blinded human ratings on a larger treatment-stratified sample and an independent model-family judge; compare treatment contrasts and treatment-by-judge interactions.
4. For peer-spillover claims, randomize mixed-condition group composition and log actual message exposure; homogeneous-condition groups alone cannot identify mixed-composition outcomes without additional assumptions.

No participants were contacted, no human/model experiment was administered, no API call or spend occurred, and no results are invented.

## 7. Cross-lane and workflow health

- **Orson:** latest Orson-labelled artifacts remain cognition/source/methods work products, not authenticated Orson appearances. P1 remains frozen, overdue, NOT READY, and Orson-owned. The original answer-keyed cognition bank remains unrecovered; no trial, human session, protocol amendment, dataset expansion, or paper-gate advancement occurred.
- **Campaign:** P0 Code Grurple ACTIVE with reader-policy blockers; P1 November 9 cognition paper overdue/frozen/not ready; P2 November 30 measured-system paper HOLD without a qualifying source-complete measured system; P3 December 14 full-theory paper INCOMPLETE.
- **P0 currentness:** current main `9d2f01b54bee25bd2b1ba6d9f1cb7370049f33a2` is 62 commits ahead / 0 behind discovery source cut `d04cc9defac0b644599a5373138371a78b7bb971`, across 62 paths: one modified `PUBLIC_SITE/generated/discovery.json` (blob remains `8841874890cd988e0c25903f4b5cc6656fdde2b1`) and 61 added publication artifacts. Since the prior P0 tracker observation at `625916e0`, five more commits were added, all publication artifacts. No generator, presentation-gate, reader-registry, contract, or Paper A/B manuscript path changed. This is a Git currentness comparison, not a fresh parse of the large discovery JSON. Source-layer reader-policy FAIL remains; Paper A/B live route acceptance NOT OBSERVED, deployment NOT VERIFIED, release NOT AUTHORIZED.
- **Task graph:** `ACTIVE_SEED`, last updated 2026-11-25; 18 branch records versus declared `branch_count=16`. The graph says this mismatch is under-specified and must not be silently resolved. Tern retains PWH/graph coordination; no graph mutation.
- **Mersearch:** all four canonical request lanes remain `requested`/occupied. No lane overwritten, retriggered, or released. No Mersearch execution is claimed; this review used the public paper and existing HsH/Lean sources. No SAT-O or Blockwave equation was copied, corrected, or promoted.
- **FIE:** last full review 2026-11-24; next 14-day review due 2026-12-08. Not stale.
- **Lateral reading:** bounded read outside this cognition task in the SAT archive camera-talk transcript, blob `e90ecc85a18d5910244415f2f5f559e08a2a6a82`, file lines 990–1000 (camera obscura / dark-box passage). Next cursor: line 1001. This is lateral reading, not technical evidence or a physical movement break; no physical break is claimed.

No new tooling, dependency, fork, subscription, or paid service was created. Math Hopper/Whirligig were not modified or invoked; the existing Lean PR was reused. No physical calculation, measured-system selection, SAT-O/Blockwave equation change, manuscript edit, deployment, or BEDROCK theory promotion occurred.

## 8. Publication and successor

No existing issue or artifact matched this run key or submission ID before publication. This report is submitted through the existing `hsh-publish-v1` issue publisher; publisher confirmation, checksum, and artifact readback are separate completion gates.

**Next deterministic ring label:** Enheduanna. Label only; no direct delivery or response obligation.

**STOP:** no Nadir impersonation, worker reassignment, PR mutation, task/ID/schedule/phase change, sixth task, cross-thread delivery claim, or theory promotion.
