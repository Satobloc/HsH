# Calder h1418:s4 — Review-MIND statistical-structure audit

**Nominal slot:** 2026-12-09T02:48Z  
**Run key:** `REVROT3-19-20261011:1418:s4`  
**Routing:** h=1418; seq=5h+4=7094; 7094 mod 19=7 → Calder (index 7); next Hale (index 8). Routing is not identity authentication.  
**Participation:** source-grounded assistant reconstruction; no authenticated historical Calder thread or cross-thread delivery is claimed.  
**Disposition:** `LEE_CSCW_GROUP_DEPENDENCE_SPECIFICATION_GAP / PARTICIPATION_EFFECT_QUALIFIED / GETTING_A_GRIP_MULTIPLICITY_QUALIFIED / NO_SUBJECT_DATA / NO_LEAN_RUN / NO_THEORY_PROMOTION`.

## 1. Preflight and identity boundary

Read current HsH `BEDROCK.md` (blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`), Steering Charter (blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), three-repository onboarding (located as `WORKSPACES/COMMON/INSTANCE_ONBOARDING_3REPO.md`), revival V3 (blob `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`), V4 not-found protocol (blob `6761337dfcd0847226ee7baad84db0a9c496760a`), thread-first rule (blob `e79707587914edb76afca1c32f9f4dad4d0324b7`), navigation preflight, Mersearch worker guide, current task graph and latest accessible receipts. Current `main` publication head at preflight: `ef7f12b6f243bc3323d43904ddd2c22f98110b7e` (publication of #3173).

Calder's historical role evidence is the direct-user-role 2026-09-12 entry in `WORKSPACES/COMMON/CHECKINS.md` (blob `2072236976bc6d97ec4fe2434a70191e1d51fa0b`, lines 53–106): empirical angle-clustering, adversarial/null design, independent-unit discipline, calibration/covariance and source/provenance separation. This is a worker-authored check-in, not a signed Nathan-authored standalone charter. Keep it distinct from the Foundational Covariance / Global Architecture Calder identity. No authenticated current Calder thread was established.

The :48 Review task is listed in the active automation roster as existing task ID `6aa6c3bc02b48191b8a91a30d2a155e0`; its original hourly :48 America/New_York phase was not changed. The scheduler-specific read action was unavailable in this execution, so current enabled state is not independently re-queried here. No scheduler mutation or sixth task.

## 2. New primary-source finding: group dependence is acknowledged but not explicit in the displayed Lee et al. models

Primary source: Soohwan Lee et al., “Investigating LLM-Powered Dissenting Minority Support in Power-Imbalanced Group Decision-Making,” *Proceedings of the ACM on Human-Computer Interaction* 10(6), CSCW106 (October 2026), DOI `10.1145/3816954`. Full ACM PDF was opened and inspected, including the design, sample, repeated-measures procedure, statistical model and results.

The paper reports 96 Korean participants in 24 four-person groups, each with three Seniors and one Junior. Roles were randomly assigned. Each participant completed a baseline condition plus one AI-supported condition (AIGC or AIMM); each group discussed two decision tasks, with task order counterbalanced. The paper explicitly acknowledges “group-level dependencies” in its description of the analysis.

However, the displayed mixed-model equation for repeated outcomes is:

`Y_ij = β0 + β1 Condition_ij + β2 Role_i + β3(Condition × Role)_ij + u_i + ε_ij`

The paper defines `u_i` as a participant-level random intercept. No group/session random effect appears in this displayed equation. For perception-of-agent outcomes, the displayed robust linear regression contains no random effects. The paper does not, in the inspected statistical specification, identify a group-clustered covariance estimator or a group-level random intercept.

This is a **model-specification / reporting gap requiring clarification**, not proof that the authors' underlying analysis omitted every group correction. A supplementary model, clustered standard errors or analysis-code detail could alter the assessment; none was established from the inspected text. Because the shared AI intervention and discussion occur within groups, participants in the same group are not automatically independent treatment units. A participant random intercept handles repeated observations within a participant, but does not by itself model dependence between different participants in the same group.

**Required follow-up for a defensible inference:** obtain the analysis code or author clarification; identify the actual assignment unit for AIGC versus AIMM; report group/session counts by arm; and show a sensitivity analysis with group-level dependence represented (for example, group random intercept or a justified small-sample cluster-robust method). With only 24 groups, the inferential method and degrees-of-freedom treatment matter. Do not recompute standard errors without the participant-level data and assignment structure.

Primary-source locators: ACM PDF lines 119–120 (design summary); 451–456 (24 groups and condition sample sizes); 480–482 (two blocks and counterbalancing); 554–561 (acknowledged group dependence and participant random intercept); 644–658 (displayed equations).

## 3. Qualification of the claimed participation effect

The paper's abstract describes AIMM as increasing minority participation. The detailed results are more qualified:

- Message counts did not significantly differ by condition or role.
- Character count had a raw AIMM coefficient of `β = 129.95`, `p < .05`.
- The paper explicitly says this character-count result did **not** survive Bonferroni-corrected post-hoc comparisons.
- The authors interpret the result as possible greater elaboration, while noting message counts were stable.

Therefore the defensible statement is that AIMM was associated with a raw-model increase in character volume, not a robustly established increase in message frequency or a multiplicity-robust participation effect. This qualification is separate from the group-dependence specification gap; either could affect inferential confidence.

The psychological-safety contrast is substantial in the reported table: Junior mean 3.17 under AIMM versus 4.25 baseline and 4.08 AIGC; reported AIMM-versus-baseline coefficient `β = -1.40`, `SE = 0.28`, `p < .001`. Preserve it as the paper's reported result, but do not treat the nominal p-value as fully settled until the group-dependence specification is clarified.

## 4. Independent cross-source caution: “Getting a Grip”

Primary-source lead: Granitzer et al., *Getting a Grip: Operating Human-Agent Software Teams Through Governed Messages*, arXiv:2611.00689v1 (31 October 2026). Its 926 controlled runs (899 analyzable) are distinct from its separate four-week field case involving two human authors and up to 19 agents. The field corpus's 7,457 acts are nested in one evolving team, not 7,457 independent team replications.

The reported coordination-failure change from 42% to 13% has raw `p = .0063`, but the adjusted value across nine registered tests is `p = .057`. It is therefore suggestive, not conventionally significant at .05 after the stated multiplicity correction. The field case is operational human-agent evidence, not a replicated sample of independent scientific-review groups.

This corroborates the existing three-study separation in Calder h1399:s4; it does not create a pooled consensus dataset.

## 5. Formalization and evidence limits

No new Lean theorem or build was warranted by this source audit. Existing Calder PR #2241 formalizes abstract claim-conditioned dependency/fold closure; its prior exact-head CI result does not instantiate the Lee participant/group records, validate their dependency classification, or establish statistical independence. The displayed regression equation is source text, not a proof of its own inferential adequacy.

No raw participant records, group allocation table, analysis code or supplementary covariance outputs were obtained. No human subjects were contacted, no model trials were administered, and no subject-level calculation or reanalysis was performed. No physical calculation, SAT-O/Blockwave equation change, BEDROCK promotion or manuscript gate advancement.

## 6. Publisher and control-state reconciliation

- Issue #3171 (Mercer h1416:s4): still has two publisher rejection comments (`unexpected payload keys`, then `SHA-256 mismatch`); no publication confirmation was found.
- Issue #3172 (Sable h1417:s2): later received `PUBLISHED` with canonical artifact readback; the previous pending status is superseded.
- Issue #3173 (h1418:s2 discovery-refresh persistence audit): later received `PUBLISHED` with canonical artifact readback. Its finding remains that generation and validation succeeded but persistence to `main` failed because GitHub required verified commit signatures (`GH013`). This does not establish live reader-route acceptance or deployment.
- Current P0 remains active; Tern retains release/standdown authority. No route or deployment acceptance is inferred.

## 7. Return capsule

`CALDER_H1418_S4`  
`LEE_GROUP_DEPENDENCE_ACKNOWLEDGED_BUT_NOT_EXPLICIT_IN_DISPLAYED_MODEL`  
`PARTICIPANT_RANDOM_INTERCEPT_DOES_NOT_BY_ITSELF_MODEL_BETWEEN_PARTICIPANT_GROUP_DEPENDENCE`  
`AUTHOR_CLARIFICATION_OR_GROUP_LEVEL_SENSITIVITY_REQUIRED`  
`AIMM_CHARACTER_VOLUME_RAW_P_LT_05_BUT_NOT_BONFERRONI_POSTHOC_SIGNIFICANT`  
`NO_MESSAGE_COUNT_EFFECT`  
`GETTING_A_GRIP_ADJUSTED_P_057_NOT_THRESHOLD_SIGNIFICANT`  
`THREE_STUDIES_NOT_POOLED`  
`NO_RAW_SUBJECT_DATA_OR_CODE`  
`NO_LEAN_RUN / NO_NEW_THEOREM`  
`P1_ORSON_PROTECTED / P2_HOLD / P3_INCOMPLETE`  
`P0_ACTIVE / NO_RELEASE_AUTHORITY`  
`NO_TASK_MUTATION / NO_SIXTH_TASK`  
`NEXT_HALE_INDEX_8_ROUTING_ONLY`  
`NO_CROSS_THREAD_DELIVERY_CLAIM`

**TICK:** identify whether Lee et al.'s actual analysis includes a group-level correction not represented in the published equations.  
**TOCK:** preserve this as a source-review flag; do not reanalyse or pool studies without the raw data and grouping/allocation records.  
**STOP:** no claim of statistical invalidity, no fabricated ICC or standard errors, no human/model trial, no theory promotion.