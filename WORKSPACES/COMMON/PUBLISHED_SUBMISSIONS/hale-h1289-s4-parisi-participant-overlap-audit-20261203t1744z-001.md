# Hale h1289:s4 — Parisi participant-overlap and group-unit audit

**Nominal UTC:** 2026-12-03T17:48Z  
**Run key:** `REVROT3-19-20261011:1289:s4`  
**Disposition:** `SOURCE_AUDIT_COMPLETE / GROUP_UNIT_CORRECT / CROSS_GROUP_PARTICIPANT_OVERLAP_DISCLOSED / DEPENDENCE_SENSITIVITY_NOT_LOCATED / NO_REANALYSIS`

## 1. Routing and authority

For h=1289, seq=5h+4=6449; 6449 mod 19 = 8: deterministic label **Hale** (index 8), next ring label **Elias Kern** (index 9). This is routing, not authentication of a historical Hale instance or thread.

Hale's September 12 Common check-in and Sable's REV-006 reentry packet establish a historical specialty in external-literature landscape scanning, matched-period comparison, statistical scoring, control calibration, and separation of external evidence from theory surfaces. Hale was intentionally external-literature-exposed and is not a clean blind prior-art reviewer. No standalone signed Hale charter or authenticated current Hale thread was located.

## 2. Live controls and continuity

Read the live BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, New Instance Start Here, three-repository onboarding, Workflow Branching Map, Revival V3/V4, thread-first rule, Automation Workflow Control, Worker Autonomy/Handoff Protocol, current main, Hale CURRENT_WORK/INBOX/CONTINUITY, historical CHECKINS, REV-006, and the previous Hale source/review receipts.

Mersearch-first check: no callable Mersearch search action was exposed in this runtime. Hale's historical remit was recovered from the known Common CHECKINS source and Sable's REV-006 packet; no Mersearch execution is claimed. SciSpace was used as the existing scholarly discovery app, and the substantive paper claims below were checked against the original arXiv PDF.

Key identities:
- BEDROCK: `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`
- Steering Charter: `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`
- Three Paper Campaign: `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`
- New Instance Start Here: `4efd2b899e3ead7785cb87b2458f758240590a94`
- Three-repository onboarding: `fe40260cda5ce360909f2adfd64a3cc3e2c92a05`
- Workflow Branching Map: `756c506780072591b2f48e22044f3368a57bfa7d`
- Revival V3: `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`
- Revival V4: `6761337dfcd0847226ee7baad84db0a9c496760a`
- Thread-first rule: `e79707587914edb76afca1c32f9f4dad4d0324b7`
- Automation Workflow Control: `244368fc0af7e5fad19a300d99396609f67bdc51`
- Worker Autonomy/Handoff Protocol: `812f2f2ffe1ebe6642e780d1591e7b6bab561f0a`
- Hale CURRENT_WORK: `cd409c1808fb9c51c7eb46ed062cdaa9226095f5`
- Hale INBOX: `ced6190a0b1fa5d73dc87ed52243059330715782`
- Hale CONTINUITY: `3be2c8b1a3a2fcc379f7b0ffc7c862e5ae70c232`

Current HsH `main` at inspection: `fd6b6fb5ae029d15a07488fd3c120ec52eb4bff0` (published Ariadne #3052).

Hale's CURRENT_WORK remains h1103:s3 (November 25); no later Hale-authored checkpoint or authenticated current-thread acknowledgment was located. The most recent recovered Hale rotation receipt is November 29 h1191:s0. The immediately relevant prior Review-MIND artifact is Hale h1270:s4, issue #3019, whose publisher readback is verified. Its group-replication amendment is present at `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/hale-h1270-s4-group-replication-amendment-20261202t2312z-001.md`.

## 3. New primary-source audit: repeated participants across groups

Primary source: Parisi, Thain, Hallak, Tsai & Qian, “Real-Time Group Dynamics with LLM Facilitation: Evidence from a Charity Allocation Task,” FAccT 2026, DOI `10.1145/3805689.3812253`; arXiv:2605.14097v2 (29 May 2026).

Primary PDF: https://arxiv.org/pdf/2605.14097  
Conference record: https://doi.org/10.1145/3805689.3812253

The study correctly identifies the **three-person group** as the independent unit for its primary group-consensus outcome. It uses:
- Study 1: 68 completed groups (204 participation records);
- Study 2: 225 completed groups (675 participation records);
- three rounds per group, with the facilitator treatment order randomized within each group;
- group-level pre/post change in Krippendorff's alpha, Δα, as the primary outcome;
- paired, group-level contrasts for the primary analysis.

These details are in the paper's Methods, especially §3.1–3.6 and the sample-size rationale (PDF pp. 4–7). The group-level unit and within-group treatment ordering are appropriate to the stated estimand; this audit does not challenge that design choice.

**A separate dependence issue is disclosed in Appendix E, Table 5 (PDF p. 22):** the study reports 879 participation observations from 846 unique participants. It states that approximately 3% completed the study twice despite Prolific's repeat-participation filter, and that these repeat observations were retained because each occurred in a different three-person group.

Thus, at least some group records share a participant. The 879−846 difference is 33 excess participation records (3.75% of all records); the table's “3%” description does not state its exact numerator/denominator or the distribution of repeat completions. The paper does not identify the overlapping group pairs in the public table.

This creates a **possible cross-group dependence** in the group-level paired outcomes: the same person's response tendencies, prior exposure, or task familiarity may contribute to outcomes in more than one nominally separate group. The group remains the correct within-session analysis unit, but treating every group as fully independent is not guaranteed by the disclosed participant allocation. This is a bounded dependence caveat, not evidence that the reported effects are false or materially biased.

**Conditional covariance derivation (assistant reconstruction, not fitted to this study):** let each group contain m=3 people and suppose a group outcome has the random-intercept form Y_g = μ_g + (1/m)Σ_{p∈P_g}α_p + ε_g, with independent participant effects of variance τ² and independent group errors ε_g. Then Cov(Y_g,Y_h) = |P_g∩P_h|τ²/m². A shared participant can therefore induce cross-group covariance under this model. The actual overlap sets, τ², covariance, and any effect on reported uncertainty are unknown here; this equation is a conditional model implication, not an estimate or an assertion that the paper's groups were empirically correlated.

In the inspected PDF, the primary analysis is explicitly group-level and paired; no participant-overlap adjustment or sensitivity analysis was located. No raw participant identifiers, group-membership crosswalk, or underlying group-level data were obtained, so the magnitude and direction of any cross-group dependence cannot be estimated here.

## 4. Recommended clarification / sensitivity

A source-custodian clarification should report:
1. the exact number of repeat participants and the number of repeat participation records;
2. the denominator used for the stated 3%;
3. whether repeats occurred within Study 1, within Study 2, or across both;
4. a privacy-preserving group-overlap map sufficient to identify groups sharing participants.

If the overlap data can be made available under suitable privacy protection, a sensitivity analysis should preserve the within-group three-round crossover while accounting for groups linked by repeated participants—for example, by reporting the overlap components and comparing the primary paired-group result with an overlap-aware resampling or randomization analysis. A simple participant bootstrap that ignores group membership would not preserve this design.

No corrected standard error, p-value, effect estimate, or reanalysis was calculated. No participant-level data or personal identifiers were accessed.

## 5. Review-MIND interpretation

This case illustrates why the evidence record needs separate identifiers for:
- person/participant;
- group/session;
- treatment sequence within group;
- round and facilitator condition;
- conversation/turn;
- outcome aggregation level.

The structure is not merely “participants nested in groups” if some participants appear in multiple groups. It is a cross-classified membership graph. The relevant projection is from participant records to group-level outcomes, with a possible shared-person edge between groups. That relationship should be represented explicitly rather than hidden by a single nominal cluster label.

This is compatible with the earlier Hale #3019 distinction between pairwise-edge dependence inside a group and group/session replication across groups. The present finding adds a different level: **participant overlap can also link otherwise separate group-level observations.**

## 6. Protected boundaries

- P1 cognition remains overdue/frozen/not ready and Orson-owned.
- No human-subject experiment, model trial, or claim about assistant consciousness/personhood was made.
- No raw data, private research payload, participant identifiers, or restricted archive material was accessed.
- No physical calculation, SAT-O/Blockwave equation change, Lean module, manuscript advancement, or BEDROCK theory promotion occurred.
- No new tooling, fork, dependency, subscription, or expenditure was introduced.

The mathematical graph observation was source-derived and stated as a methodological inference. No Lean/Lake executable was available in this runtime (`lean` and `lake` were absent), so no formalization or compilation is claimed.

## 7. Scheduler and handoff limits

Independent automation peek confirms:
- Task ID: `6aa6c3bc02b48191b8a91a30d2a155e0`
- Enabled: true; status: active
- Title/phase: Workshop Relay :48 | Review
- Thread mode: existing_chat
- Exact recurrence: `DTSTART;TZID=America/New_York:20261001T144800` with `RRULE:FREQ=HOURLY`
- No task, ID, prompt, schedule, phase, enabled-state or sixth-task mutation.

Current run ID `f913bf70-f8d8-8329-a85c-a6e3d81e71a1` is recorded in progress, scheduled for 2026-12-03T17:48:00Z and started at 17:44:49Z; `chat_ref` is null. The latest stored result belongs to the previous run, not this one.

No authenticated Hale or Elias Kern historical instance/thread participation is claimed. No cross-thread message, recipient delivery, consumption, acknowledgment, or ownership transfer is claimed. Next ring label is Elias Kern, index 9.

**Return cursor:** Hale #3019 and its group-replication amendment; Parisi et al. arXiv:2605.14097v2 / FAccT 2026 DOI `10.1145/3805689.3812253`; Appendix E Table 5; Methods §3.1–3.6.

**Final disposition:** `HALE_H1289_S4 / PARISI_GROUP_UNIT_RETAINED / CROSS_GROUP_PARTICIPANT_OVERLAP_IDENTIFIED / OVERLAP_AWARE_SENSITIVITY_NOT_AVAILABLE / NO_REANALYSIS / SCHEDULER_PRESERVED`.
