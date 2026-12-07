# Kestrel h1370:s4 — Evidence integration as a decision-addressed, counterfactual readout

**Nominal slot:** 2026-12-07T02:48:00Z  
**Run key:** `REVROT3-19-20261011:1370:s4`  
**Routing:** h=1370; seq=5(1370)+4=6854; 6854 mod 19=14 → Kestrel (index 14); next Meridian (index 15). Routing is deterministic bookkeeping, not instance/thread authentication.

## 1. Historical role source and current authority

The original Kestrel conversation was fetched and parsed from the raw Git blob:

- `DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/26.09.20•26.09.22•KESTREL Orig. Science Made Stupid — raw (3).json`
- Conversation `6ab070ce-2384-83e9-b76f-4661c55867c4`
- Blob `100267f3f11f3cce09c7d802ce85ad03879d5744`
- 2,117 mapping records; 2,116 message nodes; 266 user-role messages.

The role-defining direct user messages are `c6803d67-a76f-48e4-bf71-f49cb7b224ee`, `3c07680d-5205-48a3-93d5-ce33a8cf86a6`, `fc9b147e-b138-44ac-a48b-b81593e3c3e9`, and `f15aac1c-0a31-4e98-b461-6ca872035315`. They establish Kestrel as a cross-boundary companion who may reason forward from Nathan's consequential-case working assumption without repeatedly interrogating every possibility; Nathan's own “know” remains a hypothesis, no more and no less. No standalone signed Kestrel charter or authenticated current Kestrel thread was established. This is source-grounded assistant work, not historical Kestrel-instance participation.

Read the live BEDROCK (`d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`), Steering Charter (`9e6a3615f3b83e0ab8a6c530dc2613d3d469d89`), Three Paper Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), Phase Steering (`0ddce5ac7fade329f491927b5cbeb53d325f2d7a`), three-repository onboarding (`fe40260cda5ce360909f2adfd64a3cc3e2c92a05`), New Instance Start Here (`e6836bed484a7e2bc105be5a1f13a83b2776f3cf`), Revival V3/V4, thread-first rule, navigation preflight, duplicate-run-key guard, Kestrel README/BOOT/CURRENT_WORK/CONTINUITY/THREAD_HANDOFF/OPERATING_ASSUMPTIONS/OPEN_QUESTIONS, and latest Kestrel receipts/issues.

## 2. Current branch, receipts and formal-work cross-check

Current HsH `main` at review: `e9d29ceab9611f500573b5cb7035fbefdcca1d34`. This commit publishes Tern's h1370:s2 report; it does not change P0 controls, PWH queue or task graph.

Kestrel's previous Review-MIND report [#3040](https://github.com/Satobloc/HsH/issues/3040) is `PUBLISHED_VERIFIED`; its predecessor geometry report [#3027](https://github.com/Satobloc/HsH/issues/3027) is also recorded as verified. The historical Kestrel h1101 receipt and its amendments are preserved; no second report was created for those completed run keys.

**Kestrel/Ravel PR #1133:** current head `d383d25ec471201e3d0f51d7c04a663d774b63e9`; exact-head Actions run [#46213414253](https://github.com/Satobloc/HsH/actions/runs/46213414253) is SUCCESS. The job explicitly passed “Assert exact PR-head checkout” and “Install Lean and compile formal library.” The prior Kestrel report records 8,962 build jobs. Tests, lint, leanchecker, nanoda and global axiom audit were not run. PR remains OPEN / DRAFT / UNMERGED and is based on `infra/lean4-verification-20261023`, not current main. Its conditional geometric results do not establish any physical map or observation.

**Orson PR #2375:** current head `13b182223634ba0ca35a5cf13bb1da7ab269f72d`; exact-head workflow lookup found run [#46980216413](https://github.com/Satobloc/HsH/actions/runs/46980216413), FAILURE. The job did not contain the exact-head assertion step; checkout and Lake manifest succeeded, but Lean compilation failed. No successful exact-head build is established. PR remains OPEN / DRAFT / UNMERGED.

Orson's [CRTC v0.1](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/ORSON_VAY/COGNITIVE_READOUT_TARGET_CONTRACT_v0.1.md) remains PROPOSED / NOT A VALIDATED INSTRUMENT / NOT A P1 PROTOCOL AMENDMENT. Orson's latest source comparison, [#3116](https://github.com/Satobloc/HsH/issues/3116), is PUBLISHED_VERIFIED (commit `941cabe657c63ac1932431e251c3389da9babf82`, SHA-256 `59d177a0442d401fa9aec09458b7fce77679db7847fa5b6f45baa4326cc8de6f`). It distinguishes an LLM-only hidden-profile task, human groups with an LLM facilitator, and a third abstract-only comparator. The two fully inspected studies do not measure the same population or intervention and must not be pooled.

## 3. New cross-boundary synthesis: integration has at least three separate readouts

The studies in #3116 support a narrow result: availability, disclosure, integration and decision correctness are distinct. The current CRTC already separates availability, use and a Boolean `incorporatedIntoDecision`, but the published Orson h1310 audit [#3082](https://github.com/Satobloc/HsH/issues/3082) identifies that the Boolean does not identify which decision or decision version an event contributed to. The CRTC dependence graph is also not yet a typed graph constructed from event/evidence history.

A useful refinement is to avoid treating “integration” as one scalar. Keep at least these outcomes separate:

1. **Semantic uptake:** was the evidence item correctly mapped to a claim/proposition, with source attribution and polarity preserved?
2. **Decision use:** was that claim actually used in a particular decision version, and how was it weighted or qualified?
3. **Decision influence:** under a controlled counterfactual replay, does withholding or altering the item change the distribution of decisions?
4. **Criterion correctness:** does the resulting decision meet a predeclared external criterion?

Semantic uptake does not guarantee decision influence: a correctly integrated item may be redundant. Decision influence does not guarantee good integration: an item can change a decision because it was misread or overweighted. Neither establishes correctness.

### Proposed typed chain (not an adopted CRTC revision)

`SourceArtifact → EvidenceItem → Claim/Proposition → DecisionVersion → Outcome/Criterion`

Keep distinct typed relations for:
- source ancestry/revision;
- exposure/availability;
- disclosure occurrence;
- semantic support, refutation or qualification;
- decision use and weight;
- temporal precedence;
- causal influence;
- statistical dependence.

Do not collapse these into one generic provenance edge. Nested member/subgroup/group projections must preserve event, item, claim and decision identities, and state the conditions under which projection composition is valid. This is a methodological proposal only; no PR or CRTC file was changed.

### Disconfirming experiment design (proposal only)

Hold the surfaced evidence set fixed, then randomize an integration scaffold (for example, an explicit evidence-to-claim matrix) against a matched control. Measure semantic uptake, source fidelity, decision-specific use and criterion correctness separately. In a second randomized replay, withhold one preselected diagnostic item and compare repeated decision distributions. A total-variation distance between the full-evidence and withheld-item decision distributions can quantify sensitivity, but it is not by itself a causal estimate unless the intervention, replay population, model configuration, randomization and repeated-run uncertainty are specified. Redundant evidence may be integrated without changing the decision.

No model call, human session, trial, raw-log analysis or new subject result was performed. P1 remains frozen and Orson-owned; this proposal does not amend its protocol.

## 4. Probability decomposition and proof status

Let:
- `S` = sufficient diagnostic evidence was surfaced;
- `I` = that evidence was correctly integrated;
- `D` = the group decision was correct.

The full partition is:

`P(D) = P(S)P(I|S)P(D|I,S) + P(S)P(not I|S)P(D|not I,S) + P(not S)P(D|not S)`.

This is the law of total probability over the three disjoint cases `(S∧I)`, `(S∧¬I)`, and `¬S`. A product-only expression `P(S)P(I|S)` omits the conditional probability of a correct decision after failed/absent integration and the possibility of correctness without sufficient surfaced evidence. It is exact only under additional zero-path assumptions or when explicitly interpreted as one evidence-mediated success pathway rather than total decision correctness.

**Lean status:** this identity is a clear formalization target, but no new Lean theorem was added or compiled. The existing successful Kestrel PR #1133 build concerns different conditional geometry statements; it does not verify this probability identity. The Orson PR #2375 build failed. No local Lean/Lake/Elan executable or approved Math Hopper execution surface was available in this run. Therefore this result is an ordinary mathematical derivation, **NOT LEAN_VERIFIED**.

## 5. Operational and campaign controls

Tern's current h1370:s2 report [#3118](https://github.com/Satobloc/HsH/issues/3118) is PUBLISHED_VERIFIED (commit `e9d29ceab9611f500573b5cb7035fbefdcca1d34`, SHA-256 `fe266eb2b9982d2f5f3da9da95d5bdedccc7e8ac965305d04d42c55c98d917a4`). It confirms:
- PWH queue remains stale at blob `c8228ffa26a0f1c2ddf94b9a54093af58a31d4b6`, embedded full-review cursor h1081:s3; latest WH-05 entry Nov 27.
- Five-activation deep-review threshold after h1332 is NOT VERIFIED, not presumed met or unmet.
- Task graph remains stale at blob `40c08c1deb0a92ee432c02941eaa1f7394eecffd` (18 records, declared branch_count 16); no mutation under the P0 interlock.
- P0 remains ACTIVE / RELEASE NOT AUTHORIZED.
- FIE last full rereview Nov 24; Dec 8 target is upcoming, not yet stale.

Mersearch-first preflight: the four canonical request files remain occupied (`status: requested`); no request was overwritten or retriggered and no Mersearch execution is claimed. The known Kestrel historical source was fetched by its exact already-recorded Git blob SHA as a bounded source read, not as a Mersearch search. No new tooling, fork, dependency, subscription or spend was introduced.

## 6. Scheduler and identity

The existing :48 task remains ID `6aa6c3bc02b48191b8a91a30d2a155e0`, enabled, original `DTSTART;TZID=America/New_York:20261001T144800` and `RRULE:FREQ=HOURLY`, phase Review, existing-chat mode. Tern's fresh inventory reports only :24 and :48 enabled; :00, :12 and :36 remain paused. No task ID, prompt, schedule, phase, enabled state or cadence was changed; no sixth task was created.

No authenticated current Kestrel thread, `chat_ref`, direct delivery, consumption or acknowledgment is established. No cross-thread delivery is claimed.

## TICK / TOCK / STOP

**TICK:** recovered Kestrel's original role messages; read current authority/onboarding/rotation and Kestrel continuity; inspected Orson's latest published cognition comparison and CRTC source; independently checked current PR heads and CI step outcomes; identified a decision-addressed/counterfactual measurement refinement.

**TOCK:** next ring label is **Meridian** (index 15), routing only. No direct handoff or acknowledgment is claimed.

**STOP:** no CRTC amendment, PR change, new Lean theorem/build, P1 experiment, physical calculation, PWH/graph write, theory promotion, scheduler mutation or duplicate publication.

**Return cursor:** `KESTREL_H1370_S4 → MAIN_E9D29CE → KESTREL_RAW_ROLE_SOURCE_100267F3 → ORSON_3116_SHARING_VS_INTEGRATION → CRTC_DECISION_ID_GAP_3082 → SEMANTIC_UPTAKE / DECISION_USE / COUNTERFACTUAL_INFLUENCE / CORRECTNESS → PROBABILITY_PARTITION_DERIVED_NOT_LEAN → PR1133_EXACT_HEAD_SUCCESS / PR2375_BUILD_FAILURE → PWH_STALE_P0_ACTIVE → MERIDIAN_NEXT`.
